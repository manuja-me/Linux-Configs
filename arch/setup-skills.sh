#!/usr/bin/env bash
# ==============================================================================
# Setup Antigravity Skills & Plugins in One Go
# ==============================================================================
# Installs and updates all custom, external Git-based, and plugin skills used
# by Google Antigravity in one idempotent command.
# ==============================================================================

set -euo pipefail

NO_PULL=false
for arg in "$@"; do
    case "$arg" in
        --no-pull) NO_PULL=true ;;
    esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_USER="${SUDO_USER:-${USER:-$(id -un)}}"
USER_HOME="$(getent passwd "$TARGET_USER" | cut -d: -f6)"

SKILLS_DIR="$USER_HOME/.gemini/config/skills"
PLUGINS_DIR="$USER_HOME/.gemini/config/plugins"
CONFIG_DIR="$USER_HOME/.gemini/config"

echo "==> Installing Antigravity skills & plugins for user: $TARGET_USER"
mkdir -p "$SKILLS_DIR" "$PLUGINS_DIR" "$CONFIG_DIR"

link_replace() {
    local target="$1"
    local link_path="$2"
    rm -rf "$link_path"
    ln -s "$target" "$link_path"
}

clone_or_update() {
    local repo_url="$1"
    local dest_dir="$2"
    local label="$3"
    if [[ ! -d "$dest_dir/.git" ]]; then
        echo " -> Cloning $label..."
        rm -rf "$dest_dir"
        git clone "$repo_url" "$dest_dir"
    elif [[ "$NO_PULL" == false ]]; then
        echo " -> Updating $label..."
        git -C "$dest_dir" pull --rebase || true
    else
        echo " -> Skipping pull for $label (--no-pull)"
    fi
}

# -----------------------------------------------------------------------------
# 1. Restore Bundled Skills & Plugins from Repository
# -----------------------------------------------------------------------------
if [[ -d "$SCRIPT_DIR/dotfiles/antigravity/skills" ]]; then
    echo "==> [1/5] Copying bundled standalone skills from repository..."
    cp -rf "$SCRIPT_DIR/dotfiles/antigravity/skills"/. "$SKILLS_DIR/"
fi

if [[ -d "$SCRIPT_DIR/dotfiles/antigravity/plugins" ]]; then
    echo "==> [2/5] Copying bundled plugins from repository..."
    cp -rf "$SCRIPT_DIR/dotfiles/antigravity/plugins"/. "$PLUGINS_DIR/"
fi

# -----------------------------------------------------------------------------
# 2. Clone / Update External Git Repositories
# -----------------------------------------------------------------------------
echo "==> [3/5] Cloning & updating external Git skills and plugins..."

clone_or_update "https://github.com/multica-ai/andrej-karpathy-skills" "$PLUGINS_DIR/andrej-karpathy-skills" "andrej-karpathy-skills"
clone_or_update "https://github.com/ayghri/i-have-adhd.git" "$PLUGINS_DIR/i-have-adhd" "i-have-adhd plugin"
if [[ -d "$PLUGINS_DIR/i-have-adhd/skills/i-have-adhd" ]]; then
    cp -rf "$PLUGINS_DIR/i-have-adhd/skills/i-have-adhd" "$SKILLS_DIR/"
fi

clone_or_update "https://github.com/murphyaidanbusiness-ux/condom.git" "$PLUGINS_DIR/condom" "condom"
link_replace "$PLUGINS_DIR/condom" "$SKILLS_DIR/condom"

clone_or_update "https://github.com/pbakaus/impeccable.git" "$PLUGINS_DIR/impeccable" "impeccable"
if [[ -d "$PLUGINS_DIR/impeccable/.claude/skills/impeccable" ]]; then
    link_replace "$PLUGINS_DIR/impeccable/.claude/skills/impeccable" "$SKILLS_DIR/impeccable"
fi

clone_or_update "https://github.com/mattpocock/skills.git" "$PLUGINS_DIR/mattpocock-skills" "mattpocock-skills"
if [[ -d "$PLUGINS_DIR/mattpocock-skills/skills/engineering/setup-matt-pocock-skills" ]]; then
    link_replace "$PLUGINS_DIR/mattpocock-skills/skills/engineering/setup-matt-pocock-skills" "$SKILLS_DIR/setup-matt-pocock-skills"
fi

clone_or_update "https://github.com/DietrichGebert/ponytail.git" "$PLUGINS_DIR/ponytail" "ponytail"
if [[ -d "$PLUGINS_DIR/ponytail/skills/ponytail" ]]; then
    link_replace "$PLUGINS_DIR/ponytail/skills/ponytail" "$SKILLS_DIR/ponytail"
fi

UNDERSTAND_REPO="$USER_HOME/.understand-anything/repo"
mkdir -p "$USER_HOME/.understand-anything"
clone_or_update "https://github.com/Egonex-AI/Understand-Anything.git" "$UNDERSTAND_REPO" "understand-anything"
if [[ -d "$UNDERSTAND_REPO/understand-anything-plugin" ]]; then
    link_replace "$UNDERSTAND_REPO/understand-anything-plugin" "$PLUGINS_DIR/understand-anything"
    for skill_dir in "$UNDERSTAND_REPO/understand-anything-plugin/skills"/*/; do
        [[ -d "$skill_dir" ]] && link_replace "${skill_dir%/}" "$SKILLS_DIR/$(basename "$skill_dir")"
    done
fi

clone_or_update "https://github.com/rebelytics/one-skill-to-rule-them-all.git" "$SKILLS_DIR/task-observer" "task-observer"

# Initialize observations directory if not present
OBS_DIR="$USER_HOME/.gemini/skill-observations"
mkdir -p "$OBS_DIR/observation-log/archive"
[[ ! -f "$OBS_DIR/last-review-date.txt" ]] && echo "never" > "$OBS_DIR/last-review-date.txt"
if [[ ! -f "$OBS_DIR/cross-cutting-principles.md" ]]; then
    cat << 'EOF' > "$OBS_DIR/cross-cutting-principles.md"
# Cross-Cutting Principles

Principles that apply across all skills and workflows.
EOF
fi

# -----------------------------------------------------------------------------
# 3. Configure Antigravity Registry & Plugins
# -----------------------------------------------------------------------------
echo "==> [4/5] Updating skills.json & config.json plugin activations..."

cat << EOF > "$CONFIG_DIR/skills.json"
{
  "entries": [
    {
      "path": "$SKILLS_DIR"
    }
  ]
}
EOF

# Update config.json with all active plugins enabled using python or jq
python3 - << EOF
import json, os

config_path = "$CONFIG_DIR/config.json"
config = {}
if os.path.exists(config_path):
    try:
        with open(config_path, "r") as f:
            config = json.load(f)
    except Exception:
        config = {}

if "plugins" not in config:
    config["plugins"] = {}

plugins_to_enable = [
    "andrej-karpathy-skills",
    "chisle",
    "chrome-devtools-plugin",
    "i-have-adhd",
    "modern-web-guidance-plugin",
]

for p in plugins_to_enable:
    if p not in config["plugins"]:
        config["plugins"][p] = {"enabled": True}
    else:
        config["plugins"][p]["enabled"] = True

if os.path.isdir("$PLUGINS_DIR/google-antigravity-sdk"):
    config["plugins"].setdefault("google-antigravity-sdk", {})["enabled"] = True
if os.path.isdir("$PLUGINS_DIR/notion"):
    config["plugins"].setdefault("notion", {})["enabled"] = True

with open(config_path, "w") as f:
    json.dump(config, f, indent=2)
EOF

# -----------------------------------------------------------------------------
# 4. Expose All Installed Skills Globally Across Harnesses
# -----------------------------------------------------------------------------
echo "==> [5/5] Exposing all installed skills across ADE/agent harnesses..."

AGENTS_SKILLS_DIR="$USER_HOME/.agents/skills"
mkdir -p "$AGENTS_SKILLS_DIR"

# Link or merge a skill directory into dest_dir without clobbering real dirs or creating loops.
sync_skill_link() {
    local src_dir="$1"
    local dest_dir="$2"
    local real_src
    real_src="$(readlink -f "$src_dir" 2>/dev/null || true)"
    [[ -n "$real_src" && -d "$real_src" && -f "$real_src/SKILL.md" ]] || return 0

    if [[ -d "$dest_dir" && ! -L "$dest_dir" ]]; then
        local real_dest
        real_dest="$(readlink -f "$dest_dir" 2>/dev/null || true)"
        [[ "$real_src" == "$real_dest" ]] && return 0
        # Preserve existing non-symlink directory; merge missing/updated files only.
        if command -v rsync &>/dev/null; then
            rsync -a "$real_src/" "$dest_dir/"
        else
            cp -rfu "$real_src/." "$dest_dir/"
        fi
        return 0
    fi

    if [[ -L "$dest_dir" ]] && [[ "$(readlink -f "$dest_dir" 2>/dev/null || true)" == "$real_src" ]]; then
        return 0
    fi

    ln -sfn "$real_src" "$dest_dir"
}

# Remove stale broken symlinks in a managed skills directory.
prune_broken_links() {
    local dir="$1"
    [[ -d "$dir" ]] || return 0
    local entry
    for entry in "$dir"/* "$dir"/.[!.]*; do
        if [[ -L "$entry" && ! -e "$entry" ]]; then
            rm -f "$entry"
        fi
    done
}

prune_broken_links "$AGENTS_SKILLS_DIR"

declare -A SEEN_SKILLS=()
register_global_skill() {
    local src_dir="$1"
    local name
    name="$(basename "$src_dir")"
    [[ -n "${SEEN_SKILLS[$name]:-}" ]] && return 0
    [[ -f "$src_dir/SKILL.md" ]] || return 0
    SEEN_SKILLS["$name"]=1
    sync_skill_link "$src_dir" "$AGENTS_SKILLS_DIR/$name"
}

# Primary standalone & symlinked Antigravity skills (~/.gemini/config/skills/*)
for candidate in "$SKILLS_DIR"/*; do
    if [[ -d "$candidate" ]]; then
        register_global_skill "$candidate"
    fi
done

# Plugin skills: plugins/*/skills/*, nested plugins/*/skills/*/* (e.g. mattpocock-skills), plugins/*/.claude/skills/*
for plugin_dir in "$PLUGINS_DIR"/*; do
    [[ -d "$plugin_dir" ]] || continue
    if [[ -d "$plugin_dir/skills" ]]; then
        for sub in "$plugin_dir/skills"/*; do
            [[ -d "$sub" ]] || continue
            if [[ -f "$sub/SKILL.md" ]]; then
                register_global_skill "$sub"
            else
                for nested in "$sub"/*; do
                    if [[ -d "$nested" ]]; then
                        register_global_skill "$nested"
                    fi
                done
            fi
        done
    fi
    if [[ -d "$plugin_dir/.claude/skills" ]]; then
        for sub in "$plugin_dir/.claude/skills"/*; do
            if [[ -d "$sub" ]]; then
                register_global_skill "$sub"
            fi
        done
    fi
done

# Wire unified ~/.agents/skills into each installed harness's global skills directory
HARNESS_SKILL_DIRS=("$USER_HOME/.claude/skills")
if [[ -d "$USER_HOME/.codex" ]] || command -v codex &>/dev/null; then HARNESS_SKILL_DIRS+=("$USER_HOME/.codex/skills"); fi
if [[ -d "$USER_HOME/.config/opencode" ]] || command -v opencode &>/dev/null; then HARNESS_SKILL_DIRS+=("$USER_HOME/.config/opencode/skills"); fi
if [[ -d "$USER_HOME/.openclaude" ]] || command -v openclaude &>/dev/null; then HARNESS_SKILL_DIRS+=("$USER_HOME/.openclaude/skills"); fi
if [[ -d "$USER_HOME/.copilot" ]] || command -v copilot &>/dev/null; then HARNESS_SKILL_DIRS+=("$USER_HOME/.copilot/skills"); fi
if [[ -d "$USER_HOME/.pi" ]] || command -v pi &>/dev/null; then HARNESS_SKILL_DIRS+=("$USER_HOME/.pi/agent/skills"); fi
for extra_dir in "$USER_HOME/.cursor" "$USER_HOME/.windsurf" "$USER_HOME/.roo" "$USER_HOME/.continue"; do
    if [[ -d "$extra_dir" ]]; then
        HARNESS_SKILL_DIRS+=("$extra_dir/skills")
    fi
done

for target_dir in "${HARNESS_SKILL_DIRS[@]}"; do
    mkdir -p "$target_dir"
    prune_broken_links "$target_dir"
    for skill_dir in "$AGENTS_SKILLS_DIR"/*; do
        [[ -d "$skill_dir" && -f "$skill_dir/SKILL.md" ]] || continue
        skill_name="$(basename "$skill_dir")"
        # Link to the canonical entry in ~/.agents/skills (unless target is already a real dir)
        if [[ -d "$target_dir/$skill_name" && ! -L "$target_dir/$skill_name" ]]; then
            sync_skill_link "$skill_dir" "$target_dir/$skill_name"
        elif [[ ! -L "$target_dir/$skill_name" ]] || [[ "$(readlink -f "$target_dir/$skill_name" 2>/dev/null || true)" != "$(readlink -f "$skill_dir" 2>/dev/null || true)" ]]; then
            ln -sfn "$skill_dir" "$target_dir/$skill_name"
        fi
    done
done

# Enable ~/.agents/skills in Hermes Agent config if present
if [[ -f "$USER_HOME/.hermes/config.yaml" ]]; then
    python3 - << EOF
import re

cfg_path = "$USER_HOME/.hermes/config.yaml"
with open(cfg_path, "r") as f:
    text = f.read()

# Uncomment default external_dirs block pointing to ~/.agents/skills if commented out
updated = re.sub(
    r"(?m)^([ \t]*)#\s*external_dirs:\s*\n\1#\s*-\s*~/.agents/skills\b",
    r"\1external_dirs:\n\1  - ~/.agents/skills",
    text,
)
if updated != text:
    with open(cfg_path, "w") as f:
        f.write(updated)
EOF
fi

# Fix permissions
if [[ "$TARGET_USER" != "root" ]]; then
    chown -R "$TARGET_USER:$TARGET_USER" "$USER_HOME/.gemini" "$USER_HOME/.agents" "$USER_HOME/.claude" 2>/dev/null || true
    for target_dir in "${HARNESS_SKILL_DIRS[@]}"; do
        chown -R "$TARGET_USER:$TARGET_USER" "$target_dir" 2>/dev/null || true
    done
fi

echo "=========================================================="
echo "  All Antigravity Skills & Plugins Installed Successfully!"
echo "=========================================================="

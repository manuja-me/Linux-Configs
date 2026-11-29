#!/usr/bin/env bash
# ==============================================================================
# Setup Antigravity Skills & Plugins in One Go
# ==============================================================================
# Installs and updates all custom, external Git-based, and plugin skills used
# by Google Antigravity in one idempotent command.
# ==============================================================================

set -euo pipefail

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
    else
        echo " -> Updating $label..."
        git -C "$dest_dir" pull --rebase || true
    fi
}

# -----------------------------------------------------------------------------
# 1. Restore Bundled Skills & Plugins from Repository
# -----------------------------------------------------------------------------
if [[ -d "$SCRIPT_DIR/dotfiles/antigravity/skills" ]]; then
    echo "==> [1/4] Copying bundled standalone skills from repository..."
    cp -rf "$SCRIPT_DIR/dotfiles/antigravity/skills"/. "$SKILLS_DIR/"
fi

if [[ -d "$SCRIPT_DIR/dotfiles/antigravity/plugins" ]]; then
    echo "==> [2/4] Copying bundled plugins from repository..."
    cp -rf "$SCRIPT_DIR/dotfiles/antigravity/plugins"/. "$PLUGINS_DIR/"
fi

# -----------------------------------------------------------------------------
# 2. Clone / Update External Git Repositories
# -----------------------------------------------------------------------------
echo "==> [3/4] Cloning & updating external Git skills and plugins..."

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
echo "==> [4/4] Updating skills.json & config.json plugin activations..."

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

with open(config_path, "w") as f:
    json.dump(config, f, indent=2)
EOF

# Fix permissions
if [[ "$TARGET_USER" != "root" ]]; then
    chown -R "$TARGET_USER:$TARGET_USER" "$USER_HOME/.gemini" 2>/dev/null || true
fi

echo "=========================================================="
echo "  All Antigravity Skills & Plugins Installed Successfully!"
echo "=========================================================="

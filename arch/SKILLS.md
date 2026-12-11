# Google Antigravity Skills & Plugins Directory

Antigravity skills and plugins with their upstream sources, licenses, and installer. See the [full workstation inventory](../SKILLS.md) and the [agent-agnostic skills list](../AGENT-AGNOSTIC-SKILLS.md) for other ADEs.

---

## ⚡ 1-Click Install in One Go

To install or update every custom skill, git repository, and marketplace plugin in one go:

```bash
~/nixos-config/arch/setup-skills.sh
```

Or via full environment setup:
```bash
~/nixos-config/arch/setup-antigravity.sh
```

---

## 📋 Complete Skills Inventory

### 1. Standalone User Skills (`~/.gemini/config/skills/`)
Local skills maintained in `arch/dotfiles/antigravity/skills/` (17 bundled skills, plus symlinks to local/plugin skills such as `orca-cli`, `orca-computer-use`, `orchestration`, `explainer-reel`, `condom`, `impeccable`, `ponytail`, `setup-matt-pocock-skills`, and `understand*`):

| Skill | Purpose / Trigger | Origin / Upstream | License |
| :--- | :--- | :--- | :--- |
| **`bottleneck`** | Explains systems/architectures by tracing one payload through scaling bottlenecks (`/bottleneck`) | Custom / Curated | Open |
| **`canvas-design`** | Design visual art, vector graphics, posters, SVG & HTML5 canvas | Custom / Curated | Open |
| **`chisle`** | Mandatory always-on token optimizer & efficiency ladder | Custom / Curated | Open |
| **`chisle-audit`** | One-shot code & prose bloat audit (`/chisle-audit`) | Custom / Curated | Open |
| **`chisle-help`** | Quick-reference card for Chisle commands (`/chisle-help`) | Custom / Curated | Open |
| **`chisle-review`** | Diff review for over-engineering & verbosity (`/chisle-review`) | Custom / Curated | Open |
| **`crommacode-desktop`** | Operate CrommaCode desktop browser/editor (`crommacode web`, `crommacode editor`) | CrommaCode | Open |
| **`crommacode-team`** | Coordinate parallel CrommaCode worker sessions (`crommacode session`) | CrommaCode | Open |
| **`deep-debugger`** | Hypothesis-driven systematic debugging for complex bugs | Custom / Curated | Open |
| **`frontend-design`** | Distinctive, non-generic UI aesthetic guidance & typography | Custom / Curated | Open |
| **`i-have-adhd`** | Action-first, explicit-step output formatting for ADHD readers (synced from plugin) | [github.com/ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) | Open Source |
| **`pdf`** | Read, extract, OCR, merge, split, form-fill, and watermark PDFs | Custom / Curated | Open |
| **`reverse-engineer-anything`** | REA reverse engineering for native/managed/JS targets | Custom / Curated | Open |
| **`sast-security-auditor`** | Static security analysis, OWASP Top 10, secret scanning | Custom / Curated | Open |
| **`sinhala-explainer`** | Explains tech topics in spoken Sinhala (`/sinhala-explainer`) | Custom / Curated | Open |
| **`sinhala-explainer-only-from-content`** | Strict content-only explainer in Sinhala (`/sinhala-explainer-only-from-content`) | Custom / Curated | Open |
| **`sinhala-explainer-short`** | Ultra-concise Sinhala explainer (`/sinhala-explainer-short`) | Custom / Curated | Open |

---

### 2. External Git Repositories (`~/.gemini/config/plugins/` & `skills/`)
Cloned directly from upstream Git repositories by `setup-skills.sh` to preserve commit history, attribution, and licenses (heavy/external repos are excluded from `arch/dotfiles/antigravity/`):

| Skill / Plugin | Path | Upstream Repository | License | Purpose / Details |
| :--- | :--- | :--- | :--- | :--- |
| **`andrej-karpathy-skills`** (`karpathy-guidelines`) | `~/.gemini/config/plugins/andrej-karpathy-skills` | [github.com/multica-ai/andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) | MIT | Behavioral guidelines to prevent LLM coding pitfalls based on Andrej Karpathy's findings |
| **`condom`** | `~/.gemini/config/plugins/condom` → `skills/condom` | [github.com/murphyaidanbusiness-ux/condom](https://github.com/murphyaidanbusiness-ux/condom) | Open Source | Pre-launch security & legal compliance audit for apps |
| **`i-have-adhd`** (`0.5.0`) | `~/.gemini/config/plugins/i-have-adhd` & `skills/i-have-adhd` | [github.com/ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) | Open Source | Formats output for ADHD readers: action-first, explicit steps, restated state |
| **`impeccable`** (`4.10.0`) | `~/.gemini/config/plugins/impeccable` → `skills/impeccable` | [github.com/pbakaus/impeccable](https://github.com/pbakaus/impeccable) | Open Source | Design fluency & anti-pattern critique for frontend UI |
| **`mattpocock-skills`** (`1.3.2`) | `~/.gemini/config/plugins/mattpocock-skills` (`skills/{engineering,in-progress,misc,productivity}/*`) | [github.com/mattpocock/skills](https://github.com/mattpocock/skills) | MIT | 39 engineering, productivity, and workflow skills (TDD, specs, `grill-me`, triage, code review, domain modeling, etc.) |
| **`ponytail`** (`5.3.3`) | `~/.gemini/config/plugins/ponytail` (`skills/ponytail*`) | [github.com/DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | Open Source | Lazy senior dev mode (`ponytail`, `ponytail-audit`, `ponytail-debt`, `ponytail-gain`, `ponytail-help`, `ponytail-review`) |
| **`understand-anything`** (`2.9.8`) | `~/.understand-anything/repo` → `plugins/understand-anything` & 9 `skills/understand*` | [github.com/Egonex-AI/Understand-Anything](https://github.com/Egonex-AI/Understand-Anything) | MIT | Codebase knowledge graph & interactive dashboard (`understand`, `understand-chat`, `understand-dashboard`, `understand-diff`, `understand-domain`, `understand-explain`, `understand-figma`, `understand-knowledge`, `understand-onboard`) |
| **`task-observer`** | `~/.gemini/config/skills/task-observer` | [github.com/rebelytics/one-skill-to-rule-them-all](https://github.com/rebelytics/one-skill-to-rule-them-all) | Open Source | Meta-observation skill logging execution insights into `~/.gemini/skill-observations/` |

---

### 3. Bundled & Marketplace Plugins (`~/.gemini/config/plugins/`)
Backed up in `arch/dotfiles/antigravity/plugins/` (alongside `andrej-karpathy-skills`, `chisle` `3.5.0`, and `i-have-adhd` `0.5.0`):

| Plugin Name | Version | Bundled Skills | License |
| :--- | :--- | :--- | :--- |
| **`chrome-devtools-plugin`** | `1.14.0` | `chrome-devtools`, `a11y-debugging`, `cookie-debugging`, `debug-optimize-lcp`, `inspect-in-devtools`, `memory-leak-debugging`, `troubleshooting` | Apache-2.0 |
| **`modern-web-guidance-plugin`** | `1.0.4` | `modern-web-guidance`, `chrome-extensions` | Apache-2.0 |
| **`notion`** | `0.1.0-agy.287cc5f2` | 12 Notion skills (`notion-setup`, `notion-set-up-my-project`, `notion-database-designer`, `notion-knowledge-capture`, `notion-meeting-prep`, `notion-research-documentation`, `notion-spec-to-implementation`, `notion-weekly-project-digest`, `notion-build-my-engineering-wiki`, `notion-create-my-team-handbook`, `notion-organize-my-semester`, `notion-plan-marketing-campaigns`) | MIT |
| **`virustotal`** | `0.1.1` | `threat-intelligence` (file hash, URL, domain & IP threat lookup via VirusTotal MCP) | Open |

> **Note:** `google-antigravity-sdk` and `notion` are enabled in `config.json` by `setup-skills.sh` when installed locally.

---

### 4. Cross-Harness Global Skill Exposure
`setup-skills.sh` exposes all valid installed skills (`~/.gemini/config/skills/*`, `~/.gemini/config/plugins/*/skills/*`, nested `skills/*/*`, and `.claude/skills/*`) into the shared cross-harness directory **`~/.agents/skills/`** and wires it into every installed ADE/agent harness without clobbering existing non-symlink directories or creating circular symlinks:

- **`~/.agents/skills/`**: Canonical shared global skill hub (Codex, OpenCode, OpenClaude, CrommaCode, Orca).
- **`~/.claude/skills/`**: Per-skill symlinks (Claude Code, OpenClaude, OpenCode, Copilot CLI).
- **`~/.codex/skills/`**: Per-skill symlinks (Codex CLI, preserving `.system/`).
- **`~/.config/opencode/skills/`**: Per-skill symlinks (OpenCode, preserving existing non-symlink directories).
- **`~/.openclaude/skills/`**: Per-skill symlinks (OpenClaude).
- **`~/.copilot/skills/`**: Per-skill symlinks (GitHub Copilot CLI).
- **`~/.hermes/config.yaml`**: Enables `skills.external_dirs: [~/.agents/skills]` for Hermes Agent.
- **Conditional harnesses**: `~/.pi/agent/skills/`, `~/.cursor/skills/`, `~/.windsurf/skills/`, `~/.roo/skills/`, `~/.continue/skills/` when present.

---

### 5. Built-in Runtime Skills (`~/.gemini/antigravity/builtin/skills/`)
Provided natively by the Antigravity CLI and IDE (16 built-in skills):
- `agy-customizations`: Guide for creating skills, rules, plugins, hooks, and MCP servers.
- `antigravity_guide`: Sitemap and reference for Antigravity IDE, `agy` CLI, SDK, slash commands, and keys.
- `automation`: Background scheduled automation generator (`/automation`).
- `conversations`: Manage local Antigravity conversations via HTTP+JSON.
- `generative_ui`: Dynamic interactive widget generator.
- `mcp-app-development`: Build, package, and debug interactive MCP Apps.
- `migrate-agent-settings`: Migrate MCP servers, skills, rules, and subagents from other coding agents.
- `migrate-workflows`: Legacy workflow migration tool.
- `native_swarm`: Multi-agent swarm coordination helpers.
- `permissioned-github`: Permissioned GitHub workflow helper.
- `plugin`: Plugin installation and lifecycle manager (`/plugin`).
- `run-workflow`: Dynamic Python workflow script orchestration (`run_workflow`).
- `swarm_monitor`: Swarm stall monitor helper.
- `swarm_narrator`: Swarm progress narration helper.
- `swarm_pane`: Swarm UI pane helper.
- `ui-plugin-navigation`: Quick-access pills for side panels.

---

## ⚖️ Copyright & Upstream Licensing Notes

- **Open Source Attribution**: External plugins (`andrej-karpathy-skills`, `condom`, `i-have-adhd`, `impeccable`, `mattpocock-skills`, `ponytail`, `understand-anything`, `task-observer`) are cloned directly from their official Git upstream repos with full commit history, author attribution, and license files intact.
- **Copyright Integrity**: When deploying to new environments, `setup-skills.sh` clones fresh copies from official remotes, avoiding uncredited redistributions.

# Installed agent skills

Snapshot from the Arch Linux workstation on 2026-12-11. This inventory covers global skill directories, locally installed runtime and plugin packages, and the installed browser CLI guides. Skill names are deduplicated within each group. Project-local skills, extension development fixtures, and online-only catalogs are outside this snapshot.

See the [agent-agnostic list](AGENT-AGNOSTIC-SKILLS.md) for shared workflows organized by use, and the [Antigravity setup guide](arch/SKILLS.md) for installer and upstream details.

## Shared global skills

**104 unique skills** in `~/.agents/skills`. The same skill can be exposed through multiple ADEs. The shared directory also contains workflows that depend on a specific ADE.

| Source or group | Skills |
| --- | --- |
| Anthropic | `webapp-testing` |
| Chrome DevTools | `a11y-debugging`, `chrome-devtools`, `cookie-debugging`, `debug-optimize-lcp`, `inspect-in-devtools`, `memory-leak-debugging`, `troubleshooting` |
| Condom | `condom` |
| Impeccable | `impeccable` |
| Karpathy Guidelines | `karpathy-guidelines` |
| Matt Pocock | `ask-matt`, `chief-of-staff`, `claude-handoff`, `code-review`, `codebase-design`, `diagnosing-bugs`, `domain-modeling`, `git-guardrails-claude-code`, `grill-me`, `grill-with-docs`, `grilling`, `handoff`, `implement`, `implement-spec`, `improve-codebase-architecture`, `loop-me`, `migrate-to-shoehorn`, `pr`, `prototype`, `research`, `retro`, `scaffold-exercises`, `setup-matt-pocock-skills`, `setup-pre-commit`, `setup-ts-deep-modules`, `software-factory`, `tdd`, `teach`, `to-questionnaire`, `to-spec`, `to-tickets`, `triage`, `wait-what`, `wayfinder`, `wizard`, `writing-beats`, `writing-for-agents`, `writing-fragments`, `writing-shape` |
| Modern Web Guidance | `chrome-extensions`, `modern-web-guidance` |
| Notion | `notion-build-my-engineering-wiki`, `notion-create-my-team-handbook`, `notion-database-designer`, `notion-knowledge-capture`, `notion-meeting-prep`, `notion-organize-my-semester`, `notion-plan-marketing-campaigns`, `notion-research-documentation`, `notion-set-up-my-project`, `notion-setup`, `notion-spec-to-implementation`, `notion-weekly-project-digest` |
| Other standalone skills | `bottleneck`, `canvas-design`, `chisle`, `chisle-audit`, `chisle-help`, `chisle-review`, `crommacode-desktop`, `crommacode-team`, `deep-debugger`, `explainer-reel`, `frontend-design`, `i-have-adhd`, `orca-cli`, `orca-computer-use`, `orchestration`, `pdf`, `reverse-engineer-anything`, `sast-security-auditor`, `sinhala-explainer`, `sinhala-explainer-only-from-content`, `sinhala-explainer-short`, `task-observer` |
| Ponytail | `ponytail`, `ponytail-audit`, `ponytail-debt`, `ponytail-gain`, `ponytail-help`, `ponytail-review` |
| Remotion | `remotion-best-practices` |
| Understand Anything | `understand`, `understand-chat`, `understand-dashboard`, `understand-diff`, `understand-domain`, `understand-explain`, `understand-figma`, `understand-knowledge`, `understand-onboard` |
| Vercel | `agent-browser` |
| VirusTotal | `threat-intelligence` |

## Global skill directories by ADE

The counts show unique skill names found on disk under each directory. Runtime policy, platform, and activation rules can affect what appears in a session.

| ADE | Location | On disk | Also in shared directory | Notes |
| --- | --- | ---: | ---: | --- |
| Codex user | `~/.codex/skills` | 111 | 104 | Includes seven system skills listed below. |
| Claude Code | `~/.claude/skills` | 104 | 104 |  |
| Copilot CLI | `~/.copilot/skills` | 104 | 104 |  |
| OpenCode | `~/.config/opencode/skills` | 104 | 104 |  |
| OpenClaude | `~/.openclaude/skills` | 104 | 104 |  |
| Antigravity app and CLI | `~/.gemini/config/skills` | 38 | 38 | Plugins and built-ins are listed below. |
| Antigravity legacy | `~/.gemini/antigravity/skills` | 9 | 9 |  |
| Antigravity CLI only | `~/.gemini/antigravity-cli/skills` | 0 | 0 |  |
| Cline | `~/.cline/skills` | 3 | 3 |  |
| Hermes local | `~/.hermes/skills` | 62 | 4 | Also configured to read the shared directory. |

## Antigravity built-ins and plugin skills

- **Runtime built-ins** from `~/.gemini/antigravity/builtin/skills` include `agy-customizations`, `antigravity-guide`, `automation`, `conversations`, `generative_ui`, `mcp-app-development`, `migrate-agent-settings`, `migrate-workflows`, `permissioned-github`, `plugin`, `run-workflow`, `swarm`, `swarm_monitor`, `swarm_narrator`, `swarm_pane`, `ui-plugin-navigation`.
- **Antigravity IDE built-ins** from `~/.gemini/antigravity-ide/builtin/skills` include `agy-customizations`, `antigravity-guide`, `permissioned-github`.
- **IDE extension `vscjava.vscode-java-debug`** contributes `java-debug-inspection`, `java-launch-troubleshooting`. Availability depends on the extension context.
- **IDE extension `vscjava.vscode-java-dependency`** contributes `java-lsp-tools`. Availability depends on the extension context.

The files below are under `~/.gemini/config/plugins`.

| Plugin directory | Skills |
| --- | --- |
| `andrej-karpathy-skills` | `karpathy-guidelines` |
| `chisle` | `chisle`, `chisle-audit`, `chisle-help`, `chisle-review` |
| `chrome-devtools-plugin` | `a11y-debugging`, `chrome-devtools`, `cookie-debugging`, `debug-optimize-lcp`, `inspect-in-devtools`, `memory-leak-debugging`, `troubleshooting` |
| `condom` | `condom` |
| `i-have-adhd` | `i-have-adhd` |
| `impeccable` | `impeccable` |
| `mattpocock-skills` | `ask-matt`, `chief-of-staff`, `claude-handoff`, `code-review`, `codebase-design`, `diagnosing-bugs`, `domain-modeling`, `git-guardrails-claude-code`, `grill-me`, `grill-with-docs`, `grilling`, `handoff`, `implement`, `implement-spec`, `improve-codebase-architecture`, `loop-me`, `migrate-to-shoehorn`, `pr`, `prototype`, `research`, `retro`, `scaffold-exercises`, `setup-matt-pocock-skills`, `setup-pre-commit`, `setup-ts-deep-modules`, `software-factory`, `tdd`, `teach`, `to-questionnaire`, `to-spec`, `to-tickets`, `triage`, `wait-what`, `wayfinder`, `wizard`, `writing-beats`, `writing-for-agents`, `writing-fragments`, `writing-shape` |
| `modern-web-guidance-plugin` | `chrome-extensions`, `modern-web-guidance` |
| `notion` | `notion-build-my-engineering-wiki`, `notion-create-my-team-handbook`, `notion-database-designer`, `notion-knowledge-capture`, `notion-meeting-prep`, `notion-organize-my-semester`, `notion-plan-marketing-campaigns`, `notion-research-documentation`, `notion-set-up-my-project`, `notion-setup`, `notion-spec-to-implementation`, `notion-weekly-project-digest` |
| `ponytail` | `ponytail`, `ponytail-audit`, `ponytail-debt`, `ponytail-gain`, `ponytail-help`, `ponytail-review` |
| `understand-anything` | `understand`, `understand-chat`, `understand-dashboard`, `understand-diff`, `understand-domain`, `understand-explain`, `understand-figma`, `understand-knowledge`, `understand-onboard` |
| `virustotal` | `threat-intelligence` |

## Codex system and plugin skills

- **System** skills in `~/.codex/skills/.system` include `create-statusline`, `imagegen`, `match-settings-to-the-task`, `openai-docs`, `review-agent`, `skill-creator`, `skill-installer`.

Plugin skills below have local files under `~/.codex/plugins/cache`. “Enabled in config” refers to the local Codex config. Cached packages can also be activated by the app or a session.

| Plugin | Local state | Skills |
| --- | --- | --- |
| `codex-app-tools@openai-bundled` | Enabled in config | `desktop-review` |
| `documents@openai-primary-runtime` | Enabled in config | `documents` |
| `openai-templates@openai-curated-remote` | On disk | `artifact-template-analytics-dashboard`, `artifact-template-business-review`, `artifact-template-design-report`, `artifact-template-experiment-analysis`, `artifact-template-financial-budget`, `artifact-template-investment-committee-memo`, `artifact-template-legal-memorandum`, `artifact-template-market-trends-report`, `artifact-template-minimal-letterhead`, `artifact-template-operating-calendar`, `artifact-template-operating-review`, `artifact-template-project-kickoff`, `artifact-template-project-tracker`, `artifact-template-sales-pipeline`, `artifact-template-simple-dark-mode`, `artifact-template-simple-light-mode`, `artifact-template-strategy-memorandum`, `artifact-template-system-design`, `artifact-template-team-alignment`, `artifact-template-three-statement-forecast` |
| `pages@openai-curated-remote` | On disk | `maintain-space`, `manage-schedules`, `organize-space`, `page-comments`, `write-page` |
| `pdf@openai-primary-runtime` | Enabled in config | `pdf` |
| `plugin-management@openai-curated-remote` | On disk | `plugin-management` |
| `presentations@openai-primary-runtime` | Enabled in config | `Presentations` |
| `sites@openai-curated-remote` | On disk | `sites`, `sites-remix` |
| `spreadsheets@openai-primary-runtime` | Enabled in config | `excel-live-control`, `Spreadsheets` |
| `template-creator@openai-primary-runtime` | Enabled in config | `template-creator` |
| `visualize@openai-bundled` | Enabled in config | `visualize` |
| `visualize@openai-curated-remote` | On disk | `visualize` |
| `work-pets@openai-curated-remote` | On disk | `create-pet`, `pets`, `update-pet` |

## Copilot CLI built-in

`customize-cloud-agent` is bundled with the installed Copilot CLI package.

## Hermes local skills

**62 unique skills** under `~/.hermes/skills`, plus skills exposed by its configured shared directory. Some local skills require a particular platform, account, or tool.

| Category | Skills |
| --- | --- |
| `apple` | `apple-notes`, `apple-reminders`, `findmy`, `imessage` |
| `autonomous-ai-agents` | `claude-code`, `codex`, `computer-use`, `hermes-agent`, `opencode` |
| `creative` | `architecture-diagram`, `ascii-video`, `baoyu-infographic`, `claude-design`, `design-md`, `humanizer`, `manim-video`, `p5js`, `popular-web-designs`, `songwriting-and-ai-music` |
| `devops` | `sdlc-review` |
| `email` | `email-inbox-triage`, `himalaya` |
| `media` | `gif-search`, `songsee`, `youtube-content` |
| `note-taking` | `obsidian` |
| `productivity` | `airtable`, `box`, `document-to-action-items`, `docx`, `google-workspace`, `maps`, `meeting-action-items`, `microsoft-office`, `notion`, `pdf`, `powerpoint`, `product-price-monitor`, `teams-meeting-pipeline`, `weekly-review-planning`, `xlsx` |
| `research` | `arxiv`, `competitor-news-monitor`, `grounded-citations`, `llm-wiki` |
| `social-media` | `xurl` |
| `software-development` | `agent-browser`, `codebase-inspection`, `dogfood`, `github`, `hermes-agent-skill-authoring`, `inspecting-hermes-desktop-dom`, `node-inspect-debugger`, `python-debugpy`, `remotion-best-practices`, `requesting-code-review`, `simplify-code`, `spike`, `systematic-debugging`, `test-driven-development`, `webapp-testing` |
| `web` | `blocked-page-recovery` |

## Vercel agent-browser guides

`agent-browser skills list` reports 10 guides served by the installed CLI. The shared `agent-browser` skill loads these on demand.

`agentcore`, `core`, `derive-client`, `dogfood`, `electron`, `modern-web-guidance`, `slack`, `vercel`, `vercel-sandbox`, `webmcp-gen`.

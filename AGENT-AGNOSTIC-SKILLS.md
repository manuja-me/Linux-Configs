# Agent-agnostic skills

Snapshot from 2026-12-11. **97 shared skills** in `~/.agents/skills` can be used across ADEs that support the skill format and provide the required tools. See the [full installed inventory](SKILLS.md) for ADE directories, built-ins, and plugin skills.

## Skills by use

| Use | Skills |
| --- | --- |
| Planning and implementation | `ask-matt`, `chief-of-staff`, `grill-me`, `grill-with-docs`, `grilling`, `implement`, `implement-spec`, `loop-me`, `prototype`, `research`, `software-factory`, `to-questionnaire`, `to-spec`, `to-tickets`, `triage`, `wayfinder`, `wizard` |
| Architecture and code comprehension | `bottleneck`, `codebase-design`, `domain-modeling`, `improve-codebase-architecture`, `understand`, `understand-chat`, `understand-dashboard`, `understand-diff`, `understand-domain`, `understand-explain`, `understand-figma`, `understand-knowledge`, `understand-onboard` |
| Testing, debugging, and review | `code-review`, `deep-debugger`, `diagnosing-bugs`, `karpathy-guidelines`, `memory-leak-debugging`, `migrate-to-shoehorn`, `pr`, `retro`, `setup-matt-pocock-skills`, `setup-pre-commit`, `setup-ts-deep-modules`, `tdd`, `webapp-testing` |
| Browser, frontend, and design | `a11y-debugging`, `agent-browser`, `canvas-design`, `chrome-devtools`, `chrome-extensions`, `cookie-debugging`, `debug-optimize-lcp`, `frontend-design`, `impeccable`, `inspect-in-devtools`, `modern-web-guidance`, `troubleshooting` |
| Video, documents, and teaching | `explainer-reel`, `pdf`, `remotion-best-practices`, `scaffold-exercises`, `sinhala-explainer`, `sinhala-explainer-only-from-content`, `sinhala-explainer-short`, `teach` |
| Writing and workflow habits | `chisle`, `chisle-audit`, `chisle-help`, `chisle-review`, `handoff`, `i-have-adhd`, `ponytail`, `ponytail-audit`, `ponytail-debt`, `ponytail-gain`, `ponytail-help`, `ponytail-review`, `task-observer`, `wait-what`, `writing-beats`, `writing-for-agents`, `writing-fragments`, `writing-shape` |
| Security review | `condom`, `reverse-engineer-anything`, `sast-security-auditor`, `threat-intelligence` |
| Notion | `notion-build-my-engineering-wiki`, `notion-create-my-team-handbook`, `notion-database-designer`, `notion-knowledge-capture`, `notion-meeting-prep`, `notion-organize-my-semester`, `notion-plan-marketing-campaigns`, `notion-research-documentation`, `notion-set-up-my-project`, `notion-setup`, `notion-spec-to-implementation`, `notion-weekly-project-digest` |

## Tool requirements

- Browser automation with `agent-browser` uses its CLI and a compatible browser. Chrome DevTools skills may require a Chrome DevTools MCP connection.
- `webapp-testing` uses Python Playwright and its browser runtime. `remotion-best-practices` and `explainer-reel` use Remotion for project work.
- Notion skills require access to Notion. `threat-intelligence` requires VirusTotal access. Some Understand Anything workflows require its tooling or a connected service.
- Workflows such as `implement-spec` and `code-review` can require subagents, worktrees, or an issue tracker.

## Shared entries tied to an ADE

The remaining 7 entries are shared on disk and depend on a specific harness.

| Required ADE | Skills |
| --- | --- |
| Claude Code | `claude-handoff`, `git-guardrails-claude-code` |
| CrommaCode | `crommacode-desktop`, `crommacode-team` |
| Orca | `orca-cli`, `orca-computer-use`, `orchestration` |

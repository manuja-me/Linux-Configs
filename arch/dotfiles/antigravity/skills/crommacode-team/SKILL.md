---
name: crommacode-team
description: "Collaborate across live CrommaCode sessions and different harnesses (Claude Code, Codex, Antigravity, OpenCode, Pi, OMP, Gemini, Kimi, Grok) using the `crommacode session` CLI. Spawn visible child worker sessions (bees, worker bees, swarm, subagents) in the left sidebar with a specific harness, provider, model, or reasoning effort; inspect live session states and context usage; send messages; reply to `[crommacode-peer]` messages; and clean up finished workers. Use whenever the user asks in any language for a swarm, worker bees, bees, subagents, fan-out, calling another harness/model, opening another agent session, delegating tasks to parallel agents, or coordinating across sessions inside CrommaCode."
---

<!-- crommacode-team skill v8 · written by CrommaCode; updated automatically -->

# CrommaCode Cross-Harness Session Collaboration

You are running inside CrommaCode. Your session identity is in `$CROMMACODE_SESSION_ID` and the live desktop bridge config is in `$CROMMACODE_BRIDGE_PATH` (default `~/.crommacode/session-bridge.json`).

CLI binary: `crommacode` (fallback absolute path if not on PATH: `/home/user/.crommacode/bin/crommacode`).

## Core Rule: Always Spawn Real CrommaCode Sessions
When the user asks you to invoke another harness, provider, or model, or delegate work to parallel agents:
- **DO NOT** shell out to headless `codex exec`, `claude -p`, or raw CLI commands in Bash. Those hide the work inside a background shell command with no session card or UI.
- **ALWAYS** use `crommacode session spawn` so CrommaCode creates a real, visible child session under your session in the left sidebar with live progress, native model/provider routing, and automatic message delivery back to you.
- **Respect Settings -> Agent Collaboration as the single authority**: NEVER invent or substitute `--harness`, `--provider`, `--model`, or `--effort` unless the user explicitly requested a specific engine/provider/model in their message! Omitting those flags guarantees CrommaCode spawns the exact default worker pinned in **Settings -> Agent Collaboration** (also visible in `crommacode session panes` and `$CROMMACODE_DEFAULT_WORKER_HARNESS`). Do NOT use your harness's private built-in subagent tool when the user asks for subagents/workers/swarm and Settings -> Agent Collaboration pins a worker — always dispatch via `crommacode session spawn`.
- **Explicit provider / model routing**: When the user asks for a specific provider or model (including models served through a local gateway such as Magpie), run `crommacode providers --query <keyword> --json` first to look up the exact `--provider` and `--model` ids, then pass them to `crommacode session spawn` (built-in harness subagent tools are locked to that harness's own models and cannot switch providers).

## Commands

```bash
# Inspect your own session identity
crommacode session whoami

# Inspect all live sessions open in CrommaCode (status, harness, model, context usage, cleanup policy)
crommacode session panes [--idle] [--harness H] [--json]

# Discover configured & ambient providers/models and the active Settings -> Agent Collaboration default
crommacode providers [--harness <H>] [--query <keyword>] [--json]

# Spawn a child worker using the user's configured default (Settings -> Agent Collaboration)
crommacode session spawn \
  --title "Short task title" \
  --cwd /absolute/path \
  --prompt "Clear self-contained task instructions..."

# Or override harness / provider / model explicitly (get exact ids from `crommacode providers`)
crommacode session spawn \
  --harness <H> \
  --provider <P> \
  --model <M> \
  --title "Short task title" \
  --cwd /absolute/path \
  --prompt "Clear self-contained task instructions..."
# Optional flags: --provider <id|official|direct> (auto-inferred from --model if omitted) --effort <low|medium|high|max> --prompt-file <path|-> --focus --json

# Send a follow-up message (steers/interrupts busy target by default; --queue to wait; rejects ctx >= 50% unless --force)
crommacode session send <session-id> "Follow-up message..." [--prompt-file <path|->] [--kind note|dispatch] [--queue] [--quiet] [--force] [--json]
# For multi-line messages, pipe stdin using positional `-` or `--prompt-file -`:
#   crommacode session send <session-id> - <<'EOF'

# Reply to a `[crommacode-peer]` message (auto-routes back and steers sender by default; --queue to wait)
crommacode session reply <msg-id> "One-line conclusion + key findings or artifact paths" [--prompt-file <path|->] [--queue] [--json]
# For multi-line replies, pipe stdin using positional `-` or `--prompt-file -`:
#   crommacode session reply <msg-id> - <<'EOF'

# Read your session inbox
crommacode session inbox [--since <msg-id>] [--json]

# Clean up finished temporary worker sessions after verifying results
crommacode session close --mine
crommacode session close <session-id> [<session-id>...]
```

## Full Lifecycle Protocol (Mandatory Cleanup)

1. **Discover before dispatching**: Run `crommacode session panes` first. Reuse an idle worker with `crommacode session send` only when its context is directly relevant and `ctx < 50%`. Otherwise `spawn` a fresh worker session (it appears immediately in the left sidebar tree under your session).
   - Interpret `panes` states cleanly:
     - `starting`: worker is launching or restoring its session/model; wait for it instead of spawning a duplicate.
     - `running`: worker has an active turn; `send` steers by default (`--queue` to wait).
     - `waiting`: worker is blocked on user approval, login, or model selection.
     - `error`: do not reuse; close it and spawn a fresh worker.
     - `done` / `idle`: worker is settled and reusable if `ctx < 50%`.
2. **Steer-by-default & no polling**: `send`/`reply` immediately steers a busy peer (`steered` = zero-queue native mid-turn injection on Claude/Codex/Pi/OMP; `preempted` = immediate cancel-and-preempt without entering the user queue on other protocols; `--queue` to wait behind the active turn). When messaging a busy peer, state the sync clearly and remind it to resume/finish its original task so the interruption never drops work. After dispatching workers, end your turn instead of polling with timers — CrommaCode wakes you automatically on reply.
3. **Worker reply contract**: If your prompt begins with `[crommacode-peer] {...}`, read the JSON header's `id` field. Complete the requested task, then **ALWAYS** call `crommacode session reply <id> "<one-line conclusion + key findings or artifact paths>"` (even on failure or external block, report the blocker clearly so the orchestrator can close out cleanly).
4. **Verify before delivering**: Review every worker reply and its cited artifacts or checks. Do not deliver blindly without verifying key evidence.
5. **Mandatory cleanup on completion (REQUIRED)**:
   - Spawned workers are ephemeral workstations. Once all workers in your task/batch have replied and you have verified their results, you **MUST** run `crommacode session close --mine` (or `crommacode session close <session-id>...`) **before or right as you deliver the final answer to the user**, unless the user explicitly asked to keep the worker session open.
   - Closed worker sessions terminate their background host processes immediately to free memory, while their full transcript remains recoverable from session history.
   - Interpret `close` outcomes cleanly:
     - `closed`: worker cleaned up successfully.
     - `kept`: the user enabled **Keep worker sessions** in CrommaCode Settings; do **NOT** retry or pass `--force` — respect the user's preference and proceed with final delivery.
     - `busy`: worker is still starting, running, or awaiting approval; do not force-close it while work is pending.
     - `skipped`: user-created primary session; never closed automatically.
   - Do **NOT** close workers that still need follow-up or rework; only close after final verification is complete.

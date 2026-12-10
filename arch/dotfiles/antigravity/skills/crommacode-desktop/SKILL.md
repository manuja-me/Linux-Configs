---
name: crommacode-desktop
description: "Default desktop surface when running inside CrommaCode ($CROMMACODE_SESSION_ID or $CROMMACODE_BRIDGE_PATH is set). Use BEFORE external browser tools whenever opening or previewing local webpages (localhost/127.0.0.1/local web UIs) or web pages that do not require an external browser's login session; use `crommacode web` for the native in-app browser, `crommacode editor open` to show files, lines, or live Git diffs in the right-side editor, and `crommacode context` to inspect the active file, selection, and open browser tabs. Fall back to an external browser when a page requires existing external login cookies/Passkeys or when the user explicitly specifies another browser."
---

<!-- crommacode-desktop skill v2 · written by CrommaCode; updated automatically -->

# CrommaCode Desktop Surface (In-App First)

Active only when running inside CrommaCode (`$CROMMACODE_SESSION_ID` or `$CROMMACODE_BRIDGE_PATH` is set).
CLI binary: `crommacode` (fallback absolute path if not on PATH: `/home/user/.crommacode/bin/crommacode`).

## Routing Policy
- **Local webpages & unauthenticated pages -> In-App Browser by default**: Prefer `crommacode web` over external browsers for local webpages (`localhost` / `127.0.0.1` / dev servers / local tool UIs) and pages that do not need external login state. When starting a local web tool that auto-opens a browser, pass `--no-open` if supported, then open the URL in-app (check `tab list` and reuse a matching tab via `nav`, otherwise `tab new`).
- **Pages requiring login state or user-specified browser -> External browser**: Freely use an external browser when the target page needs existing external login sessions/Passkeys, or when the user explicitly asks for their own browser.
- **Files, docs & diffs -> In-App Editor proactively**: When explaining code, reviewing edits, or delivering Markdown/PDF/Office/HTML files, open them directly in the right-side editor via `crommacode editor open`.

## Golden Commands (run `crommacode <cmd> --help` for full flags)

```bash
# 1. Inspect live active file, selection, open editor tabs & open browser tabs
# (GUI sessions also attach a compact <crommacode_context> block automatically)
crommacode context [--json]

# 2. Open/jump to a file or live inline Git diff in the right-side editor
crommacode editor open <path>[:line] [--line N] [--diff] [--no-focus]

# 3. Open or control pages in the native in-app browser
crommacode web tab list
crommacode web tab new <url> [--background]
crommacode web nav [--tab ID] <url>
crommacode web tab handoff <id>
crommacode web snap [--tab ID]
```

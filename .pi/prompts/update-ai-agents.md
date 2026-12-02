---
description: Version-audit the AI-agents section (Claude Code, OpenCode, Pi, CommandCode): versions, changelogs, floors, README sync, validation
argument-hint: "[optional: tool name to scope, or extra notes]"
---

Run the standard AI-agents audit cycle on this dotfiles repo, exactly as
defined in AGENTS.md (§Version oracles, §Compat floors, §Standard audit
cycle). Honor every standing constraint in AGENTS.md — especially the OpenCode
live-app protocol (pkill before editing `opencode.json`), the fish
insert-only rule, and "ask before behavior changes".

Steps:

1. **Versions** — installed vs latest for Claude Code, OpenCode, Pi,
   CommandCode using the oracles in AGENTS.md. Record what the README
   Version column currently says for each, so the delta (README stamp →
   installed) is explicit even when every tool is already on latest.
2. **Changelogs** — pull the FULL release notes for every release in each
   tool's delta window (README stamp → installed), not only the
   config-relevant lines. For each release capture: new flags / env vars /
   config keys, features, behavior and default changes, breaking changes and
   removals, and notable fixes. Quote exact flag, key and setting names.
   Verify every key you consider pinning against the installed binary or
   schema (grep the binary, fetch the JSON schema) and state how it was
   verified.
3. **Config impact** — migrate removed keys, evaluate new ones as decision
   points; do not change behavior defaults without asking.
4. **Floors + README** — floor = oldest of the last 10 releases per tool;
   update the README AI Agents table (Version = installed, Compatible =
   floor).
5. **Validation** — run and RECORD the actual output of: `python3 -m json.tool`
   on every changed JSON config, `fish -n .config/fish/config.fish`, and
   `git status --short`. Re-read the README table and confirm Version equals
   the installed version for all four tools. Validation is evidence, not a
   claim: paste the pass/fail lines.
6. **Report** — report in this shape:

   a. **Versions table** — Tool | README said | Installed | Latest | Delta.

   b. **One section per tool**, headed `<Tool> <from> → <to>`, with these
      sub-sections in order:
      - **New flags / settings**
      - **Features**
      - **Behavior / default changes**
      - **Breaking changes / removals**
      - **Fixes (highlights)**
      - **Config impact**

      Rules: never drop a sub-section — write "none" when empty. Group
      related fixes instead of pasting the raw changelog. Call out anything
      that touches this repo's config specifically (providers, websearch,
      symlinked files, telemetry, code mode, context caps). If installed
      equals latest, frame the section as "what shipped since the README
      stamp", not "what an upgrade would give you".

   c. **Summary of what's new** — Tool | Releases | New flags/settings |
      Breaking/behavior.

   d. **Floors rolled** — Tool | Old floor | New floor, with the 10-release
      window used.

   e. **Validation** — the recorded outputs from step 5.

   f. **Decision points** — numbered, each naming the exact flag/key and what
      turning it on would change.

   g. **Uncommitted files** — `git status --short` verbatim.

$ARGUMENTS

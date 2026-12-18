# Adapter: OpenCode — TEMPLATE, not validated

> **This file is an unvalidated template.** Treat every step as a
> starting point and verify against your harness's own documentation
> before relying on it. The repo-root `AGENTS.md` and `AGENTS-EXEC.md`
> ship with the repo and need no installation — only the skills do.

## Step 1 — install the skills

OpenCode has no skills directory: flatten as with Codex.

```bash
cat skills/*/SKILL.md skills/comprehension/persona.md > SKILLS.md
```

OpenCode's subagent support (where present) dispatches the
comprehension persona by pasting the persona file into the subagent's
prompt.

## Step 2 — the rules

OpenCode reads `AGENTS.md` from the repo root, which ships with your
clone — nothing to install. If you prefer a global rules file
(`~/.config/opencode/AGENTS.md`), point it at this repo's copy. Where
these rules conflict with an existing rules file, this repo's rules
win within the purview of the assignments; outside that purview the
existing file stands.

## Step 3 — WORKFLOW.md

`WORKFLOW.md` sits at the repo root next to `AGENTS.md`, which points
the agent at it before design work begins.

## The /exec grant

No slash-command mechanism: the agent asks for an explicit grant, you
reply yes in chat. `AGENTS-EXEC.md`'s three-gate protocol governs
everything after.

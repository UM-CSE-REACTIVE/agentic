# Adapter: Codex — TEMPLATE, not validated

> **This file is an unvalidated template.** Treat every step as a
> starting point and verify against your harness's own documentation
> before relying on it. The repo-root `AGENTS.md` and `AGENTS-EXEC.md`
> ship with the repo and need no installation — only the skills do.

## Step 1 — install the skills

Codex has no skills directory. Flatten the skills into one reference
document the agent reads on demand:

```bash
cat skills/*/SKILL.md skills/comprehension/persona.md > SKILLS.md
```

`AGENTS.md`'s "style skills" and "review before shipping" sections name
the files; with the flattened document, tell the agent once per
session: "style and review procedures are in SKILLS.md — read the
relevant section before writing or reviewing code."

## Step 2 — the rules

Codex reads `AGENTS.md` from the repo root, which ships with your
clone — nothing to install. Where these rules conflict with a global
`~/.codex/AGENTS.md`, this repo's rules win within the purview of the
assignments; outside that purview the existing file stands.

## Step 3 — WORKFLOW.md

`WORKFLOW.md` sits at the repo root next to `AGENTS.md`, which points
the agent at it before design work begins.

## The /exec grant

Codex has built-in approval modes for its own sandbox, but no custom
slash commands: the agent must ask for an explicit grant before any
run, and you reply yes in chat. `AGENTS-EXEC.md`'s three-gate protocol
governs everything after the yes.

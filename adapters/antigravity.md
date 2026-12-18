# Adapter: Antigravity (Gemini) — TEMPLATE, not validated

> **This file is an unvalidated template.** Treat every step as a
> starting point and verify against your harness's own documentation
> before relying on it. The repo-root `AGENTS.md` and `AGENTS-EXEC.md`
> ship with the repo and need no installation — only the skills do.

## Step 1 — install the skills

No skills directory: flatten as with Codex.

```bash
cat skills/*/SKILL.md skills/comprehension/persona.md > SKILLS.md
```

Antigravity's own subagent machinery can dispatch the comprehension
persona by path when grill-me's audit step asks for it; if your
version lacks subagents, open a second chat window, paste the persona
file plus the draft path, and copy the report back.

## Step 2 — the rules

Antigravity reads `GEMINI.md` from the workspace root. The repo ships
`AGENTS.md`; copy (don't move) it and keep the copy in sync when the
course updates the original:

```bash
cp AGENTS.md GEMINI.md
```

Where these rules conflict with an existing rules file, this repo's
rules win within the purview of the assignments; outside that purview
the existing file stands.

## Step 3 — WORKFLOW.md

`WORKFLOW.md` sits at the repo root next to `AGENTS.md`, which points
the agent at it before design work begins.

## The /exec grant

No slash commands: the agent asks for an explicit grant, you reply yes
in chat. `AGENTS-EXEC.md`'s three-gate protocol governs everything
after.

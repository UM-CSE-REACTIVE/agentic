# Adapter: pi — TEMPLATE, not validated

> **This file is an unvalidated template.** Treat every step as a
> starting point and verify against your harness's own documentation
> before relying on it. The repo-root `AGENTS.md` and `AGENTS-EXEC.md`
> ship with the repo and need no installation — only the skills do.

## Step 1 — install the skills

Every top-level folder under `~/.agents/skills/` becomes a skill:

```bash
mkdir -p ~/.agents/skills
cp -R skills/* ~/.agents/skills/
```

The `comprehension` folder holds a persona, not a skill — pi ignores
folders without a `SKILL.md`, which is correct; grill-me's audit step
dispatches it by path.

## Step 2 — the rules

`AGENTS.md` sits at the repo root and travels with your clone; pi
loads it for sessions started in this repo. Verify your pi version
picks up a project-root `AGENTS.md`; if your setup instead expects it
in `~/.pi/agent/AGENTS.md`, copy it there (append if you already have
one) and point it at this repo's copy. Where these rules conflict with
an existing global rules file, this repo's rules win within the
purview of the assignments; outside that purview the existing file
stands.

## Step 3 — WORKFLOW.md

`WORKFLOW.md` sits at the repo root next to `AGENTS.md`, which points
the agent at it before design work begins.

## The /exec grant

If you run the pi `exec-router` extension, the exact command `/exec`
loads `AGENTS-EXEC.md`. Without it: the agent asks for an explicit
grant before any run, you reply yes in chat, and `AGENTS-EXEC.md`'s
three-gate protocol governs everything after the yes.

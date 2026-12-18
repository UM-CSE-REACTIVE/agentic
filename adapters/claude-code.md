# Adapter: Claude Code — TEMPLATE, not validated

> **This file is an unvalidated template.** Treat every step as a
> starting point and verify against your harness's own documentation
> before relying on it. The repo-root `AGENTS.md` and `AGENTS-EXEC.md`
> ship with the repo and need no installation — only the skills do.

## Step 1 — install the skills

Claude Code discovers skills under `.claude/skills/<name>/SKILL.md`:

```bash
mkdir -p .claude/skills
for d in skills/*/; do
  [ -f "$d/SKILL.md" ] && cp -R "$d" ".claude/skills/$(basename "$d")"
done
cp skills/comprehension/persona.md .claude/skills/comprehension-persona.md
```

The comprehension persona has no SKILL.md by design (it is dispatched
as a subagent prompt, not invoked as a slash command); grill-me's
audit step names its path.

## Step 2 — the rules

`AGENTS.md` sits at the repo root and travels with your clone; recent
Claude Code versions read it natively. If your version expects
`CLAUDE.md` instead, copy (don't move) the root file:
`cp AGENTS.md CLAUDE.md` — and keep the copy in sync when the course
updates the original. Where these rules conflict with an existing
rules file, this repo's rules win within the purview of the
assignments; outside that purview the existing file stands.

## Step 3 — WORKFLOW.md

`WORKFLOW.md` sits at the repo root next to `AGENTS.md`, which points
the agent at it before design work begins.

## The /exec grant

Claude Code has no exec-router. Its trigger convention: the agent must
ask "grant execution under AGENTS-EXEC.md?" and may only run anything
after your explicit yes in chat. If you want a typed command, add a
custom slash command `.claude/commands/exec.md` containing: `Read
AGENTS-EXEC.md and run under its three-gate protocol.`

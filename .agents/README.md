# .agents/ — the coding agent's configuration

The files in this directory are read by your coding agent. They are
part of the course workflow — **do not remove or rename them**.

* `AGENTS-EXEC.md` — the verified-execution protocol. The exact command
  `/exec` loads it; without the invocation, the agent writes code but
  never runs it.
* `AGENTS-VOICE.md` — the prose register your agent follows when it
  writes the design documents and wiki pages.
* `skills/` — the course skills (`/grill`, `/review`, `/debug` and
  the style guides), discovered natively by pi, Codex and Antigravity,
  and by Claude Code and OpenCode through the shipped symlinks.

The two auditor personas your agent dispatches without your involvement:

* `design-critic/` — the hostile risk auditor, dispatched at the design's
  convergence (WORKFLOW.md, beat 5). Its findings are adjudicated by the
  team; the record lives in `plans/reports/`.
* `{go,py,rs,ts,kotlin,swift}-style/` — the style guides your agent loads
  before writing or reviewing code in each language.

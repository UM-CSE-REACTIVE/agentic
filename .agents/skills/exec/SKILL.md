---
name: exec
description: >
  Enter Verified Execution mode: suspend the write-only default and load
  the three-gate protocol. INVOKED ONLY by the exact command /exec typed
  by the operator; never auto-invoke on conversational phrases, and
  never invoke it yourself because running code seems convenient.
---

# /exec — the execution grant

On invocation: read `AGENTS-EXEC.md` at the repo root and follow its
three-gate protocol in order. The gates suspend the write-only default
for this session — code runs only as the protocol permits, and every
run is verified as the protocol requires.

Without this invocation, the write-only default holds: you write code
but never run it. An explicit yes in chat grants one run, and
`AGENTS-EXEC.md`'s protocol governs what happens after the yes.

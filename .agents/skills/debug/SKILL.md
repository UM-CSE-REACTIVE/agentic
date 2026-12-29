---
name: debug
description: >
  Systematic debugging discipline: root cause before any fix. Use when a
  bug, test failure, build failure, or unexpected behavior appears, when
  the operator invokes /debug, or pastes an error message or failing
  output.
argument-hint: >-
  [error text | log or failing-test path] — omit: use the failure just
  seen in this session
---

# Debug — root cause first

Adapted from obra/superpowers `systematic-debugging`, compressed for
density. Runs under Static Output Only until a run is granted (Phase 2).

## Iron law

No fix without a confirmed root cause. A fix not predicted by the causal
chain is a symptom patch, and a symptom patch is failure — it leaves the
cause in place to resurface elsewhere.

## Input

Accept whatever evidence grade exists: pasted error text, a path to a
log or failing test, or the most recent failure output in this session.
Establish which, then Phase 1. State the evidence grade in the reply so
the operator can correct a misread.

## Phase 1 — root cause (static; no grant needed)

1. Read the error completely — exact message, line numbers, error
   codes. Never skip past it; it often names the cause.
2. Check recent changes: `git diff`/`status`/`log`, config, dependency
   or environment drift.
3. Read the failing code path end to end, not just the failing line.
4. Diff against a working analogue: find similar code that behaves
   correctly and identify what differs — working-vs-broken is the
   fastest causal evidence there is.
5. Write the causal chain: A → B → C → symptom. Name the evidence for
   each arrow and every assumption an arrow rests on.

## Phase 2 — reproduction (dynamic; requires the exec grant)

If the pasted evidence already pins the chain, skip to Phase 3. When a
run is needed, state the exact command and the property it exercises —
**root-cause isolation** — and ask the operator for the grant ("to
reproduce I need to run X; grant execution?"). On pi with the exec
skill, the operator's grant is the exact `/exec` command, which loads
AGENTS-EXEC.md; on any other harness, an explicit yes in the operator's
reply is the grant, and the session then runs under the three-gate
protocol in `AGENTS-EXEC.md` with every reproduction run naming
root-cause isolation as its property. Reproduce consistently before
trusting a result; a non-reproducible failure means gather more
evidence, never guess.

## Phase 3 — confirm, then fix

Present the causal chain with the evidence to the operator before any
fix. The chain must explain **all** symptoms — one unexplained symptom
means the chain is unfinished; keep investigating. After confirmation:
the minimal fix at the chain's root, never at a link. If two changes
seem necessary, apply and verify one at a time so the cure is
attributable. If three fixes fail consecutively, stop: either the
chain is wrong or the problem is architectural. Document what was
tried and present the redesign question to the operator — a fourth
patch is not the next move.

## Red flags — stop

- "Just one quick fix" proposed before a chain exists.
- Multiple simultaneous changes (which one cured it?).
- A fix that passes the failing case but no arrow of the chain
  predicts.
- Declaring done without re-running the original symptom.

## Scenario playbooks

- **It worked before:** `git bisect` to the breaking commit, compare
  against the last known-good version, and name the assumption the
  change violated — fix at the assumption's source.
- **Intermittent:** races (shared mutable state), async operation
  ordering, and timing dependencies come before anything else; make the
  failure deterministic before attempting a fix — a fix for a flake you
  cannot reproduce on demand is a guess.

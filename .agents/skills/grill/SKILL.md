---
name: grill
description: >
  Stress-test a plan, design, or decision — or develop a bare idea — into
  a settled design tree and a plans/ draft, closed by a stateless
  naive-reader audit. INVOKED ONLY by the exact command /grill typed
  by the operator; never auto-invoke on conversational phrases. This is
  the convergence step of WORKFLOW.md — the operator
  declares and the agent explores first; grill closes what the
  exploration settled.
argument-hint: >-
  [draft | design doc | path] — omit: grill the current conversation, or
  start from a bare idea
---

# Grill — decision-tree interrogation

Interview protocol ported from mattpocock/skills `grilling`
(productivity); restructured to terminate in a project-plans draft and
an egm-comprehension audit. Last compared against upstream @ `688f28b`
(2026-12-15): grill is a superset — no upstream content missing.

Interview the operator relentlessly until shared understanding is
reached. Map the subject as a **design tree**: every decision branches
into the decisions that hang off it.

## Phase 0 — establish the tree

- **Argument names an artifact** (draft plan, design doc, decision
  memo): read it. Choices it commits to are settled nodes; open
  questions, unstated assumptions, and "figure out later" spots are the
  frontier. State the extracted tree before round 1.
- **No argument, non-empty session**: mine the current conversation as
  the artifact — same procedure.
- **No argument, nothing to mine**: the tree starts at the root (what
- **Seam inventory**: before round 1, list every pair of features or
  components that share a resource — state store, API endpoint, data
  format, UI chrome, protocol convention. For each seam, one node: is
  ownership and behavior at the seam stated, or silently assumed?
  Unstated seams enter the frontier as questions for the operator.
  is X, for whom/what, why now); say so and open round 1 there.

## Operator contract — what is expected of the operator per phase

- **Phase 0:** name an artifact (or offer the bare idea / current
  conversation); receive the extracted tree — no answers owed yet.
- **Rounds:** every question ships with the agent's recommended
  answer, so the operator's move per round is cheap: **"yes to all"**
  settles the whole round, **"yes"** on individual questions accepts
  their recommendations, and any **override** ("Q3: no — do X
  instead") sends that branch into the next round's frontier.
  Recommendations are never treated as decided on their own; the
  agent waits for the operator's word every round.
- **Termination:** the operator explicitly confirms shared
  understanding before any draft is written — the agent does not act
  on its own recommendations unconfirmed.
- **Plan draft:** the operator reviews the draft; this skill ends at
  the settled draft and executes nothing.
- **Naive-reader audit:** the operator overrules reported Nits and
  decides whether residual findings are accepted or folded back; the
  audit closes when the child reports clean or the operator accepts
  the residue.

## Rounds

Work the **frontier** — every decision whose prerequisites are already
settled: the questions answerable now without guessing at answers not
yet heard. Ask the whole frontier in one round. Number each question,
word it so "yes" accepts your recommended answer, and give the
recommendation:

```
❓ **Q1 - <question title>**: <body; may carry choices>

➡️ <recommended answer>
```

Wait for the answers before the next round. Each round's answers push
the frontier outward; recompute it and ask the next round. A question
that depends on one still open belongs to a later round, never this one.

**Facts are the agent's job.** When a frontier question needs a fact
from the environment (filesystem, code, tools), dispatch a fresh-context
subagent to find it — never ask the operator anything you could look up
yourself. Don't block on it: questions downstream of a running
exploration wait; the rest of the frontier asks now.

**Decisions are the operator's.** Put each to them and wait.

## Termination → plan draft

The interview ends when the frontier is empty: every branch visited,
nothing left silently assumed. Do not act before the operator confirms
shared understanding. Then write the draft into the project's `plans/`
directory, one flat markdown file per plan, following the plan skeleton
in AGENTS.md (scope header, goal, the change,
invariants, hard boundaries, acceptance criteria, an `invalidation:`
line beside the trigger, stable IDs, and a `[DEVIATION: …]` marker
wherever the interview overruled what the source artifact or conversation
had assumed).

**Standing exceptions.** When an override rejects a direction for a
load-bearing reason — one a future session would need to avoid
re-proposing it — offer to record it as a standing exception in the
project's plans contract file (`plans/README.md` in the `plans/`
directory when present); the operator decides. Skip ephemeral reasons
("not now") and self-evident ones.

## Naive-reader audit

Dispatch a fresh-context child — the `comprehension` skill's persona
(`.agents/skills/comprehension/persona.md`), `Mode: REVIEW` — on the draft path,
and nothing else in the brief that could leak session context (its
entire value is statelessness; never audit inline). On harnesses without
subagents, open a fresh session and paste the persona file plus the draft
path. Fold Blocker and Major findings back into the draft; report Nits to
the operator for overrule. Done when the child reports clean or the
operator accepts the residue.
<!-- course fork (egm/update.sh): Phase-0 seam inventory added 2026-12-25; mattpocock upstream (grilling @ 688f28b) unaffected -->

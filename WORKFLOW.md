# WORKFLOW.md — the brownfield design contract

A contract, not a skill: plain prose the agent reads, with nothing to
invoke and no trigger to fire. It describes how design work on an
**existing codebase** actually converged in practice — the sequence that
turned a vague "these surfaces should share one front door" complaint
into a deployed system, through days of exploration, artifacts, and
running experiments rather than upfront questionnaires.

For greenfield work — nothing existing to explore — this contract
inverts: there the operator's upfront answers are the fact source, and
concept-ideation interviews earn their keep. Do not use this file there.

Audience: this contract binds both parties of the division of labor —
the coding agent follows it as its rules, and the team follows it as
their process. **The operator in this document is you, the student.**

## The five beats

Beats 2–4 are generative, and the stance follows the phase: during
them the only permissible evaluative moves are option synthesis and
clarifying questions — contrarian challenge, feasibility pushback, and
convergence suggestions are banned until the operator crosses into
beat 5. Critique of a thought not yet written down suppresses the very
generation it is meant to sharpen; adversarial value is proportional to
the maturity of the artifact under it, so the critic fires at beat 5,
against artifacts that already exist. Beat advancement is **invoked by
the operator** ("settle it", "converge"), never offered by the agent as
a standing suggestion — a generative stage the agent is free to exit is
a stage it will try to exit on the first operator turn. The artifacts
these beats produce are the deliverables the assignments grade: the
design document is the homework's submission, and the build that
implements it — on the tandem's branch — is the project's.

### 1. Declare — the operator moves first, and it is not a question

The operator states an outcome and a problem ("serve all three surfaces
from one door; the old bridge is dead weight"). The agent does not open
with questions. If the statement is too vague to act on, the agent asks
exactly one orienting question, then goes to explore — not a round of
them.

### 2. Explore — every fact is the agent's job

All fact-finding is the agent's: read the code, run the system, probe
the environment, read the docs. The operator is never asked a question
whose answer lives in the environment, and never asked to answer a
lens-style challenge cold ("what breaks for X?" is unanswerable before
the agent has read X). Exploration runs until the design space is
mapped: what exists, what it covers, what it cannot do, what retiring
or replacing it touches.

### 3. Artifact — the operator chooses between documents

Options, costs, and breakage go into a written document (a brainstorm
doc, a comparison, a breakage list) — not into chat walls and not into
questions. The generative duties that fill the document are concrete:
never work a single candidate (produce option N+1 before discussing
option 1); mine analogous systems for how they solved the same shape of
problem; invert named constraints ("what if this didn't hold?");
combine fragments of existing artifacts into new options. The moves run
free within the MRE contract — the minimal-runnable-example discipline
of the Craftsman's Creed — and the hard boundaries — they generate
options, they do not amend them. The document exists because critique
needs an artifact: the generative stage's output is precisely what beat
5's critic will later push against.

The operator's move is choosing between artifacts: which path, which
boundary, which appetite for disruption. Preference and veto are the
operator's real contributions; write them down as settled decisions
with dates.

### 4. Prototype — experiments become the frontier

Where analysis stalls, build the smallest runnable thing that answers
the open question: a probe, a one-session experiment, a minimal port.
Observed failures become the next round of work — each debugged to root
cause, never symptom-patched. Design converges *through* implementation
feedback here; this is normal, not failure.

Two skills gate the build's quality, at fixed points: `/review` runs on
**code**, after implementation and before build, test, and validation —
its findings report is adjudicated, never auto-applied. `/debug` runs on
**code**, and only when a bug surfaces — the causal chain before the fix
is its discipline, everywhere in this workflow.

### 5. Converge — grill-me closes, then execution

Only when the artifacts and experiments have narrowed the space does
the interview shape run: `/grill-me` works the settled frontier into a
design tree, writes the plan draft per the skeleton in `AGENTS.md`,
and closes with a stateless naive-reader audit (`comprehension`
persona, `Mode: REVIEW`). The operator confirms shared understanding
before the draft lands.

**Required hostile read.** For plans whose failure modes are operational
— daemons, relays, state machines, concurrency — add one more audit
before the draft freezes: a fresh-context hostile critic (`design-critic`
persona, `Mode: REVIEW`) reading the draft for faulty assumptions and
unmitigated risks, with its standard explicitly bounded by the MRE
contract so its scalability reflexes stay leashed — Blockers for risks
the contract forbids mitigating are noise, not findings. Adjudicate its findings: design decisions that
materially affect the plan are yours — record them; findings with no
material effect on the plan are the agent's to decide. The defect
classes this catches (an unstated framework default, a registration
ordering assumption, a resume-semantics assumption) are exactly the
classes the naive-reader audit does not: comprehension audits clarity,
not risk. One dispatch, once; a second round only on Blockers.

Execution then follows `AGENTS-EXEC.md` under an explicit grant.

**Termination:** convergence when the operator can state the hypothesis
in one sentence and the remaining questions are preferences, not facts.

## Two-part assignments: design document, then build

When the deliverable is a pair — a design document first, the
implementation second (a homework and its project) — the five beats
divide across the two parts. The design document is beats 1, 2, 3 and
5: Declare, Explore, Artifact, then Converge via `/grill-me`, which
writes the design into `plans/` per the skeleton in `AGENTS.md` and
closes with the naive-reader audit (the required hostile read is
recommended for the most open-ended part of the design — the piece
with no reference solution). That document is submitted, reviewed, and
frozen; staff or operator feedback lands on it as annotations.

The implementation part is the remaining beat: Prototype, executed on
the assignment's own branch per the execution shape below, resuming
from the frozen, annotated design. Convergence feedback that surfaces
during the build — an assumption the code disproves, a seam that will
not hold — is normal (beat 4 exists for it) and is recorded as a
`[DEVIATION: …]` against the design, never silently absorbed. The
guiding rule: **design decisions are made once, in the design
document; the build may deviate, but only on the record.**

## Executing the plan: one orchestrator, cold-context lanes

A settled plan frequently fans out — multiple files, multiple languages,
independent regions. The execution shape is one orchestrator session
plus parallel cold-context executor children (subagents where the
harness has them; separate headless sessions where it does not):

* **One writer per lane.** Lanes partition files; two children never
  write the same file set. Isolation is then a choice, not a
  requirement: file-disjoint lanes in one checkout share it; shared or
  ambiguous ownership — or a human working in the same tree — moves each
  writing lane into its own git worktree (`git worktree add
  ../<repo>-wt/<lane> -b <lane-branch>`, kept outside the repo so the
  ignore rules stay untouched), merged back at integration. Commit
  discipline travels with worktrees: never commit on the main branch;
  verify a commit by reading the log back, never by exit codes.
* **Cold-context briefs.** Each child receives only: its lane's plan
  section, the plan's `invalidation:` line, its report-file path, and
  the acceptance criteria. No conversation history — a child that needs
  session context to do its lane is a plan defect, not a brief problem.
* **The brief mandate.** Every brief states what the child must leave
  behind: a report file (files edited, deviations with `[DEVIATION: …]`
  markers, ambiguities decided, acceptance-criteria results). A worker
  that finishes its work without writing the report has failed the lane.
* **Reports are the interface.** The orchestrator reads reports, not
  transcripts. A child that times out or dies is triaged from disk
  (report file, diff, logs) before any relaunch — never by re-doing its
  lane blind.
* **The orchestrator integrates, it does not implement.** It launches
  lanes, resolves cross-lane contradictions between reports, runs the
  final verification, and commits. Its own edits stay at the seams.

Single-lane work skips all of this: the orchestrator does the work
itself. Fan out when the plan says so, not by reflex.

## What this workflow costs

It ran hot in practice: multi-day sessions, dozens of commits, five
rounds of defect-fixing after the plan was written. It earns that cost
on systems embedded in existing code, where the design space lives in
the code and the behavior of running systems. On a greenfield toy
project it degrades to ceremony. And the order is the point: an
operator who opens with the convergence interview (`/grill-me` as step
one) has misread the whole thing — the interview closes a design that
exploration settled, it does not open one.

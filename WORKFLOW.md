# WORKFLOW.md — the brownfield design contract

This workflow describes how *design* can be used to build on an **existing
codebase**, through days of exploration, artifacts, and running experiments. It is an
adaptation and simplification of the full Elephant-Goldfish pipeline.

For greenfield work, such as 498-002's MDE projects, concept-ideation interviews are
the fact source. Do not use this workflow for greenfield work, consider the
[greenfield workflow](https://github.com/UM-CSE-REACTIVE/embedded) instead.

## Roles: who is the source of what

This contract binds both parties to the division of labor. The coding agent follows
it as its rules, and students follow it as their process. **The operator in this
document is you, the student.**

* **The teaching staff is the requirements source.** These requirements state only what
  the operator will be graded upon. The operator, with the agent's aide, fleshes out
  design and implementation specifications according to their taste and judgement,
  always ensuring that their choices do not contradict the requirements provided by
  the teaching staff.
* **The operator is the choice adjudicator.** The agent outlines design and
  implementation specifications; the operator fleshes out and **decides**. The agent
  never decides the scope, the base pick, or the design direction: it presents
  artifacts and the operator chooses.
* **The agent is the artifact factory.** Every document, table, diagram,
  questionnaire draft, and critique is the agent's job. The students' work is
  choices, decisions, and the viva, the course's oral examination they must be able
  to pass.

## Two-part assignments: design document, then implementation

Each project is a two-part pair on its own branch, as shown in the *getting-started*
guide. The homework part is the *design phase*, comprising the `Declare → Explore →
Artifact → Confirm → Converge` stages or *beats* of the workflow. The `Converge`
stage concludes by you invoking the `/grill` skill of the workflow, which writes the
design into `plans/` per the skeleton in `AGENTS.md` and closes with the naive-reader
audit (the hostile read is recommended for the most open-ended part of the
design, the piece with no reference solution, and required for design with operational
failure mode). Address any issues brought up by
`/grill` and repeat the `Artifact → Confirm → Converge` stages as many times as
necessary. Once you're satisfied with the output of `/grill`, post your design
document, found in `plans/`, to your repo's Wiki and submit it for grading; staff or
operator feedback lands on it as annotations.

Building the project itself is the *implementation phase*, comprising the `Code` and
`Validate` stages. Before starting the *implementation phase*, you must address the
teaching staff's feedback and grading annotations in your *design document*. Then
have your agent code your implementation based on the updated design document. Invoke
the `/review` skill on your code, address any issues found and repeat until you're
satisfied. Then run `/exec` on your code to build and validate your implementation.
When a bug is found, `/exec` will automatically run the `/debug` skill to find its
root cause. You can also run this `/debug` skill manually as necessary.

## The design beats

Beats 2–4 of the workflow are generative. During them the only permissible evaluative
operations are option synthesis and clarifying questions. Contrarian challenge,
feasibility pushback, and convergence suggestions are banned until the operator
crosses into beat 5. Why? Critique of a thought not yet written down suppresses the
very generation it is meant to sharpen. Adversarial value is proportional to the
maturity of the artifact under it, so the critic is only allowed to fire at beat 5,
against artifacts that already exist.

Beat advancement is **invoked by the operator** ("settle it", "converge"), never
offered by the agent as a standing suggestion. If the agent is free to exit a
generative stage, it will try to exit on the first turn. The document these beats
produce is the homework's design document, to be submitted for grading; the
implementation that builds from the design document is the project's code submission.

### Beat 1. Declare: the operator moves first, the agent does not open the workflow

The operator states an outcome and a problem ("Write a `coding agent harness` that
builds on the two tutorials, verbatim"). The agent does not open with questions. If
the statement is too vague to act on, the agent asks exactly **one** orienting
question, not a round of Q&A, then goes to explore.

### Beat 2. Explore: every fact is the agent's job

All fact-finding is the agent's: read the code, run the system, probe the
environment, read the docs. The operator is never asked a question whose answer lives
in the environment, and never asked to answer an edge-case challenge cold ("what
breaks for X?" is unanswerable before the agent has read X). Exploration runs until
the design space is mapped: what exists, what it covers, what it cannot do, what
retiring or replacing it touches.

### Beat 3. Artifact: the operator chooses between documents

Options, costs, and breakage go into a written document (a brainstorm doc, a
comparison, a breakage list) — not into chat walls and not into questions. The
generative duties that fill the document are concrete: never work a single candidate
(produce option N+1 before discussing option 1); mine analogous systems for how they
solved the same shape of problem; invert named constraints ("what if this didn't
hold?"); combine fragments of existing artifacts into new options. The moves run free
within the MRE contract, the minimal-runnable-example discipline of the Craftsman's
Creed, and the hard boundaries. They generate options, they do not amend them. The
document exists because critique needs an artifact: the generative stage's output is
precisely what beat 5's critic will later push against.

The operator's move is choosing between artifacts: which path, which boundary, which
appetite for disruption. Preference and veto are the operator's real contributions;
write them down as settled decisions with dates.

### Beat 4. Confirm: experiments become the frontier

Where analysis stalls, build the smallest runnable thing that answers the open
question: a probe, a one-session experiment, a minimal port. Each probe runs under an
explicit execution grant from the operator: a *yes* in chat. Observed failures become
the next round of work: each debugged to root cause, never symptom-patched. Design
converges *through* the probes' feedback here; this is normal, not failure. What a
probe disproves folds back into stages 2 and 3 — nothing is frozen yet, so there is
nothing to deviate from, and convergence does not proceed until the disproof is
resolved.

### Beat 5. Converge: grill closes, then execution

Only when the artifacts and experiments have narrowed the space does the interview
shape run: `/grill` works the settled frontier into a design tree, writes the plan
draft per the skeleton in `AGENTS.md`, and closes with a stateless naive-reader audit
(`comprehension` persona, `Mode: REVIEW`). The plan is both the decision record and
the execution contract: per the skeleton, a plan that fans out names its `lane-mode`
here, at plan-writing time — mid-run migration between shapes is not possible, so
the implementation phase follows a shape that is already written. The **execution
shape** is how the implementation gets written: by one agent working alone, or by
parallel lanes. **A lane** is one file set that a single cold-context agent — no
conversation history — writes by itself, reporting back what it changed. Build,
run, test, and validate are never fanned out; they run once, on the integrated
whole, under the `/exec` grant. The operator confirms shared understanding before
the draft lands.

**Required hostile read.** For plans whose failure modes are operational, such as
daemons, relays, state machines, and concurrency, add one more audit before the draft
freezes: a fresh-context hostile critic (`design-critic` persona, `Mode: REVIEW`)
reading the draft for faulty assumptions and unmitigated risks, with its standard
explicitly bounded by the MRE contract so its scalability reflexes stay leashed.
Blockers for risks the contract already excluded are not presented as findings. You,
the operator, adjudicate the hostile-reader's findings: design decisions that
materially affect the plan; findings with no material effect on the plan are left to
the agent to decide. The defect classes this catches (an unstated framework default,
a registration ordering assumption, a resume-semantics assumption) are exactly the
classes the naive-reader audit does not: comprehension audits clarity, not risk,
whereas the hostile-reader roots out Blockers.

A finding that reopens the design sends the work back to stages 2 and
3; convergence re-runs on the revised frontier, within the dispatch
bounds above, until the audits pass or the operator decides to move on.

**Termination:** convergence when the operator can state the hypothesis
in one sentence and the remaining questions are preferences, not facts.

## The implementation phase

The *implementation phase* resumes from the frozen, annotated design,
after teaching staff's annotations have been addressed. The implementation
phase runs in two stages under an explicit execution grant per the rules layer.

**Code**: your agent codes the implementation from the design on the assignment's own
branch. Loop on `/review`: the skill runs on **code**, after implementation and before
build, test, and validation; its findings report is adjudicated by **you**, the
operator, never auto-applied, and the address-and-recode cycle repeats until you're
satisfied.

**Validate**: then run `/exec` on your code, the three-gate protocol: build, run,
test, and validate, with `/debug` when a bug surfaces. You can also run `/debug`
manually as necessary.

Surprises that surface during either stage — an assumption the code disproves, a seam
that will not hold — are recorded as a `[DEVIATION: …]` against the design, never
silently absorbed. The guiding rule: **design decisions are made once, in the design
document; the implementation may deviate, but always on record.**

### Executing the plan: one orchestrator, cold-context lanes

A settled plan frequently fans out during the `Code` stage: multiple
files, multiple languages, independent regions. The execution shape is
one orchestrator session plus parallel cold-context lane children
(subagents where the harness has them; separate headless sessions
where it does not):

* **One writer per lane.** Lanes partition files; two children never
  write the same file set. Isolation is then a choice, not a
  requirement: file-disjoint lanes in one checkout share it; shared or
  ambiguous ownership, or a human working in the same tree, moves each
  writing lane into its own git worktree (`git worktree add
  ../<repo>-wt/<lane> -b <lane-branch>`, kept outside the repo so the
  ignore rules stay untouched), merged back at integration. Commit
  discipline travels with worktrees: never commit on the main branch;
  verify a commit by reading the log back, never by exit codes.
* **Cold-context briefs.** Each child receives only: its lane's plan
  section, the plan's `invalidation:` line, its report-file path, and
  the acceptance criteria. No conversation history: a child that needs
  session context to do its lane is a plan defect, not a brief problem.
* **The brief mandate.** Every brief states what the child must leave
  behind: a report file (files edited, deviations with `[DEVIATION: …]`
  markers, ambiguities decided, acceptance-criteria results; and a
  closing remaining-items review — outcome compared against the original
  request, not the last subtask, what remains labeled requested /
  necessary / related / optional; none is a valid answer, never invent
  work). A worker
  that finishes its work without writing the report has failed the lane.
* **Reports are the interface.** The orchestrator reads reports, not
  transcripts. A child that times out or dies is triaged from disk
  (report file, diff, logs) before any relaunch, never by re-doing its
  lane blind.
* **The orchestrator integrates, it does not implement.** It launches
  lanes, resolves cross-lane contradictions between reports, runs the
  final verification, and commits. Its own edits stay at the seams.

Once the lanes report and the orchestrator has integrated, the `Code`
stage closes through the skills loop: invoke `/review` on the
integrated code, address any issues found — re-fanning lanes when the
fixes partition cleanly — and repeat until you're satisfied. Then
`/exec` opens the `Validate` stage: build and validate the
implementation, with `/debug` running automatically on any bug it
finds, or manually as necessary.

Single-lane work skips the fan-out, not the loop: the orchestrator
does the work itself, then runs the same `/review` → `/exec`
sequence. Fan out when the plan says so, not by reflex.

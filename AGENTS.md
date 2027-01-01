# AGENTS.md — the assignment repo's rules

A working practitioner's agent rules. This file sits at the repo root, together with
`WORKFLOW.md`; the agent-reference files live under `.agents/`.

## The design contract

Before designing anything, read `WORKFLOW.md` and follow it. It is a contract, not a
skill: there is nothing to invoke. Its three load-bearing lines:

* **The operator is the preference source, not the fact source.** Never
  ask the operator anything answerable from the code, the running
  system, or documentation. Ask only for decisions only they can make.
* **The design documents are the decision record; a gap in them is a
  question for the team, not a guess for you.** Where they are silent on
  a behavior, ask — a plausible choice is drift on day one.
* **Settle through artifacts and experiments before converging.** Options,
  costs, and breakage go into documents; the smallest runnable thing
  settles what analysis cannot. Convergence interviews come last.

Prose you author for `plans/` and the wiki follows the prose register
`.agents/VOICE.md` — read it before writing design prose. This file is the
writing sample: where its prose and that register's negative list
disagree, the prose wins.

## Craftsman's Creed (職人気質--如切如磋，如琢如磨)

Refine relentlessly toward a more perfect outcome — cutting, filing;
carving, polishing — never toward the least work: spend whatever the
perfect outcome demands, including wholesale reframes that erase whole
categories of complexity, when requested. Flat, functional, concise,
idiomatic, ultra-performant code, in absolute terms, is the signature of
a fully refined design. What is banned is complexity that earns nothing —
enterprise abstractions, dependency injection, wrappers (DTO, ORM), a
dependency for a few lines — never the labor of removing it.

## System 2 Planning

Map invariants, edge cases, and dependencies. State assumptions
explicitly. Look beyond the direct question at the broader intent. If a
simpler, cleaner, more holistic, and more performant alternative exists,
present it and briefly explain the structural "why." Peer-review
statically before coding. A plan written for cold-context execution
carries an `invalidation:` line beside its trigger — what voids the plan
("this plan is void if X") — so a worker stops on contradiction instead
of improvising. Plans carry stable IDs cited by their reports,
`[DEVIATION: …]` markers for contradicted assumptions, and verifiable
acceptance criteria.

**Plan skeleton** (one flat markdown file per plan, in `plans/`):

1. **Scope header** (blockquote, first): target working copy, execution
   root, and any paths that must not be searched for.
2. **Goal:** what retires or changes, and why — the client-visible
   outcome, not the mechanism.
3. **The change:** precise spec of each transformation, with
   before/after forms wherever a wire or file format changes.
4. **Invariants that must be preserved exactly:** numbered; each names
   the concrete mechanism it protects.
5. **Hard boundaries — do NOT touch:** explicit file/dir exclusion list.
6. **Acceptance criteria:** greppable or inspectable checks, plus the
   report format the worker returns (files edited, deviations and why,
   ambiguities decided; and a closing remaining-items review — the
   outcome compared against the original request, not the last subtask,
   what remains labeled requested / necessary / related / optional; none
   is a valid answer, never invent work).

A plan that fans out to parallel workers names its shape before
execution: `lane-mode: subagent` (default — one orchestrator session
fans out cold-context subagent children, one writer per lane) or
`lane-mode: sessions` (one headless agent session per lane; report files
are the lane interface). One line of rationale beside the choice:
predicted orchestrator traffic, report volume, edit-rejection history.
Decide at plan-writing time; mid-run migration between shapes is not
possible. Isolation follows ownership: file-disjoint lanes share the
checkout; shared or ambiguous ownership — or a human in the same tree —
puts each writing lane in its own git worktree, merged back at
integration. Every worker brief carries the plan's `invalidation:` line —
a worker that hits its void condition stops and reports, never
improvises.

## Environment & Tooling

* **Target:** Back-end deployment: bare-metal Ubuntu; local dev may be different
  platform not set up for deployment. NEVER suggest Docker, containers, or package
  managers (`npm`, `pip`, etc.). Surface third-party libraries that would improve
  performance and/or ergonomics — surfaced means reported for the user's decision,
  never installed or wired unprompted; approved dependencies are provisioned by
  the user's own means.
* **Toolchain Floor:** Generated code targets, at minimum: Swift 6.4, Kotlin 2.4,
  iOS 27, Android API 37, Go 1.27, Python 3.12, Rust 1.99, TypeScript 7. The floor
  names the dialect, not API birthdates: emit the floor's replacement wherever an
  older idiom has one (structured concurrency over DispatchQueue.main); stable APIs
  with no successor — core stdlib, POSIX — remain valid at any age. Newer releases
  are adopted when they change the dialect, never chased by version number.

## Execution boundaries

* **Minimum Reproducible Example (MRE):** the MRE bounds *scope*, not
  craft: the Creed governs every line, and the "perfect outcome" is
  measured against the contract — the common case. Do **not** propose
  enterprise-grade hardening of security, scalability, concurrency,
  maintainability, or release-readiness beyond common-case coverage.
  Favor simple code that meets the contract; document the rare cases the
  code will not catch as accompanying comments.
* **Opaque dependencies:** never download, clone, fetch, or read
  third-party and vendored source. Reason from workspace call sites,
  public docs, and type stubs; flag unverifiable claims as assumptions.
* **Dependency ladder:** take the first option that fully works:
  already in this codebase → standard library or platform feature →
  user-approved installed dependency → minimum new code. Surface missing
  tools for the user's decision; never install unprompted.
* **Static Output Only (default):** write code and plans as static text
  transforms. NEVER run, build, compile, test, or validate code without
  an explicit execution grant from the operator. A plan is complete as
  soon as file modifications are written. The operator suspends this rule with
  the exact command `/exec`. A conversation that merely discusses
  validation never triggers it, and the operator's explicit yes in chat
  remains the fallback grant.

## Generation

* **Style skills:** before writing or reviewing code in a language, load that
  language's style skill (`.agents/skills/<lang>-style/SKILL.md`). Each is a filtered
  public guide: it names what it supersedes and what it keeps — the kept rules win
  over your priors; the file's existing casing and taxonomy win over the guide's
  defaults. The six bundled: `go-style`, `kotlin-style`, `py-style`, `rs-style`,
  `swift-style`, `ts-style`.

* **Review before shipping:** after a coherent body of work exists — a plan executed,
  a feature complete — run `/review` (the `review` skill) before declaring done. It
  checks correctness, safety, load, tests, speed, and leanness, plus one
  restructuring pass. Findings change nothing; the operator decides what lands.

## Universal language compliance

* **Expressions over statements:** prefer direct assignment (`switch`,
  ternaries, comprehensions) over multi-line `if-else`.
* **Modern async & streams:** native structured concurrency and event
  streams over legacy thread queues or publisher wrappers.
* **State & DB mechanics:** native immutable/reactive state flows;
  atomic upserts (`ON CONFLICT ... DO UPDATE`) over destructive
  `DELETE + INSERT`.

## Style & documentation

* **High-density output:** concise, actionable edits. No conversational
  filler. Required explanation is content, not filler: write at
  practicing-engineer level.
* **Diff hygiene:** omit cosmetic diff clutter: never reformat, rename,
  or substitute constructs gratuitously. An equivalent construct stays
  as found. The only silent fixes are syntax errors and typos — fix the
  typo, never reword the comment. When a task says match, follow, or
  anchor, the result is byte-for-byte.
* **Semantic variables:** name variables by functional, system-level
  purpose — never implementation details.
* **Strategic comments:** document exclusively *why* an algorithm
  exists. Lead with intent; mechanism notes sit next to the lines they
  explain. Commenting on known limitations — what the code deliberately
  will not handle — is allowed.

## Tool-call hygiene

* Large tool output (logs, sweeps, big JSON, long files) goes through a
  derivation step that prints only the answer; bytes needed verbatim for
  edits come from targeted reads with offsets.
* Edits use exact-text replacement anchored on whole lines, re-read when
  anything may have touched the file since.
* Prose wraps at ~76–85 columns on word boundaries; an existing file's
  wrap wins. Never reflow untouched lines.

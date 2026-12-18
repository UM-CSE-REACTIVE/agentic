# plans — design documents and execution records

This directory holds the working design documents for the course's
assignments — one markdown file per homework: `HW1.md`, `HW2.md`,
`HW3.md`. The submitted copies live on your repo's GitHub wiki; this
directory is where the work happens, versioned on the assignment's
branch so every revision is diffable.

## What a plan file contains

Follow the plan skeleton in `AGENTS.md`: a scope header, the goal,
invariants, hard boundaries, acceptance criteria, and an
`invalidation:` line beside the trigger — what would void the plan.
Mark every place the build overrules the design with a
`[DEVIATION: …]` marker and a one-line reason.

## Working rules

- **Design decisions are made once, in the design document.** The
  build may deviate, but only on the record.
- **Commit plans on the assignment's branch** (`llmPlay`, `llmContext`,
  `llmAction`), never on `main` — the branch is the feature set, and
  the design document is part of it.
- **The wiki page is the submission**, not this file: when the design
  document is due, copy the settled version to the wiki. Keep the two
  in sync while the assignment is open; after grading, the wiki copy
  is canonical.
- **Execution records live in the plan file too**: deviations from the
  design with reasons, acceptance-criteria outcomes, and verification
  results (fresh-clone build, interop checks) accumulate here as the
  build proceeds — they feed the project's wiki page at submission.

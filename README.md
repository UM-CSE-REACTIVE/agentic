# UM EECS 498 Agentic AI tutorials and ULCS projects repo template

A downloadable design workflow for UM EECS 498-00\[28\]'s tutorials and 008's ULCS
projects. The workflow comprises the rules, skills, and folders to hold the design
plans, back-end `harnessd`, and front-end `Agent` code.

We assume you have created a private repository from this course template following
the [getting-started guide](https://agentic.eecs.umich.edu/getting-started-github)
and cloned your repo locally. Everything the workflow produces lives in your
repository: this `README.md`, `WORKFLOW.md`, and the subfolders below.

## What ships in the template

```
agentic/
├── README.md            ← you are here
├── HONOR-CODE-PLEDGE.md the Honor Code Pledge (you sign this once; submit as a wiki page)
├── AGENTS.md            the agent's standing rules (your agent reads this)
├── WORKFLOW.md          the design contract (you read, agent enforced)
├── Agent/               your front end (iOS SwiftUI, Android Compose)
├── harnessd/            your back end (on Ubuntu server)
├── plans/               your design documents
├── .gitignore           the course gitignore rules (build artifacts, caches)
├── .claude/skills       → .agents/skills (symlink, for Claude Code)
├── .opencode/skills     → .agents/skills (symlink, for OpenCode)
├── .agents/README.md    inventory of what else ships in .agents/
└── .agents/skills/      (for Antigravity, Codex, pi)
    ├── grill/           converge a settled design into a plan draft
    ├── review/          code review: bugs, risk, leanness, restructuring
    ├── exec/            build, test, validate
    └── debug/           root cause before any fix
```

## The ULCS projects

Each ULCS project is a two-part pair on its own branch, as shown in the
*getting-started* guide. The homework part is the *design phase*, comprising the
`Declare → Explore → Artifact → Confirm → Converge` stages of the workflow. The
`Converge` stage concludes by you invoking the `/grill` skill of the workflow.
Address any issues brought up by `/grill` and repeat the `Artifact → Confirm →
Converge` stages as many times as necessary. Once you're satisfied with the output of
`/grill`, post your design document in `plans/` to your repo's Wiki and submit it for
grading. 

Building the project itself is the *implementation phase*, comprising the `Code` and
`Validate` stages. Before starting the *implementation phase*, fold in the teaching
staff's feedback and grading annotations to your *design document*. Then have your
agent code your implementation based on the updated design document. Invoke the
`/review` skill on your code, address any issues found and repeat until you're
satisfied. Then run `/exec` on your code to build and validate your implementation.
When a bug is found, `/exec` will automatically run the `/debug` skill to find its
root cause. You can also run this `/debug` skill manually if you want.

## Installation

Models may change during a project, but you may find it simpler to pick *one* coding
agent for the semester, or at least the duration of a project (Claude with Anthropic
models, Codex with ChatGPT, Antigravity with Gemini, OpenCode or pi with open-weight
models).

**Step 1 — pick your harness.** The repo ships `.claude/skills` and
`.opencode/skills` as symlinks to `.agents/skills/`, which pi, Codex and Antigravity
also discover natively. On Windows, if your cloned repo does not live completely
inside WSL, the symlinks may become plain text files; in which case, you'd need to
run `cp -R .agents/skills .claude/skills` (or the `.opencode/skills` variant).

If your harness is not listed: point it at the `AGENTS.md` at the repo root and
concatenate `.agents/skills/*/SKILL.md` into one `SKILLS.md` the agent can be pointed
at.

Where this workflow's rules conflict with an existing rules file, this workflow's
rules win within the purview of the workflow — the course brownfield agentic design
work; outside that purview the existing file stands.

**NOTE.** The native-discovery claims are verified against each harness's current
documentation; verify against your harness's own docs if anything misbehaves.

**Step 2 — open your project repo in your agent** and start a session. The agent now
carries the rules. Tell it: "read `WORKFLOW.md` and start beat 1." The contract tells
the agent how to behave for the rest of the project: it explores, builds artifacts,
and asks you for decisions you **must** make to complete the assignments; it never
writes code before beat 6. You must read `WORKFLOW.md` also to familiarize yourself
with the cadence of the workflow.

**Step 3 — know the commands.** Type them exactly, lowercase:

- `/grill` — when the design space is explored and you want the decisions locked into
  the *design document* (**not** before — see the *trap* below).
- `/review` — applies to *code*: run it after implementation, before build, test, and
  validation — it returns a findings report you adjudicate.
- `/exec` — grants agent permission to build and run code: it suspends the write-only
  default and loads the three-gate protocol; your harness's own approval prompts may
  still apply.
- `/debug` — applies to *code*, and only when a bug surfaces; the agent must find the
  root cause before fixing anything.

Granting permission to run code is deliberate: by default, the agent writes code but
never runs it. When it says it needs to run something to verify, reply with an
explicit *yes*, or type the exact command `/exec`. The protocol it then follows is
the repo's verified-execution protocol, documented in `agents/AGENTS-EXEC.md`. You
may need to run two instances of your agent, one on your laptop and another on your
backend server. Your laptop may not be set up to build, validate, test your back-end
code (missing HTTPS support and SQLite db, for example) and vice versa your server
may not be set up to build, validate, text your front-end code (missing Xcode or
Android Studio). Hence the explicit `/exec` command.

## The one trap

Do not start an assignment with `/grill`. That command *completes* the design
process, not to start it: it interviews you to lock in design decisions---there is
nothing to lock in until you and your agent have explored, considered alternatives,
and confirmed the risky assumptions. `WORKFLOW.md`'s five beats run first: `Declare →
Explore → Artifact → Confirm → Converge` and `/grill` is beat five — all five beats
are the design document. Code submissions come after the design, code review, and validation sessions, so no code is graded before the design has survived review and
testing.

## Keeping current with the course

The course staff may update this repo during the semester (skill fixes, rule
updates). Pick them up from `main` and merge them into your assignment branch:

```bash
$ git checkout main
$ git pull
$ git checkout llmPlay
$ git merge main
```

<hr>

Prepared by Sugih Jamin — credits and acknowledgements:
[CREDITS.md](CREDITS.md).

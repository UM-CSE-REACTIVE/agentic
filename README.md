# UM EECS 498 Agentic AI tutorials and ULCS projects repo template

A downloadable design workflow for UM EECS 498-00\[28\]'s tutorials and 008's ULCS
projects. The workflow comprises the rules, skills, and folders to hold the design
plans, back-end `harnessd`, and front-end `Agent` code.

We assume you have created a private repository from this course template following
the [getting-started guide](https://agentic.eecs.umich.edu/asns/getting-started-github)
and cloned your repo locally. Everything the workflow produces lives in this
repository.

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
    ├── coach/           viva-prep tutor: explain, dissect, quiz (HOWTO-COACH.md)
    ├── review/          code review: bugs, risk, leanness, restructuring
    ├── exec/            build, test, validate
    ├── coach/           viva-prep tutor: explain, dissect, quiz (HOWTO-COACH.md)
    └── debug/           root cause before any fix
```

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
rules win within the purview of the workflow: the course's brownfield agentic
tutorials and projects--design and implementation; outside that purview the existing
file stands.

**NOTE.** The `skills/` folder setups are verified against each harness's current
documentation; verify against your harness's own docs if anything misbehaves.

**Step 2 — open your project repo in your agent** and start a session. The agent now
carries the rules. Tell it: "read `WORKFLOW.md` and start beat 1." The contract tells
the agent how to behave for the rest of the project: it explores, builds artifacts,
and asks you for decisions you **must** make to complete the assignments; it never
writes code before the implementation phase. You are also **required** to read
`WORKFLOW.md` also to familiarize yourself with the cadence of the workflow.

**Step 3 — know the commands.** Type them exactly, lowercase:

- `/grill` — when the design space is explored and you want the decisions locked into
  the *design document* (**not** before — see the *trap* below).
- `/review` — applies to *code*: run it after implementation, before build, test, and
  validation — it returns a findings report you adjudicate.
- `/exec` — grants agent permission to build and run *code*: it suspends the
  write-only default and loads the three-gate protocol; your harness's own approval
  prompts may still apply.
- `/debug` — applies to *code*, and only when a bug surfaces; the agent must find the
  root cause before fixing anything.
- `/coach` — optional viva-prep tutor (see `HOWTO-COACH.md`): dissects a file you
  wrote, teaches a topic, or quizzes you on your recent commits with skeptical
  grading. Never auto-invoked; nothing it produces is graded.

Granting permission to run code is deliberate: by default, the agent writes code but
never runs it. When it says it needs to run something to verify, reply with an
explicit *yes*, or type the exact command `/exec`. The protocol it then follows is
the repo's verified-execution protocol, documented in `agents/AGENTS-EXEC.md`. You
may need to clone your repo twice and run two instances of your agent, one on your
laptop and another on your backend server. Your laptop may not be set up to build,
validate, test your back-end code (missing HTTPS support and SQLite db, for example)
and vice versa your server may not be set up to build, validate, and test your
front-end code (missing Xcode or Android Studio). Hence the explicit `/exec` command.

## The one trap

Do not start an assignment with `/grill`. That command *completes* the design
process, not to start it: it interviews you to lock in design decisions---there is
nothing to lock in until you and your agent have explored, considered alternatives,
and confirmed the risky assumptions. `WORKFLOW.md`'s five beats run first: `Declare →
Explore → Artifact → Confirm → Converge` and `/grill` is beat five — all five beats
are the design document. Code submissions come after the design, code review, and
validation sessions, so no code is graded before the design has survived review and
testing.

## Architecture Baseline

> **Standing rules.** This section and **Master Competency** below hold for every
> tutorial, homework, and project in this course. Assignment specs add instances and
> never override them.

The architecture, separation of concerns, code structure and naming must match those of the
tutorials. If your code has a different structure or naming scheme we **will not grade it**
and you will receive ZERO points. This baseline binds all six tutorials. An assignment spec
states where it also binds that assignment's two-part homework and project.

Compatibility, in both directions:
- Your tutorial front ends must work with our back end on `mada.eecs.umich.edu`.
- Your tutorial front ends must continue to work with your project back end.
- Our tutorial front ends must work with your cloud-hosted tutorial and project back end.

One major implication of the interoperability requirement is that you cannot modify the
API and data format used to communicate with the back-end harness, nor introduce new ones
beyond those an assignment spec defines. Each such endpoint must re-use the `OpenAIRequest`
data format **as is**. You also **cannot modify the SQLite database schema** used by the backend.

## Master Competency

During viva (in-person oral exams), you will be asked to do one or more of the following:
- pinpoint where in your code certain functionalities are implemented,
- explain how your code implements certain functionalities,
- explain what a certain piece of your code does and why your program needs it---what are the
  consequences of removing it,
- modify your code to achieve a specific outcome,
- provide engineering justification for your design and implementation choices, and/or
- provide alternative design and/or implementation and discuss the pros and cons.

The above encompasses both the code in the tutorials, which must be an integral part of
your projects, and code you wrote in addition. If you are late to or absent from a viva, you and your
team will receive ZERO points for questions not answered correctly and in depth.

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

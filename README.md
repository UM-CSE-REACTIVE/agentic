# UM EECS 498-008 Agentic AI assignment repo template

This repo is the starting point for UM EECS 498-008's assignments. Clone it (see the [getting-started guide](https://reactive.eecs.umich.edu/asns/getting-started-github)). It is the single repo
hosting all of your tutorials and projects: 
- the back end in `harnessd/`, 
- the front ends in `Agent/`, 
- design documents in `plans/`, and
- your submissions for grading in its Wiki.

## What ships in the template

```
agentic/
├── README.md            ← you are here
├── HONOR-CODE-PLEDGE.md the Honor Code Pledge (you sign this once; submit as a wiki page)
├── AGENTS.md            the agent's standing rules (your agent reads this)
├── AGENTS-EXEC.md       the permission-to-run-anything protocol (read by agent)
├── WORKFLOW.md          the design contract (you read, agent enforced)
├── Agent/               your front end (iOS SwiftUI, Android Compose)
├── harnessd/            your back end (on Ubuntu server)
├── plans/               your design documents
├── .gitignore           the course gitignore rules (build artifacts, caches)
├── .claude/skills       → .agents/skills (symlink, for Claude Code)
├── .opencode/skills     → .agents/skills (symlink, for OpenCode)
└── .agents/skills/      (for Antigravity, Codex, pi)
    ├── grill-me/        converge a settled design into a plan draft
    ├── comprehension/   naive-reader auditor (a EGM persona, not a command)
    ├── design-critic/   hostile risk auditor for operational plans (EGM persona)
    ├── review/          code review: bugs, risk, leanness, restructuring
    ├── exec/            build, test, validate
    ├── debug/           root cause before any fix    
    └── {go,py,rs,ts,kotlin,swift}-style/
```

## The assignments

Each project is a two-part pair on its own branch (see the getting-started guide for
the branch layout):

| Assignment | Branch |
|---|---|
| HW1 + Project 1 | `llmPlay` |
| HW2 + Project 2 | `llmContext` |
| HW3 + Project 3 | `llmAction` |

The workflow is the same every time: the homework is the *design document*
(`WORKFLOW.md`'s `Declare → Explore → Artifact → Converge`, converged via
`/grill-me`); the project is the *build* (`Prototype → Converge` on the assignment
branch), resuming from the design document with the teaching staff's feedback and
grading annotations.

## Start here

1. Skills install: on macOS and Linux, just clone the repo per the getting-started
   instructions, there's nothing extra to do: the repo ships `.claude/skills` and
   `.opencode/skills` as symlinks to `.agents/skills/`, which Antigravity, Codex and
   pi discover natively. On Windows, if your cloned repo does not live completely
   inside WSL, the symlinks may become plain text files; in which case you'd need to
   run `cp -R .agents/skills .claude/skills` (and the `.opencode/skills` variant).
2. Read `WORKFLOW.md` — it is the contract your agent follows: it
   explores, builds artifacts, and asks you for decisions you **must** make to
   complete the assignments.
3. Type the commands exactly, lowercase:
   - `/grill-me` — when the design space is explored and you want the
     decisions locked into the design document. (Not before — see the
     trap below.)
   - `/review` — applies to **code**: run it after implementation,
     before build, test, and validation — it returns a findings report
     you adjudicate.
   - `/exec` — grants agent permission to run code: it suspends the
     write-only default and loads `AGENTS-EXEC.md`'s three-gate
     protocol; your harness's own approval prompts may still apply.   
   - `/debug` — applies to **code**, and only when a bug surfaces; the
     agent must find the root cause before fixing anything.

Granting permission to run code is deliberate: by default the agent writes code but
never runs it. When it says it needs to run something to verify, reply with an
explicit yes — or type the exact command `/exec`. The protocol it then follows is 
in `AGENTS-EXEC.md`. You may need to run two instances of your agent, one on your
laptop and another on your backend server. Your laptop may not be set up to build,
validate, test your back-end code (missing HTTPS support and SQLite db, for example)
and vice versa your server may not be set up to build, validate, text your front-end 
code (missing Xcode or Android Studio). Hence the explicit `/exec` command.

## The one trap

Do not start an assignment with `/grill-me`. That command is the *end*
of the design process, not the start: it interviews you to lock in
decisions---there is nothing to lock in until you and your agent have
explored, considered alternatives, and prototyped the
risky parts. `WORKFLOW.md`'s five beats run first: `Declare → Explore →
Artifact → Prototype → Converge`. `/grill-me` is beat five (and the
design document is beats 1, 2, 3 and 5).

## Keeping current with the course

The course staff may update this repo during the semester (skill fixes,
rule updates). Pick them up from `main` and merge them into your
assignment branch:

```bash
$ git checkout main
$ git pull
$ git checkout llmPlay
$ git merge main
```

<hr>

Prepared by Sugih Jamin | Last updated: December 18th, 2026

**Acknowledgments**: *GLM 5.3 Flash helped prepare the template. All structural concepts, technical details, and final editorial decisions remain entirely my responsibility. This work was made possible by the generous kWh support from Neuralwatt. Thank you.*

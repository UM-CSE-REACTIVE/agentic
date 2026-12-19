 Sho# UM EECS 498-008 Agentic AI assignment repo template

This repo is the starting point for UM EECS 498-008's three assignments. You
will clone it (see the getting-started guide), and it becomes the single repo
hosting all your tutorials and projects: the back end in `harnessd/`, the
front ends in `Agent/`, your design documents in `plans/`.

Everything here is plain markdown. No installers, no dependencies, no
accounts. The repo layout is the installation.

## What ships in the template

```
agentic/
├── README.md            ← you are here
├── .gitignore           the course ignore rules (build artifacts, caches)
├── AGENTS.md            the agent's standing rules (your agent reads this)
├── AGENTS-EXEC.md       the permission-to-run-anything protocol
├── HONOR-CODE-PLEDGE.md the Honor Code Pledge — sign once; submit as a wiki page
├── WORKFLOW.md          the design contract (read, not run, by the agent)
├── .claude/skills       → .agents/skills (symlink, for Claude Code)
├── .opencode/skills     → .agents/skills (symlink, for OpenCode)
├── plans/               your design documents, one per homework
├── harnessd/            your back end (Ubuntu server)
├── Agent/               your front ends (iOS SwiftUI, Android Compose)
└── .agents/skills/
    ├── grill-me/        converge a settled design into a plan draft
    ├── review/          review a change: bugs, risk, leanness, restructuring
    ├── comprehension/   naive-reader auditor (a persona, not a command)
    ├── design-critic/   hostile risk auditor for operational plans (persona)
    └── {go,py,rs,ts,kotlin,swift}-style/
```

## The three assignments

Each assignment is a two-part pair on its own branch (see the
getting-started guide for the branch layout):

| Assignment | Branch | Parts |
|---|---|---|
| HW1 + Project 1 | `llmPlay` | design document → implementation |
| HW2 + Project 2 | `llmContext` | design document → implementation |
| HW3 + Project 3 | `llmAction` | design document → implementation |

The workflow is the same every time: the homework is the *design
document* (WORKFLOW.md beats Declare → Explore → Artifact → Converge,
converged via `/grill-me`); the project is the *build* (Prototype →
Converge on the assignment branch), resuming from the staff-annotated
design.

## Start here

1. Skills install — nothing: the repo ships `.claude/skills` and `.opencode/skills`
   as symlinks to `.agents/skills/`, which pi, Codex and Antigravity also discover
   natively. On Windows, checkouts materialize symlinks as plain text files — there,
   run `cp -R .agents/skills .claude/skills` (and the `.opencode/skills` variant).
   The adapters are **unvalidated templates** — verify each step against
   your harness's own documentation.
2. Read `WORKFLOW.md` — it is the contract your agent follows: it
   explores, builds artifacts, and asks you only for decisions that
   are yours.
3. Type the commands exactly, lowercase:
   - `/grill-me` — when the design space is explored and you want the
     decisions locked into the design document. (Not before — see the
     trap below.)
   - `/review` — after work is done, to get a findings report before
     shipping.
   - `/debug` (or just paste an error) — when something breaks; the
     agent must find the root cause before fixing anything.

Granting permission to run code is deliberate: by default the agent
writes code but never runs it. When it says it needs to run something
to verify, reply with an explicit yes (or your adapter's grant
command). The protocol it then follows is in `AGENTS-EXEC.md`.

## The one trap

Do not start an assignment with `/grill-me`. That command is the *end*
of the design process, not the start: it interviews you to lock in
decisions — and there is nothing to lock in until the agent has
explored, built you artifacts to choose between, and prototyped the
risky parts. WORKFLOW.md's five beats run first: Declare → Explore →
Artifact → Prototype → Converge. `/grill-me` is beat five (and the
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

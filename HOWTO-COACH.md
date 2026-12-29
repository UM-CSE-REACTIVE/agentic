# HOWTO-COACH — prepare for the oral exam with `/coach`

During the viva you will be asked to pinpoint where a functionality
lives in your code, explain how it works, justify your design choices,
and say what breaks if a piece is removed. The reliable defense of that
material is explaining it, out loud, before the exam. `/coach` in this
repo is an optional study aid for exactly that practice.

## What the session is

Your agent takes one of three roles, chosen by how you invoke it:

- **`/coach src/harnessd/llmclear.rs`** — a code dissection. The agent
  walks the file with you section by section: what it does, why it was
  built this way instead of the obvious alternative, and where it
  breaks first under real use. It checks your understanding at each
  section.
- **`/coach oauth token refresh`** — a topic lesson. Plain explanation,
  one concrete analogy, a worked example, then an exercise you solve
  and the agent critiques.
- **`/coach`** — quiz mode. The agent reads your recent commit history,
  writes one defensible question per commit, and shows a menu labeled
  by commit message. You choose what to drill on. A question you could
  not answer in an earlier session reappears here until you can.

Each session is short: one question at a time, your answer, the agent's
correction, then the next question. "That's enough" ends it.

## Why the grading feels harsh

The agent helped write your code, and an agent that grades its own work
leans lenient. Left alone, that leniency turns a practice session into
a rubber stamp: every answer sounds fine, and you learn nothing about
the gaps. `/coach` is therefore instructed to grade skeptically. A
vague answer counts as wrong until it is specific, and a wrong verdict
is stated as wrong before the why is explored. The strictness is the
feature; do not take it personally.

## What a session leaves behind

Nothing is submitted and nothing is graded. The one artifact is a
practice log, `plans/.coach-gaps.log`, where the agent records a gap it
saw you demonstrate ("why the clear handler wraps its deletes in one
transaction"). The log is a study bookmark: later sessions re-test
logged gaps until you can explain them. You can read or delete the file
at any time; it has no effect on grading.

## When to use it

After you push significant work, so quiz mode has material. In the week
before each viva, on the files you would least like to be asked about.
Any time you notice you could not explain a piece of your own code to
another person — that noticing is the signal.

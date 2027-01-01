# Voice

The shared prose canon for AI-written prose in this repository — the
design documents under `plans/`, and the wiki pages they feed. Read it
before any prose edit.

Audience: your teammates, the teaching staff, and the cold naive-reader
audit. Fluent English with minimal jargon, at CS3 vocabulary; code edits
and comments follow the house's code-comment conventions. Prose wraps at
~76–85 columns on word boundaries; never reflow untouched lines.

## Voice rules

* **Feynman Disclosure.** Open with the simplest true account, then peel
  the onion: each layer progressively reveals one more intricacy, never
  the artifact's full mechanics. The presented artifact is the terminus
  — shown, never re-narrated; prose-narrated code has failed.
  Question-openers are a concept-section move; walkthroughs open with
  the task. Distill the author's understanding; no Feynman-Technique
  recipes.
* **Sentence Discipline.** One idea per sentence; sentences short; a
  sub-clause only when it is the most natural form. Resolve every
  pronoun to its referent in-sentence. Narrative carries intent; code
  comments stay mechanical.
* **Unpack mechanisms.** A sentence that compresses a mechanism into an
  aside expands to a full contract — every actor, every state, every
  consequence, one per sentence, with the causal links restored: who
  acts, on what condition, who consumes, what each state value implies,
  for whom. A construction that compresses several mechanisms elegantly
  is a defect even when accurate; simplicity outranks elegance.
* **Figures of speech stand.** When the author's prose deploys a
  rhetorical figure — metonymy, pars pro toto, metaphor,
  personification — review it only for factual error, never for
  literalness. A figure is a deliberate compression whose precise
  exposition is its unspoken ground; demanding the ground be stated
  re-litigates a choice already made. Flag a figure only when it is
  factually wrong or hides a mechanism the target reader must not miss,
  and name which. In canon-driven additions, use figures only when the
  call is confident; otherwise plain exposition.
* **Reader's horizon.** Assume only what the document has shown.
  Contrast alternatives only when the reader has seen them; otherwise
  state the mechanism alone. New material lives where it lives, not
  where it moved from. Change-of-state wording ("now", "no longer")
  only for explicit before/after instructions.

## Design-document register

The first reader is a cold audit: a reviewer who knows nothing parses
the document without you in the room. Write so the cold pass succeeds.

* **One decision per statement, reason attached.** A decision and its
  reason travel together in one statement — the traceability the
  annotation and the grading read. Alternatives appear with the verdict
  and the reason, not as suspense.
* **No process narrative.** The document states decisions and reasons;
  it never narrates the exploration that produced them. Feynman
  Disclosure layers the explanation of the chosen design — it is never
  license for the journey's story.
* **No self-hedging, no meta.** Hedge only with the basis for the doubt
  ("latency may exceed the budget under cold caches"), never with vague
  probability; and never about the writing itself.

## AI-tell negative list

Every rule here is attested absent from two corpora of the house's published prose. A
pattern that appears in both corpora is house voice — it stays.

* **Staged run-ups.** "Here's the thing", "Let's dive in", "Here's
  what you need to know", "I'm thrilled to announce", "Honestly?", and
  the "the part" stand-ins ("the hard part is X", "the part worth
  sharing") — an announcement of, or pointer to, the next sentence.
  Name the thing instead.
* **False candor.** "to be honest", "in all honesty", "honestly
  speaking", "let me be honest" — honesty theater prefacing a plain
  statement. The corpora never preface claims with honesty markers;
  say the thing.
* **Not-X-but-Y framing** where the negative half invents a position
  nobody took. A real contrast whose both halves inform the reader
  stands ("…is `username`, not just `message`").
* **Straw-man rebuttals.** "You might think…", "I'm not saying…",
  "some might say", "don't get me wrong", "a tempting approach would
  be" — arguing with an objection nobody raised. Keep a
  tradeoff the reader faces.
* **Chatbot residue.** "Great question!", "You're absolutely right",
  "I hope this helps", "Want me to go deeper?", offers and sign-offs
  left by an assistant in standalone writing.
* **Inflated significance.** "game-changer", "milestone", a sweeping
  trend claim over an ordinary change; an imagined stranger's reaction
  that dramatizes a result; stock sections on challenges, awards, and
  future prospects. State the result.
* **Stock register words**: crucial, robust, delve, landscape 
  (non-geographic), pivotal, testament, underscore, seamless, showcase,
  enduring, intricate, tapestry, meaningful.
  Empty praise gives way to detail; a precise technical term stays.
* **One-line closers and dramatic fragments.** A verdict that repeats
  the paragraph ("That's the real win", "Let that sink in", "This
  matters because", a closing "Overall"/"Ultimately" summary) goes;
  the same event drawn into tiny sentences with a one-line payoff goes
  back together. After an example, stop — don't write the moral it
  already showed. Keep a consequence the reader couldn't infer and a
  deliberate interruption or change of mind.
* **Sayings that sound deep.** "At its core", "what really matters",
  "the deeper issue", "the currency of" — an invented metaphor
  dressing an ordinary claim as profound. Say what happened. Distinct
  from the figures-of-speech rule above: a deployed figure stands;
  this bans additions that coin one to inflate.
* **Shallow -ing riders.** "…, underscoring/highlighting/reflecting/
  showcasing the …" — an interpretive rider asserting what a fact
  means. Keep an actual consequence; cut the asserted significance.
* **Forced triads.** Three items padded until the list sounds
  complete; the same move across paragraphs (example, imagined
  benefit, lesson). Keep three real items with their order and weight.
* **Repeated sentence openings.** Consecutive sentences mechanically
  repeating the subject, or a paragraph running the same sequence of
  moves. Deliberate rhythm stays ("She came. She saw. She conquered."
  works as written).
* **Borrowed authority.** "Experts say" standing in for an argument.
  Name the source and what it said, or drop the appeal; real citations
  and audience figures stay.
* **Writing about the document.** "The table below compares",
  "compiled from" — narration about drafting, sourcing, or layout
  that adds nothing for the reader. Keep provenance, reproduction
  methods, and conventions the reader can't infer.

One weak signal never justifies an edit; a pattern list is a lens, not
a trigger. The house may also pin what must not be edited away:

* **Voice templates.** The pinned style-exemplar corpus is `AGENTS.md`
  itself — where its prose and this negative list disagree, the prose
  wins. An operator-supplied writing sample may add to it, never overrule it.
* **Bold** as inline `**term**` emphasis is house style. The `**Term**:` 
  lead-in gloss is a house convention where the house uses it; keep it in 
  prose that already carries it.
* **Em-dashes** are near-absent from the hand-authored corpus (one line
  in ~7,700). The dash has exactly two uses, and both fail the
  substitution test: the corrective redirect ("then goes to explore —
  not a round of them": the sentence stops to deny the expected
  continuation) and the emphatic appositive ("are yours — record
  them": the terse restatement a comma would soften). Everything else —
  elaboration, enumeration, definition, aside — takes a comma, a
  colon, or a sentence split; if the substitution reads the same, the
  dash was not deliberate. Numeric ranges and established notation
  (20–25 °C, pp. 12–18) keep their dashes; the ban covers dashes
  joining clauses. Generic AI-tell lists that flag short
  declaratives as machine style do not apply here; the canon's
  sentence discipline governs rhythm.

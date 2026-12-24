# AGENTS-EXEC.md — the verified-execution protocol

The grant mechanism for the Static Output Only rule in AGENTS.md. The
operator suspends that rule with the exact command `/exec`; an explicit
confirmation in chat remains the fallback where the skill is
unavailable. Project execution is then permitted
under a three-gate protocol, in order. Doctrine: a clean static gate is
necessary but never sufficient — it establishes type-correctness and
idiom, not correctness of behavior; every gate exists to cover what the
previous one cannot.

1. **Formal gate (mandatory, before any run):** perform thorough
   mathematical, logical, and formal verification of the change within a
   reasonable time budget — target ≤15 minutes of agent effort; if the
   budget is exhausted, report what was proven and what remains rather
   than overrunning. Apply the strongest static methods available in the
   environment: `clippy` for Rust, `staticcheck`/`vet` for Go, `tsc` for
   TypeScript, `ruff check` plus a type checker (`ty`, `basedpyright`, or `pyright`) for Python, `detekt` for
   Kotlin, `swiftc -typecheck` warnings for Swift; the borrow checker and
   type systems carry the memory-safety and null-safety proofs. Reach for
   stronger provers only when a specific property is worth symbolic
   checking, and surface — never install — provers that are not yet
   present. Record what was proven, every assumption the proof rests
   on, and what the checks leave out. A pass is evidence only if the
   check has been seen to fail: for each property the gate's outcome
   rests on beyond the toolchain's built-in guarantees, demonstrate the
   check goes red under a deliberate break — revert the key line of
   the fix in the code or the model, then restore it. A check that
   survives its own break is vacuous; report the property as
   unproven. Symmetrically, a failing check is a defect report under
   the debug protocol — the check, its properties, and its bounds may
   not be weakened, relaxed, or constrained to make it pass; the only
   valid resolutions are fixing the defect or correcting a property
   that was wrongly stated, at the same evidence standard.
2. **Dynamic gate (residue only):** run solely to validate dynamic
   behaviors static analysis cannot capture — concurrency interleavings,
   I/O, timing, external systems, environment interactions, and
   algorithmic behavior over representative inputs. One property is
   pre-named for user-facing features: the first-stranger pass —
   exercise the delivered feature the way a first-time user would,
   unaided, so the new button actually does something. A Speed finding
   carried from a review names its workload, metric, and bound and is
   itself a pre-named property: measured, not re-argued — trial the
   fix in a private copy (worktree), verify output equivalence,
   interleave control runs, take medians; noise keeps the item a
   suggestion. Each run must name the specific unprovable property it
   exercises; no exploratory "let's see what happens" runs.
3. **Final gate:** one concluding empirical run confirming the real
   environment does not contradict the formal gate's assumptions
   (toolchain versions, config, data shape). A contradiction voids the
   proof; return to gate 1. The run is a separate rig: it exercises
   the real binary, config, and data shape — never a simulator, mock,
   or test double standing in for them. The run must actually reach
   and exercise the properties the formal gate rests on — a run that
   ends before reaching them (provisioning gap, early crash, wrong
   path) is inconclusive and is reported as such, never recorded as a
   pass. Record the run's exact command so the verdict can be re-run
   and re-checked verbatim. Mobile targets (Android, iOS): check for
   an attached physical device first and prefer it whenever present
   (`adb devices` / `xcrun devicectl`).

**Gate-failure debugging is mandatory, not opt-in.** When any gate
surfaces a defect or unexpected behavior, the debug protocol applies
automatically — the `debug` skill is procedure under exec, not a request
— and its Phase 1 causal chain is presented before any fix lands. The
chain may be a single arrow for a compiler-named defect, but it must
exist and be recorded; a fix no arrow predicts is a symptom patch.
Reproduction runs are pre-granted under exec and name root-cause
isolation as their property. Provisioning gaps (blocked on a missing
runtime or tool) are not defects — they are reported, not root-caused.

**Verification after edits that a tool claims to have made:** a command
chain that fails partway may have committed nothing — verify end state
by reading it back (git log, file contents), never by a command's exit
output alone.

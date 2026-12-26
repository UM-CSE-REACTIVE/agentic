---
name: swift-style
description: Swift style directives (Google Swift guide, filtered). Load before writing or reviewing Swift code.
---

# Swift Style

Provenance: Google Swift Style Guide, filtered. Excluded entirely: Google's
throws-doctrine — own APIs return `Result<T, E>` (see Errors);
opinionated formatting/lint enforcement (swift-format et al.). Sections
marked `(house)` are fork-owned; preserve them across upstream re-syncs.

## Errors (project directive + mechanism-agnostic residue)
- Own APIs return `Result<T, E>`; Google's throws-preference is excluded.
- Third-party throws-native APIs are unavoidable — map into `Result` at the
  boundary; never let force-try or unhandled throws escape.
- Error modeling: enum Error nested in the owning type (`Parser.Error`);
  multiple states as cases.
- `try!` banned (fatalError without message); `try?` only when the failure
  reason is unimportant.
- Force unwrapping and force casts banned (comment-justified test
  exceptions); IUOs banned except IB outlets and deliberate init-phase
  patterns.

## Optionals
- Sentinel values banned (-1 index, magic absence). Optional for non-error
  absence; also for single-obvious-failure errors.
- `if value != nil` over `if let _ = value` when not unwrapping.

## Control flow
- `guard` for early exits (anti-pyramid); `guard-continue` in loops.
- `for-where` instead of nested if; `fallthrough` banned except shared
  cases; pattern matching encouraged.

## Structure
- Nested types for scoping (error/flag enums inside owning type); caseless
  enum as namespace.
- Access: omit default `internal`; per-member access on extensions (no
  `public extension`); naming is not access control (no underscore prefixes).
- Shorthand types always: `[Element]`, `[Key: Value]`, `Wrapped?`; Void
  rules (omit in func decls, `() -> Void` in closures); `()` for empty args.
- Explainable member grouping; no file comments for single-abstraction
  files.
- Overloads adjacent.

## Values & operators
- Prefer value semantics (struct/enum) unless reference semantics required.
- `&+` overflow family only when wraparound intended; new/existing operator
  definitions discouraged.

## Hygiene
- Zero compiler warnings.
- Doc comments: single-sentence 3rd-person summary; parameter labels make
  separate param docs redundant.
- Identifiers camelCase; acronyms as-is (URL, ID); no underscore prefixes.

## SPM concurrency defaults (house — preserve across upstream re-syncs)

- Executable targets set MainActor-default isolation and Approachable
  Concurrency in `Package.swift` — SPM never inherits Xcode's project
  defaults, so the settings live only where written (tools-version
  6.2+): `swiftSettings: [.defaultIsolation(MainActor.self),
  .enableUpcomingFeature("ApproachableConcurrency")]`.
- Library targets omit `.defaultIsolation`: callers' isolation is
  unknown, and safety comes from Sendable design, not a MainActor
  assumption.

## Concurrency protection is purchased by escape hatches (house)

Under MainActor-default isolation the program is single-threaded unless
an escape hatch exists: `Task.detached`, `@concurrent`, `nonisolated`, or
an external entry point (a system callback arriving on a background
queue). `Task {}` is not a hatch — it inherits the enclosing isolation.
- `actor`, `Mutex`, locks, `@unchecked Sendable`, and
  `nonisolated(unsafe)` require a named concurrent domain: one sentence
  per protection naming the two contexts that touch the state and the
  hatch connecting them. No sentence, no protection.
- Deletion test: removing the protection must produce a diagnostic; if
  the build stays clean, the protection was speculative — delete it.
- Known limitation: external concurrency the compiler cannot see; there
  the justification names the external source instead of a hatch.
- Both directions bind: a hatch lands only with the protection its
  shared state requires; protection lands only where a hatch exists.

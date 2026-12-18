---
name: go-style
description: Go style directives (Google Go guide, filtered). Load before writing or reviewing Go code.
---

# Go Style

Provenance: Google Go Style Guide (decisions + best practices), filtered.
Superseded: mandatory doc-comments on all exported symbols (why-comments
only); Google-internal tooling (abseil flags, glog, protobuf); test-doctrine
block; opinionated formatting/lint enforcement (gofmt et al.).

## Errors
- Handle errors deliberately: fix, return, or (exceptionally)
  log.Fatal/panic. Never discard with `_` without a why-comment explaining
  safety.
- `error` is the last result; exported functions return `error`, never
  concrete error types (typed-nil interface trap).
- No in-band sentinels (-1, "", false-only) — return `(value, ok)` or
  `(value, error)`.

## Concurrency
- Never start a goroutine without knowing how it stops.
- Prefer synchronous functions; the caller adds concurrency when needed
  (removing concurrency later is far harder).
- Context from caller; `context.Background()` only in main/init/tests;
  functions taking context return error (cancellation visibility).
- Channels: sender closes; single-owner writes; range over channels;
  buffered only with justified capacity.

## Types & APIs
- Generics only where requirements demand — least mechanism; conventional
  slices/maps/interfaces often suffice.
- Interfaces small, defined at the consumer; accept interfaces, return
  structs.
- Composite literals with field names where ambiguity is possible.
- Config via explicit parameters/structs, never package-level flags or
  globals.

## Naming
- MixedCaps everywhere; constants named by role, not value; no UPPER_SNAKE,
  no k-prefix.
- Packages lowercase, concatenated; initialisms keep case (URL, ID).
- No Get-prefix getters.

## Maps & iteration
- Sort keys when iteration order matters; never modify a map during range.
- Zero-value usable types preferred.

## Hygiene
- Shadowing avoidance; `:=` scope discipline (move declarations out for
  long uses).
- Doc comments only when they add information beyond the name (why-comments).

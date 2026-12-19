---
name: ts-style
description: TypeScript style directives (Google TS guide, filtered). Load before writing or reviewing TypeScript code.
---

# TypeScript Style

Provenance: Google TypeScript Style Guide, filtered. Superseded: JSDoc
mandates and module-constant casing (follow the file's existing conventions);
opinionated formatting/lint enforcement (prettier et al.).

## Types
- `unknown` over `any`; narrow unknown via type guards.
- Type assertions only to more/less specific versions; justify unsafe ones
  with a why-comment; double assertions route through `unknown`.
- Nullable type aliases must not bake `|null|undefined` in — add at
  use-site; handle null close to where it arises.
- Inference for locals; explicit annotations for exports
  (isolatedDeclarations) and for hard-to-read complex expressions; no
  redundant generic params.

## Null & equality
- `===`/`!==` always; exception: `== null` covers null + undefined.
- No `!!foo` coercion in conditions — `if (foo)`; enum values compared
  explicitly, never coerced.

## Errors
- All thrown errors are Error subtypes; catch handlers assert `e is Error`.
- Chain with `new Error(msg, {cause: e})`.
- Empty catch requires a justification comment.
- No overly defensive programming — defending against impossible states is
  boilerplate.

## Structure
- `const`/`let` only; `readonly` on never-reassigned members; no `#private`
  fields; no member vars only used in constructor.
- Destructuring encouraged; spread for copies; Map/Set over object-as-map;
  for-of / for-await-of; don't mutate during iteration.
- Arrow functions for lexical `this`; method shorthand; default params over
  `|undefined` unions; overloads adjacent.
- Named imports for common symbols; namespace imports for big APIs.
- Template literals over concatenation.
- Braces required for multi-line bodies; switch exhaustive with default.

## Hygiene
- Compiler warnings are errors; `@ts-ignore` requires a why-comment.
- No commented-out code.
- Naming per the file's existing taxonomy; `_`-prefix = intentionally
  unused; no `_` suffixes.

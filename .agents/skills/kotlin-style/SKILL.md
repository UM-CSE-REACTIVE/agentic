---
name: kotlin-style
description: Kotlin style directives (Google/Android Kotlin guide, filtered, plus standing Kotlin idioms). Load before writing or reviewing Kotlin code.
---

# Kotlin Style

Provenance: Google/Android Kotlin Style Guide, filtered; gaps filled with
standing project directives. Excluded: opinionated formatting/lint
enforcement (ktlint et al.).

## Idioms (project directives)
- Prefer `Result<T, E>` over try/do-catch for own APIs; catch at boundaries
  and map into Result.
- Scope functions (`let`/`run`/`apply`/`also`) where they read as
  expressions — `let` for null-transforms, `apply` for construction, `also`
  for side effects; never nest them.
- Expressions: `when` over chained if-else; if/when as expressions;
  expression functions `fun x() = expr`; implicit return types when
  inferable (explicit for public API).

## Nullability
- No platform-type leakage; explicit nullable types at boundaries; `?.` and
  `?:` over manual null checks where they read as expressions.

## Naming
- No `name_`/`mName`/`s_name`/`kName` prefixes (backing properties
  excepted).
- Packages lowercase concatenated; PascalCase types; camelCase
  functions/properties.
- Constants: UPPER_SNAKE_CASE only for val with no custom get and deeply
  immutable contents ("merely intending to never mutate is not enough");
  scalars use `const`; constants only at top-level or in objects.

## Structure
- Single-class file naming; plural descriptive names for multi-declaration
  files; extension files named by receiver or domain.
- KDoc only when it adds information beyond the name; never omit when a
  reader may not know a term.

## Types
- Type variables: single capital (E, T) or NameT form.
- Sealed hierarchies for closed sets; data classes for carriers; val over
  var by default.

---
name: py-style
description: Python style directives (Google pyguide, filtered for this codebase). Load before writing or reviewing Python code.
---

# Python Style

Provenance: Google Python Style Guide, filtered. Superseded: snake_case
naming (this codebase uses its own camelCase taxonomy — follow the file's
existing casing); mandatory docstrings (why-comments only); 80-column limit;
strict import ordering; TODO format; opinionated formatting/lint
enforcement (black et al.).

## Errors
- Exceptions allowed, used carefully: no catch-all `except:`; never catch
  bare `Exception` unless re-raising or creating an isolation point.
- Minimize the `try`/`except` body — a large body hides real errors.
- `finally` for cleanup.
- Exception classes inherit existing ones; names end in `Error`; no
  repetition (`foo.FooError`).
- Error messages: match the condition precisely; interpolated values clearly
  identifiable (`f'Not a probability: {p=}'`); greppable.

## Expressions & constructs
- Comprehensions for simple cases; each clause fits on one line; multiple
  for-clauses/filters → regular loop.
- Generator expressions over `map()`/`filter()` + `lambda`.
- Lambda: one-liners only.
- Conditional expressions: one-liners only, else full if/else.
- Implicit boolean evaluation (`if foo:`) for sequences/emptiness; never
  `== True/False`; never `if foo == []` — use `if not foo`.
- Prefer iterators over `range(len(...))` indexing.
- Generators instead of materialized lists where streaming fits (return
  type `Iterator[...]`).

## Defaults & state
- Never mutable objects as default values (`b=[]` banned; `b=None` + rebind;
  empty tuple fine).
- Avoid mutable global state; module-level constants are the exception.
- Avoid gratuitous metaprogramming (`__getattr__` tricks, `__import__`
  misuse); stdlib internals using them are fine to consume.

## Types
- Annotate what inference cannot carry (annotated assignment `a: Foo = f()`).
- No `# type:` comments.
- `Optional[X]` / `X | None` for NoneType; tuples vs lists by mutability;
  type aliases for domain semantics.

## Hygiene
- `is None` / `is not None`, never `== None`.
- No wildcard imports; no cyclic imports (typing guards if unavoidable).
- `if __name__ == "__main__":` for executable modules.
- Avoid nested-function variable shadowing; `del` unused assignments.
- Comments follow the why-not-what bar; a docstring only when it adds
  information beyond the name.

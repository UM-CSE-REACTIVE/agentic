---
name: rs-style
description: Rust style directives (Google Rust guide, filtered). Load before writing or reviewing Rust code.
---

# Rust Style

Provenance: Google Rust Style Guide, filtered. Superseded: std snake_case
naming (this codebase uses its own camelCase taxonomy — follow the file's
existing casing); Chromium-only bans (async/.await, std threads); opinionated
formatting/lint enforcement (rustfmt et al.). The standing Rust Rule is
systematized below.

## Ownership & borrowing
- Prefer unique ownership and borrowing over Rc/Arc. Exception: when the
  borrow structure would be unreasonably complex — judgment call, note it.
- Avoid `.clone()` as a borrow-substitute; clone is pragmatic when borrow
  graphs get excessively complex (justify with a comment).
- Rc/Arc clone is cheap and expected — not a deep copy.
- Flexible references: `&T` over `&Box<T>`, `&[T]` over `&Vec<T>`, `&str`
  over `&String`, `Option<&T>` over `&Option<T>`.
- Consume collections directly when not used later in scope; prefer stack
  allocation with lifetime `'a` over `Arc<Mutex<>>` with `'static`.

## Function design
- Stream with `impl Iterator` in returns where it fits, over owned
  collections.
- Accept `Into<T>` for conversion ergonomics.
- Prefer enums over bools in APIs.
- Interior mutability (`Mutex`/`RefCell`) needs scoped access — prefer
  `with_foo(closure)` patterns over leaking RAII guards.

## Errors
- `Option` = obvious/anticipated absence; `Result` = recoverable failure
  needing context; `panic!` = bugs and violated invariants only.
- No `catch_unwind` in first-party code (defense-in-depth at entry points
  only, never relied upon).
- Never reach inside a poisoned mutex.
- `#[must_use]` on error-like and lazy-computation types.

## Types & traits
- Newtypes over type aliases for domain semantics; named fields over tuples.
- Derive: `Copy` when future-stable, `Clone` for most, `Default` when
  `new()` exists, `PartialEq`/`Eq` per reflexivity.
- Implement std traits instead of custom methods; add trait impls only when
  necessary.
- Extension traits: name `XxxExt`; not for generics/dyn.
- Locally-scoped trait imports unless used file-wide.

## Unsafe
- No unsafe unless no safe path exists; document invariants; wrap in a safe
  abstraction.

## Hygiene
- Doc comments (`///` item, `//!` module) only when they add information
  beyond the name; mixing doc + implementation comments on one item is fine.

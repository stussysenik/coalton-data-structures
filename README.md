# coalton-data-structures

A twin-track **mastery curriculum** for staff-level DS&A + DP interview
readiness. Not a library, not a solutions dump. See
[`openspec/project.md`](openspec/project.md) for the charter and
[`openspec/AGENTS.md`](openspec/AGENTS.md) for the tutoring protocol
(load-bearing rule: **the learner types every line of implementation code**).

**Start here:** [`docs/principles/`](docs/principles/) — the four guiding
principles behind the method. Agents working in this repo: read
[`CLAUDE.md`](CLAUDE.md) first.

- **Python** teaches the machine — mutable, index-based, hand-written dunders,
  CPython internals. This is the interview language.
- **Coalton** teaches the algebra — immutable, persistent, invariants in the
  type. Its job is anti-autopilot: a second, harder re-derivation.

## Verified toolchain (2026-07-09)

| Tool | Version | Role |
|---|---|---|
| uv | 0.11.7 | Python env + dev tooling |
| Python | 3.12.3 | Python track |
| pytest / hypothesis | 9.x / 6.x | tests + property tests |
| ruff / pyright | 0.15 / 1.1 (strict) | lint + types |
| SBCL | 2.2.9 | Common Lisp host |
| Quicklisp | dist 2026-01-01 | provides Coalton + fiasco |
| Coalton / fiasco | dist | Coalton track + its tests |

## Running tests

Both tracks are wired to a green placeholder smoke test (Phase 0).

```sh
# Python track
uv run pytest              # tests
uv run ruff check          # lint
uv run pyright             # strict types

# Coalton track (exits non-zero on any failure)
./scripts/coalton-test.sh
```

## The Coalton REPL loop (task 0.3)

Headless (no editor) — this is what `coalton-test.sh` runs under the hood:

```sh
sbcl --eval '(load #p"~/quicklisp/setup.lisp")' \
     --eval '(ql:quickload :coalton)'
```

Then at the REPL you can eval a Coalton form:

```lisp
(in-package :coalton-user)
(coalton (+ 1 2))          ; => 3
```

For the interactive edit-eval loop, pick one editor integration and wire it up
until you can evaluate a form and see the result inline:

- **Emacs → Sly** (`M-x package-install RET sly`) — the most complete CL IDE.
- **VS Code → Alive** extension.
- **Neovim → vlime** or **cmp-conjure**.

`coalton-test.sh` and `uv run pytest` are the ground truth for gates; the editor
REPL is for exploration. Mark task 0.3 done in `progress.yaml` once you have
evaluated a form in your chosen editor and seen the result.

## Layout

```
curriculum/units/U01…U14/   # canon: README, dossier, python/, coalton/, problems/
curriculum/dp/D1…D6/        # DP catalog, same anatomy
progress.yaml               # the mastery ledger — read first each session
docs/principles/            # the four guiding principles (the "why")
openspec/                   # charter, tutor protocol, the init change
CLAUDE.md                   # operating manual for agents in this repo
coalton-ds.asd              # ASDF system for the Coalton track
```

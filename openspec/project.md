# Project: coalton-data-structures

A **mastery curriculum** — not a library, not a solutions database — for staff-level
DS&A and dynamic-programming interview readiness, built as twin tracks:

- **Python** teaches the machine: mutable, index-based, full dunder protocol,
  CPython internals exposed. This is the language typed in the interview.
- **Coalton** (statically-typed Lisp on Common Lisp) teaches the algebra:
  immutable, persistent, invariants carried in the type. Its role is *mastery
  instrumentation* — desirable difficulty that prevents autopilot — never a
  forced port.

Success metric: the learner can re-derive every canon structure from an empty
buffer, timed, weeks after last touching it, and explain the invariants back.

## Learner profile (as of 2026-07-09)

- Staff-level frontend/UI engineer; TypeScript daily.
- Python: rusty. DS&A: rusty. Common Lisp / Coalton: never touched.
- Budget: 3–6 months at ~10h/week ≈ 150h total.

## Primary goals (acceptance criteria live here)

1. Pass staff-level DS&A + DP interview sections (Python at whiteboard speed).
2. Mastery: by-heart re-derivability of the canon, deep-internals knowledge
   (CPython data model + persistent/functional counterparts).

## Transfer value (explicitly NOT v1 acceptance criteria)

Web/backend/API work, distributed systems, ML/AI agents, PyTorch/RL, novel
algorithm design. These are downstream beneficiaries of mastery, tracked as
named future specs in the debt ledger (`changes/init-mastery-curriculum/design.md`),
each with an hour estimate. They must not leak into v1 scope.

## Tech stack

- Python 3.12+, managed with `uv`. Tests: `pytest` + `hypothesis` (property
  tests). Lint/type: `ruff`, `pyright` strict. No untyped code.
- SBCL + ocicl (Quicklisp fallback) + Coalton. Tests: `fiasco`.
  One ASDF system: `coalton-ds`.
- Progress state: `progress.yaml` at repo root (schema in design.md).
  No scheduler tooling, no dashboards — the tutoring session is the scheduler.

## Repo layout

```
curriculum/
  problems/neetcode-150-map.md   # coverage contract: all 150 → one home unit
  units/U01-dynamic-array/ … U16-bit-math/   # canon = U01–U16
    README.md      # theory notes (written during the unit, by the learner)
    dossier.md     # CPython internals dossier
    python/        # implementation + tests
    coalton/       # twin implementation + proof.md (invariant argument)
    problems/      # problem set, attempts log, re-solve schedule
  dp/D1-1d/ … D6-state-machine/   # same anatomy, DP catalog
progress.yaml
openspec/
```

## Conventions

- Code is judged by **re-derivability**, not polish. Verbose and explicit wins:
  every Python structure implements its dunders by hand (`__getitem__`,
  `__iter__`, `__len__`, `__contains__`, `__eq__`, `__hash__`, `__repr__`, …);
  no inheriting from built-ins, no dataclass magic where a dunder teaches more.
- Binary truth: a unit level-up requires green `pytest` + `fiasco` runs,
  terminal-verified. No self-reported mastery.
- The learner writes all implementation code. Agents write tests, skeletons,
  dossiers, and reviews. See `openspec/AGENTS.md` — this rule is load-bearing.

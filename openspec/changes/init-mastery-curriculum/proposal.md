# Proposal: init-mastery-curriculum

## Why

The learner (staff frontend engineer; rusty Python, rusty DS&A, zero Lisp)
needs staff-level DS&A + DP interview readiness within 3–6 months at ~10h/week,
and wants durable by-heart mastery rather than a pass-once cram. Solutions
databases decay (recognition ≠ recall); library polish competes with reps.
A mastery-gated, spaced-review curriculum is the only artifact whose success
metric equals the actual goal: re-derivation from an empty buffer, under time,
weeks later.

Coalton's role, stated precisely: it removes autopilot. Pattern-pasting is
impossible in a language the learner has never seen, with a type system that
rejects hand-waving — so the second derivation of each structure becomes
encoding-into-memory rather than transcription. Python teaches how the machine
does it; Coalton teaches why it is correct.

## What changes

Greenfield. This change creates:

1. **Phase 0 scaffold** (~20h): working SBCL + ocicl + Coalton toolchain and
   uv/pytest/hypothesis/ruff/pyright-strict Python workspace; Coalton tutorial
   pass; Python idiom bootcamp (collections.deque, heapq, defaultdict/Counter,
   slicing, generators, dunder protocol); one throwaway warm-up structure
   (Stack) in both languages to shake out the loop.
2. **16 canon units** (U01–U16; U15/U16 added by neetcode-150-coverage) +
   **6 DP modules** (D1–D6), each with the
   anatomy: theory notes → Python from-scratch build (full dunder protocol,
   nothing hidden) → CPython internals dossier → Coalton twin (persistent
   counterpart + written invariant proof where mutation doesn't map) →
   5–10 NeetCode-tier problems → mastery gate. Full list in `tasks.md`.
3. **Mastery loop**: `progress.yaml` ledger + tutor session protocol
   (`openspec/AGENTS.md`). No scheduler tooling. Reviews always precede new
   material.
4. **Quantified debt ledger** (`design.md`): everything deliberately excluded,
   as named future specs with hour estimates.

## Non-goals (v1)

- A publishable/polished library in either language.
- Segment trees, Fenwick, AVL/RB rebalancing internals, skip lists, B-trees,
  suffix structures, flow — sub-1% interview yield; debt ledger.
- Any progress dashboard or scheduler app (named procrastination trap).
- Distributed-systems / ML / RL / PyTorch bridges — future specs only.

## Success criteria (binary)

- Every unit U01–U16 and module D1–D6 at mastery level ≥ 3 (timed re-derivation
  + problem quota, terminal-verified green tests).
- All 150 problems in `curriculum/problems/neetcode-150-map.md` solved, each
  re-solved cold ≥ 1 time.
- Two mock interviews (4 problems / 35 min each, Python, no hints) with
  ≥ 3/4 working solutions.

## Budget (~164h against the 3–6 month window)

| Block | Hours |
|---|---|
| Phase 0 (toolchain + bootcamps + warm-up) | 20 |
| U01–U14 twin-track (~6h avg/unit) | 84 |
| U15/U16 + U12 extension + 150-vs-120 quota (neetcode-150-coverage) | 14 |
| D1–D6 DP catalog (~5h avg/module) | 30 |
| Spaced reviews + 2 mocks (amortized) | 16 |
| **Total** | **164** |

Still inside the charted 3–6 months × 10h/week (130–260h) window.
If the budget slips: cut Coalton twins from later units first (U12–U16; U15's
twin is already light and U16 has none), never
cut reviews or problem reps. Python track and the mastery loop are inviolable.

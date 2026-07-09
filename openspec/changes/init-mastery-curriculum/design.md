# Design: init-mastery-curriculum

## Unit anatomy (identical for U-units and D-modules)

```
curriculum/units/U05-binary-heap/
  README.md      # theory notes — learner-written during the unit, agent-reviewed
  dossier.md     # internals dossier — agent-written, learner-quizzed on it
  python/
    heap.py            # learner-written, full dunder protocol, pyright strict
    test_heap.py       # agent-written FIRST (failing), incl. hypothesis properties
  coalton/
    heap.lisp          # learner-written twin (persistent counterpart)
    proof.md           # learner-written invariant argument, agent-challenged
  problems/
    set.md             # 5–10 problems w/ source links, difficulty, pattern tags
    log.md             # attempt log: date, cold/warm, time, outcome
```

## The "nothing hidden" requirement, made testable

- Python structures implement their own dunders; `test_*.py` asserts protocol
  completeness (e.g. `iter()`, `len()`, `in`, equality, `repr` round-trip).
  Inheriting behavior from `list`/`dict`/`collections.abc` default method
  bodies is out; implementing the ABC interface by hand is the point.
- Each `dossier.md` answers, minimum: memory layout, growth/rehash policy and
  amortization argument, actual CPython implementation notes (e.g. dict open
  addressing + perturbation, list over-allocation sequence, deque's 64-slot
  block ring, `__hash__`/`__eq__` contract, hash randomization), and one
  "tiny difference that matters" (e.g. `heapq` is a min-heap only; `dict`
  preserves insertion order since 3.7 — by spec, not accident).

## Coalton twin policy (decided: persistent counterpart + proof)

Where Python mutation doesn't map, the Coalton twin is the honest functional
counterpart, never an emulated port:

| Python unit | Coalton twin |
|---|---|
| Dynamic array | Cons list + structural-sharing ops; amortization essay instead of realloc |
| Hashmap (open addressing) | Balanced-ish association tree (simple persistent map); HAMT deferred to debt |
| Binary heap (array-backed) | Leftist or pairing heap (persistent, tree-shaped) |
| In-place DP tables | Recurrence as pure function + memo via persistent map; then bottom-up as fold |
| Two-pointer index tricks | Recursion over structure; proof.md notes why indices don't exist here |

`proof.md` per unit: state the invariant, argue each operation preserves it,
state what the type system enforces vs. what remains a human obligation.

## progress.yaml schema

```yaml
# All dates absolute YYYY-MM-DD. One entry per unit per track.
units:
  U05:
    python:  {level: 2, last_reviewed: 2026-08-01, next_due: 2026-08-08}
    coalton: {level: 1, last_reviewed: 2026-07-30, next_due: 2026-08-02}
    problems_solved: 6      # distinct
    problems_resolved: 3    # cold re-solves
mocks:
  - {date: 2026-10-15, solved: 3, of: 4, notes: "froze on DP state definition"}
```

Levels, gates, intervals, and demotion rules are defined once, in
`openspec/AGENTS.md` — this file does not duplicate them.

## Ordering & prerequisites

Linear order U01→U14 with these hard prerequisites: U06 (tree traversals)
requires U03 ≥ 2 (stack/queue for iterative traversal); U10/U12 require
U09 ≥ 2; D1 requires U14 ≥ 2 (backtracking → memoization is the DP on-ramp);
D3–D6 require D1–D2 ≥ 2. DP runs after U14, per the decided easy→hard order —
recursion fluency is built before recurrences.

## Debt ledger (quantified; each item = a named future openspec change)

| Future change | Contents | Est. hours | Trigger to promote |
|---|---|---|---|
| `range-query-structures` | Segment tree, Fenwick/BIT, sparse table | 12 | Targeting HFT/competitive-heavy interviews |
| `balanced-tree-internals` | AVL & red-black rotations from scratch | 15 | Curiosity after U07 ≥ 4; near-zero interview yield |
| `disk-and-probabilistic` | B-tree, skip list, bloom filter | 10 | DB-internals interest (backend transfer value) |
| `string-structures` | Suffix array/automaton, KMP/Z deep dive | 15 | Only KMP has interview presence; rest is craft |
| `flow-and-matching` | Max-flow, bipartite matching | 12 | Effectively never in interviews |
| `concurrent-structures` | Locks, lock-free queues; distributed-systems bridge | 20 | Post-v1; feeds the distributed-systems transfer goal |
| `dp-to-rl-bridge` | Value/policy iteration as DP; PyTorch port of D-modules | 15 | Post-v1; feeds the ML/RL transfer goal |
| `coalton-library-polish` | Extract twins into a publishable Coalton library | 10 | Only if twins survive to level 4 |
| `progress-dashboard` | Nuxt app over progress.yaml | 10 | Rejected for v1 by decision; revisit never, probably |

Ledger total: ~109h of consciously deferred work. Promoting any item requires
its own proposal; none may piggyback on v1 tasks.

## Decisions log (from the 2026-07-09 grilling)

1. Twin tracks, Python + Coalton equal — accepted with the honest 2× cost.
2. 3–6 months, ~10h/week (~150h).
3. Zero Lisp/Coalton baseline → explicit Phase 0, 15–20h.
4. Rusty Python + rusty DS&A → idiom bootcamp in Phase 0, easy→hard canon.
5. Canon: 14 units + 6 DP modules; advanced structures to debt ledger.
6. Artifact = mastery curriculum (beats solutions DB and polished library for
   the stated goal of by-heart durable knowledge).
7. Coalton twin = persistent counterpart + proof on non-mapping units.
8. Mastery loop = plain files + session protocol; the tutor is the scheduler.
9. Nothing hidden: hand-written dunders + CPython internals dossiers.
10. Learner writes all implementation code; agents write tests/skeletons/
    dossiers/reviews only.

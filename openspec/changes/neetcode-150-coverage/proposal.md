# Proposal: neetcode-150-coverage

## Why

`init-mastery-curriculum` promises "5–10 NeetCode-tier problems" per unit and a
closeout audit of "≥ 120 distinct problems" — but no problem is enumerated
anywhere in the repo. Coverage is therefore unauditable, and a gap analysis
against the actual NeetCode 150 (verified 2026-07-09 against the published
list) shows three whole categories with **no home unit at all**:

| NeetCode category | Problems | Current home |
|---|---|---|
| Greedy | 8 | none |
| Math & Geometry | 8 | none |
| Bit Manipulation | 7 | none |

Additionally, 4 of the 6 "Advanced Graphs" problems require algorithms the
current U12 treats as dossier footnotes or not at all: Bellman-Ford
(Cheapest Flights Within K Stops), Prim/Kruskal MST (Min Cost to Connect All
Points), Eulerian path / Hierholzer (Reconstruct Itinerary), and a Dijkstra
variant on grids (Swim in Rising Water).

The remaining 123 problems map cleanly onto existing units — the breadth was
always intended, but never made visible or binding. This change makes the
NeetCode 150 an explicit, auditable coverage contract.

## What changes

1. **Canonical problem map.** Every one of the 150 problems is assigned to
   exactly one home unit (full table in `design.md`), materialized as
   `curriculum/problems/neetcode-150-map.md`. Per-unit `problems/set.md` files
   are seeded from this map when a unit opens.
2. **Two new canon units** (Python-first pattern units — see twin policy in
   `design.md`):
   - **U15 Greedy** — Kadane, jump games, exchange-argument proofs (8 problems).
   - **U16 Bit manipulation & math patterns** — bit tricks + matrix/number
     manipulation; dossier on CPython arbitrary-precision ints (15 problems).
3. **U12 scope extension** — Bellman-Ford promoted from dossier note to
   learner-implemented; Prim's MST added (Kruskal as a U11 re-use rep);
   Eulerian path taught at problem level.
4. **Closeout criteria amended** in `init-mastery-curriculum/tasks.md`:
   C.2 becomes "all 150 mapped problems solved, each cold-re-solved ≥ 1×"
   (was "≥ 120 distinct"). Units whose mapped share is < 5 problems keep
   supplemental problems to reach the existing 5–10 rep quota.
5. **Ledger schema** — `progress.yaml` gains U15/U16 rows.

## Non-goals

- No new data structures beyond the canon (segment trees etc. stay in debt).
- No change to the mastery loop, levels, intervals, or the learner-types-
  every-line rule.
- No scheduling app, no problem-tracker tooling — `problems/log.md` per unit
  remains the log of record.

## Budget impact

| Delta | Hours |
|---|---|
| U15 (Python build of patterns + 8 problems, light twin) | +6 |
| U16 (Python only + 15 mostly-easy problems, no twin) | +6 |
| U12 extension (Bellman-Ford, Prim, Eulerian) | +2 |
| 150 vs 120 problem quota (+30 solves + re-solves, amortized) | +~2 in-unit |
| **Total** | **~150 → ~164h** |

Still inside the charted 3–6 months × 10h/week (130–260h) window. If budget
slips, the existing rule holds: cut Coalton twins from later units first —
U15's light twin and U16's no-twin status already price this in. Reviews and
problem reps are never cut.

## Success criteria (binary)

- `curriculum/problems/neetcode-150-map.md` exists; every one of the 150 has
  exactly one home unit; totals per unit sum to 150.
- U15/U16 exist in `progress.yaml` and `tasks.md` with prereqs.
- Closeout C.2 in the init change references the map, not a bare count.

# Tasks: neetcode-150-coverage

Applies on approval. Agent-writable throughout (curriculum planning, not
implementation code).

## 1. Materialize the coverage contract

- [x] 1.1 Write `curriculum/problems/neetcode-150-map.md` from the table in
      `design.md`: one row per problem — home unit, NeetCode category,
      difficulty, solved/re-solved checkboxes. Totals row must sum to 150.
- [x] 1.2 Cross-check the map against the published NeetCode 150 list once
      more at apply time; fix any title drift.

## 2. Amend init-mastery-curriculum

- [x] 2.1 `tasks.md`: add U15/U16 to the canon list —
      - U15 Greedy — Kadane, jump games, exchange arguments; light Coalton
        twin (folds + proof.md). Prereq: U01 ≥ 2; slot after U13.
      - U16 Bit manipulation & math patterns — Python-only; CPython int
        internals dossier. Prereq: U01 ≥ 2.
- [x] 2.2 `tasks.md`: extend U12 line — Bellman-Ford and Prim learner-built;
      Kruskal as U11 re-use problem; Eulerian path at problem level.
- [x] 2.3 `tasks.md`: amend closeout C.2 — "all 150 problems in
      `neetcode-150-map.md` solved, each cold-re-solved ≥ 1×" (was ≥ 120).
- [x] 2.4 `proposal.md` (init): update budget table 150h → ~164h with a
      pointer to this change.

## 3. Ledger

- [x] 3.1 `progress.yaml`: add U15, U16 rows (null levels, same shape).

## 4. Per-unit problem sets (rolling, not up-front)

- [ ] 4.1 When each unit opens (first session at level 0), seed its
      `problems/set.md` from the map: statement links, difficulty, pattern
      tags, plus supplemental problems where the mapped share < 5
      (U07, U08, U10, U11, D2, D3, D5, D6).
- [ ] 4.2 Do NOT pre-generate all 22 set.md files now — sets are written
      against the learner's actual weak spots at unit-open time; the map
      already guarantees coverage.

## 5. Docs

- [x] 5.1 `openspec/project.md` + `CLAUDE.md`: one-line note that problem
      coverage = NeetCode 150 via the map; canon is U01–U16.

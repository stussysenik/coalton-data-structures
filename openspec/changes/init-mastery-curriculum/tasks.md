# Tasks: init-mastery-curriculum

Execution order is top-to-bottom unless a prerequisite says otherwise.
Every task marked [gate] requires terminal-verified green tests before checking.

## Phase 0 — toolchain + bootcamps (~20h)

- [ ] 0.1 Python workspace: `uv init`, pyproject with pytest, hypothesis,
      ruff, pyright (strict); `uv run pytest` green on a placeholder test
- [ ] 0.2 Lisp toolchain: SBCL install, ocicl (Quicklisp fallback), Coalton
      loaded, `coalton-ds.asd` system compiles, fiasco runs a placeholder test
- [ ] 0.3 Editor/REPL loop for CL documented in README (whichever the learner
      lands on: Sly/SLIME or Alive); learner can eval a form and see the result
- [ ] 0.4 Coalton tutorial pass: types, ADTs via define-type, match,
      typeclasses, Optional/Result — learner explains each back [gate: explain-back]
- [ ] 0.5 Python idiom bootcamp: deque, heapq, defaultdict/Counter, slicing,
      generators, dunder protocol — 10 micro-drills, learner-typed
- [ ] 0.6 Warm-up: Stack in Python (dunders included) and Coalton (cons-based),
      agent writes tests first, learner implements [gate]
- [ ] 0.7 `progress.yaml` created; first ledger entry written

## Canon units (learner implements; agent = tests, dossier, review)

Each unit task means the full anatomy: README, dossier, Python build [gate],
Coalton twin + proof.md [gate], problem set solved to quota. Level tracking
lives in progress.yaml, not here.

- [ ] U01 Dynamic array & strings — growth policy from scratch; two pointers,
      sliding window. Twin: cons list + structural sharing
- [ ] U02 Linked list — singly/doubly; reversal, cycle detection (Floyd).
      Twin: the natural fit; do it entirely in Coalton first, then Python
- [ ] U03 Stack / queue / deque — incl. monotonic stack pattern
- [ ] U04 Hashmap — chaining AND open addressing builds; then built-ins.
      Twin: persistent association tree
- [ ] U05 Binary heap — array-backed, sift up/down; heapq patterns, top-k,
      k-way merge. Twin: leftist or pairing heap (prereq: U03 ≥ 2)
- [ ] U06 Binary tree traversals — recursive + iterative + BFS levels
      (prereq: U03 ≥ 2)
- [ ] U07 BST — insert/delete/validate/k-th smallest (prereq: U06 ≥ 2)
- [ ] U08 Trie — prefix search, word-search-II pattern
- [ ] U09 Graphs — adjacency list/matrix, BFS/DFS, islands, clone-graph
- [ ] U10 Topological sort — Kahn + DFS-color (prereq: U09 ≥ 2)
- [ ] U11 Union-Find — path compression + rank; islands-II, redundant-connection
- [ ] U12 Shortest paths & spanning — Dijkstra (heap-based) + Bellman-Ford and
      Prim's MST learner-implemented; Kruskal solved as a U11 union-find re-use
      rep; Eulerian path (Hierholzer) at problem level, no standalone build gate
      (prereq: U05 ≥ 2, U09 ≥ 2). See neetcode-150-coverage.
- [ ] U13 Sorting, binary search & intervals — merge/quick from scratch,
      bisect patterns, merge-intervals, sweep line
- [ ] U14 Backtracking — subsets, permutations, N-queens; the DP on-ramp
- [ ] U15 Greedy — Kadane, jump games, interval greedy; exchange-argument
      proofs. Light Coalton twin (folds + proof.md carries the exchange
      arguments). Prereq: U01 ≥ 2; slot after U13. Added by neetcode-150-coverage.
- [ ] U16 Bit manipulation & math patterns — bit tricks + matrix/number
      manipulation; Python-only (no twin); dossier on CPython arbitrary-
      precision ints. Prereq: U01 ≥ 2. Added by neetcode-150-coverage.

## DP catalog (prereq: U14 ≥ 2; twins = recurrence-as-pure-function + fold)

- [ ] D1 1D DP — climbing stairs, house robber, coin change; memo → tabulation
- [ ] D2 Grid/2D DP — unique paths, min path sum (prereq: D1 ≥ 2)
- [ ] D3 Knapsack family — 0/1, unbounded, subset-sum, partition
- [ ] D4 LIS / LCS family — incl. edit distance
- [ ] D5 DP on trees & intervals — diameter, house-robber-III, burst balloons
- [ ] D6 State-machine DP — stock series, regex matching

## Closeout

- [ ] C.1 All units/modules ≥ level 3 in progress.yaml [gate]
- [ ] C.2 Problem log audit: all 150 problems in
      `curriculum/problems/neetcode-150-map.md` solved, each cold-re-solved ≥ 1×
      (every Solved + Re-solved box ticked)
- [ ] C.3 Mock interview #1 (4 problems / 35 min each) — logged in ledger
- [ ] C.4 Mock interview #2 — ≥ 3/4 across both mocks or schedule remediation
- [ ] C.5 Archive this change per OpenSpec convention; open follow-up
      proposals only from the debt ledger

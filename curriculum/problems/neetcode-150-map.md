# NeetCode 150 — coverage map

The auditable coverage contract for this curriculum. Every problem below has
**exactly one home unit** — the unit whose mastery gate its first solve counts
toward. Cross-pattern problems are noted once, never double-counted.

- **Source:** NeetCode 150 published list, verified 2026-07-09.
- **Ordering rule:** a problem opens only *after* its home unit's Python build
  is green (level ≥ 1). Problems are retrieval practice on a structure the
  learner has already derived — never a substitute for the derivation.
- **Columns:** `Solved` = first green solve; `Re-solved` = ≥ 1 cold re-solve
  (the C.2 closeout gate). Tick `[x]` in `progress.yaml`'s per-unit
  `problems/log.md`; this file is the master checklist audited at closeout.
- **Total: 150** — 127 across units U01–U16, 23 across DP modules D1–D6.
  Per-unit subtotals are stated in each section header and re-summed at the
  bottom.

Governance: this map governs **coverage**. The 5–10 rep **quota** per unit
(see `init-mastery-curriculum`) is separate — units with a mapped share < 5
(U07, U08, U10, U11, D2, D3, D5, D6) add supplemental non-150 problems to meet
the quota when their `set.md` opens.

---

## U01 Dynamic array & strings — 12
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Valid Palindrome | Two Pointers | E | [ ] | [ ] |
| Two Sum II – Input Array Is Sorted | Two Pointers | M | [ ] | [ ] |
| 3Sum | Two Pointers | M | [ ] | [ ] |
| Container With Most Water | Two Pointers | M | [ ] | [ ] |
| Trapping Rain Water | Two Pointers | H | [ ] | [ ] |
| Best Time to Buy and Sell Stock | Sliding Window | E | [ ] | [ ] |
| Longest Substring Without Repeating Characters | Sliding Window | M | [ ] | [ ] |
| Longest Repeating Character Replacement | Sliding Window | M | [ ] | [ ] |
| Permutation in String | Sliding Window | M | [ ] | [ ] |
| Minimum Window Substring | Sliding Window | H | [ ] | [ ] |
| Product of Array Except Self | Arrays & Hashing | M | [ ] | [ ] |
| Encode and Decode Strings | Arrays & Hashing | M | [ ] | [ ] |

## U02 Linked list — 9
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Reverse Linked List | Linked List | E | [ ] | [ ] |
| Merge Two Sorted Lists | Linked List | E | [ ] | [ ] |
| Linked List Cycle | Linked List | E | [ ] | [ ] |
| Reorder List | Linked List | M | [ ] | [ ] |
| Remove Nth Node From End of List | Linked List | M | [ ] | [ ] |
| Copy List with Random Pointer | Linked List | M | [ ] | [ ] |
| Add Two Numbers | Linked List | M | [ ] | [ ] |
| Find the Duplicate Number (Floyd on array) | Linked List | M | [ ] | [ ] |
| Reverse Nodes in k-Group | Linked List | H | [ ] | [ ] |

## U03 Stack / queue / deque — 7
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Valid Parentheses | Stack | E | [ ] | [ ] |
| Min Stack | Stack | M | [ ] | [ ] |
| Evaluate Reverse Polish Notation | Stack | M | [ ] | [ ] |
| Daily Temperatures (monotonic stack) | Stack | M | [ ] | [ ] |
| Car Fleet | Stack | M | [ ] | [ ] |
| Largest Rectangle in Histogram | Stack | H | [ ] | [ ] |
| Sliding Window Maximum (monotonic deque) | Sliding Window | H | [ ] | [ ] |

## U04 Hashmap — 7
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Contains Duplicate | Arrays & Hashing | E | [ ] | [ ] |
| Valid Anagram | Arrays & Hashing | E | [ ] | [ ] |
| Two Sum | Arrays & Hashing | E | [ ] | [ ] |
| Group Anagrams | Arrays & Hashing | M | [ ] | [ ] |
| Valid Sudoku | Arrays & Hashing | M | [ ] | [ ] |
| Longest Consecutive Sequence | Arrays & Hashing | M | [ ] | [ ] |
| LRU Cache (hashmap + DLL; prereq U02) | Linked List | M | [ ] | [ ] |

## U05 Binary heap — 9
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Kth Largest Element in a Stream | Heap | E | [ ] | [ ] |
| Last Stone Weight | Heap | E | [ ] | [ ] |
| K Closest Points to Origin | Heap | M | [ ] | [ ] |
| Kth Largest Element in an Array | Heap | M | [ ] | [ ] |
| Task Scheduler | Heap | M | [ ] | [ ] |
| Design Twitter | Heap | M | [ ] | [ ] |
| Find Median from Data Stream (two heaps) | Heap | H | [ ] | [ ] |
| Top K Frequent Elements | Arrays & Hashing | M | [ ] | [ ] |
| Merge k Sorted Lists (prereq U02) | Linked List | H | [ ] | [ ] |

## U06 Binary tree traversals — 12
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Invert Binary Tree | Trees | E | [ ] | [ ] |
| Maximum Depth of Binary Tree | Trees | E | [ ] | [ ] |
| Diameter of Binary Tree | Trees | E | [ ] | [ ] |
| Balanced Binary Tree | Trees | E | [ ] | [ ] |
| Same Tree | Trees | E | [ ] | [ ] |
| Subtree of Another Tree | Trees | E | [ ] | [ ] |
| Binary Tree Level Order Traversal | Trees | M | [ ] | [ ] |
| Binary Tree Right Side View | Trees | M | [ ] | [ ] |
| Count Good Nodes in Binary Tree | Trees | M | [ ] | [ ] |
| Construct Binary Tree from Preorder and Inorder | Trees | M | [ ] | [ ] |
| Binary Tree Maximum Path Sum | Trees | H | [ ] | [ ] |
| Serialize and Deserialize Binary Tree | Trees | H | [ ] | [ ] |

## U07 BST — 3 (+ supplements to quota)
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Lowest Common Ancestor of a BST | Trees | M | [ ] | [ ] |
| Validate Binary Search Tree | Trees | M | [ ] | [ ] |
| Kth Smallest Element in a BST | Trees | M | [ ] | [ ] |

## U08 Trie — 3 (+ supplements to quota)
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Implement Trie (Prefix Tree) | Tries | M | [ ] | [ ] |
| Design Add and Search Words Data Structure | Tries | M | [ ] | [ ] |
| Word Search II | Tries | H | [ ] | [ ] |

## U09 Graphs — 8
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Number of Islands | Graphs | M | [ ] | [ ] |
| Max Area of Island | Graphs | M | [ ] | [ ] |
| Clone Graph | Graphs | M | [ ] | [ ] |
| Walls and Gates | Graphs | M | [ ] | [ ] |
| Rotting Oranges (multi-source BFS) | Graphs | M | [ ] | [ ] |
| Pacific Atlantic Water Flow | Graphs | M | [ ] | [ ] |
| Surrounded Regions | Graphs | M | [ ] | [ ] |
| Word Ladder | Graphs | H | [ ] | [ ] |

## U10 Topological sort — 3 (+ supplements to quota)
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Course Schedule | Graphs | M | [ ] | [ ] |
| Course Schedule II | Graphs | M | [ ] | [ ] |
| Alien Dictionary | Advanced Graphs | H | [ ] | [ ] |

## U11 Union-Find — 3 (+ supplements to quota)
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Graph Valid Tree | Graphs | M | [ ] | [ ] |
| Number of Connected Components in an Undirected Graph | Graphs | M | [ ] | [ ] |
| Redundant Connection | Graphs | M | [ ] | [ ] |

## U12 Shortest paths & spanning (extended) — 5
| Problem | Cat | Diff | Algorithm | Solved | Re-solved |
|---|---|---|---|---|---|
| Network Delay Time | Advanced Graphs | M | Dijkstra | [ ] | [ ] |
| Swim in Rising Water | Advanced Graphs | H | Dijkstra variant / binary search | [ ] | [ ] |
| Cheapest Flights Within K Stops | Advanced Graphs | M | Bellman-Ford | [ ] | [ ] |
| Min Cost to Connect All Points | Advanced Graphs | M | Prim (Kruskal = U11 re-use rep) | [ ] | [ ] |
| Reconstruct Itinerary | Advanced Graphs | H | Eulerian path (Hierholzer) | [ ] | [ ] |

## U13 Sorting, binary search & intervals — 13
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Binary Search | Binary Search | E | [ ] | [ ] |
| Search a 2D Matrix | Binary Search | M | [ ] | [ ] |
| Koko Eating Bananas (search on answer) | Binary Search | M | [ ] | [ ] |
| Find Minimum in Rotated Sorted Array | Binary Search | M | [ ] | [ ] |
| Search in Rotated Sorted Array | Binary Search | M | [ ] | [ ] |
| Time Based Key-Value Store | Binary Search | M | [ ] | [ ] |
| Median of Two Sorted Arrays | Binary Search | H | [ ] | [ ] |
| Insert Interval | Intervals | M | [ ] | [ ] |
| Merge Intervals | Intervals | M | [ ] | [ ] |
| Non-overlapping Intervals | Intervals | M | [ ] | [ ] |
| Meeting Rooms | Intervals | E | [ ] | [ ] |
| Meeting Rooms II | Intervals | M | [ ] | [ ] |
| Minimum Interval to Include Each Query | Intervals | H | [ ] | [ ] |

## U14 Backtracking — 10
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Subsets | Backtracking | M | [ ] | [ ] |
| Combination Sum | Backtracking | M | [ ] | [ ] |
| Combination Sum II | Backtracking | M | [ ] | [ ] |
| Permutations | Backtracking | M | [ ] | [ ] |
| Subsets II | Backtracking | M | [ ] | [ ] |
| Word Search | Backtracking | M | [ ] | [ ] |
| Palindrome Partitioning | Backtracking | M | [ ] | [ ] |
| Letter Combinations of a Phone Number | Backtracking | M | [ ] | [ ] |
| N-Queens | Backtracking | H | [ ] | [ ] |
| Generate Parentheses | Stack | M | [ ] | [ ] |

## U15 Greedy — 8
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Maximum Subarray (Kadane) | Greedy | M | [ ] | [ ] |
| Jump Game | Greedy | M | [ ] | [ ] |
| Jump Game II | Greedy | M | [ ] | [ ] |
| Gas Station | Greedy | M | [ ] | [ ] |
| Hand of Straights | Greedy | M | [ ] | [ ] |
| Merge Triplets to Form Target Triplet | Greedy | M | [ ] | [ ] |
| Partition Labels | Greedy | M | [ ] | [ ] |
| Valid Parenthesis String | Greedy | M | [ ] | [ ] |

## U16 Bit manipulation & math patterns — 15
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Single Number | Bit Manipulation | E | [ ] | [ ] |
| Number of 1 Bits | Bit Manipulation | E | [ ] | [ ] |
| Counting Bits | Bit Manipulation | E | [ ] | [ ] |
| Reverse Bits | Bit Manipulation | E | [ ] | [ ] |
| Missing Number | Bit Manipulation | E | [ ] | [ ] |
| Sum of Two Integers | Bit Manipulation | M | [ ] | [ ] |
| Reverse Integer | Bit Manipulation | M | [ ] | [ ] |
| Happy Number | Math & Geometry | E | [ ] | [ ] |
| Plus One | Math & Geometry | E | [ ] | [ ] |
| Rotate Image | Math & Geometry | M | [ ] | [ ] |
| Spiral Matrix | Math & Geometry | M | [ ] | [ ] |
| Set Matrix Zeroes | Math & Geometry | M | [ ] | [ ] |
| Pow(x, n) | Math & Geometry | M | [ ] | [ ] |
| Multiply Strings | Math & Geometry | M | [ ] | [ ] |
| Detect Squares | Math & Geometry | M | [ ] | [ ] |

---

## D1 1D DP — 10
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Climbing Stairs | 1-D DP | E | [ ] | [ ] |
| Min Cost Climbing Stairs | 1-D DP | E | [ ] | [ ] |
| House Robber | 1-D DP | M | [ ] | [ ] |
| House Robber II | 1-D DP | M | [ ] | [ ] |
| Longest Palindromic Substring | 1-D DP | M | [ ] | [ ] |
| Palindromic Substrings | 1-D DP | M | [ ] | [ ] |
| Decode Ways | 1-D DP | M | [ ] | [ ] |
| Coin Change | 1-D DP | M | [ ] | [ ] |
| Maximum Product Subarray | 1-D DP | M | [ ] | [ ] |
| Word Break | 1-D DP | M | [ ] | [ ] |

## D2 Grid/2D DP — 2 (+ supplements to quota)
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Unique Paths | 2-D DP | M | [ ] | [ ] |
| Longest Increasing Path in a Matrix | 2-D DP | H | [ ] | [ ] |

## D3 Knapsack family — 3 (+ supplements to quota)
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Partition Equal Subset Sum | 1-D DP | M | [ ] | [ ] |
| Coin Change II | 2-D DP | M | [ ] | [ ] |
| Target Sum | 2-D DP | M | [ ] | [ ] |

## D4 LIS / LCS family — 5
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Longest Increasing Subsequence | 1-D DP | M | [ ] | [ ] |
| Longest Common Subsequence | 2-D DP | M | [ ] | [ ] |
| Edit Distance | 2-D DP | M | [ ] | [ ] |
| Distinct Subsequences | 2-D DP | H | [ ] | [ ] |
| Interleaving String | 2-D DP | M | [ ] | [ ] |

## D5 DP on trees & intervals — 1 (+ supplements to quota)
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Burst Balloons | 2-D DP | H | [ ] | [ ] |

## D6 State-machine DP — 2 (+ supplements to quota)
| Problem | Cat | Diff | Solved | Re-solved |
|---|---|---|---|---|
| Best Time to Buy and Sell Stock with Cooldown | 2-D DP | M | [ ] | [ ] |
| Regular Expression Matching | 2-D DP | H | [ ] | [ ] |

---

## Coverage audit (C.2 gate)

**Units (U01–U16):** 12 + 9 + 7 + 7 + 9 + 12 + 3 + 3 + 8 + 3 + 3 + 5 + 13 + 10
+ 8 + 15 = **127**
**DP (D1–D6):** 10 + 2 + 3 + 5 + 1 + 2 = **23**
**Total: 127 + 23 = 150** ✓

Closeout C.2 is met when every `Solved` **and** every `Re-solved` box above is
ticked. No unit's mapped share substitutes for its 5–10 rep quota.

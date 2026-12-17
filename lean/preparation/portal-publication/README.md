# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do five-cycle blow-ups witness the triangle-goodness threshold?

## Original statement

    For every sufficiently large integer $n$, put $k=\lceil(2n-1)/5\rceil$. Do there exist a connected graph $G$ with $n$ vertices and exactly $F(n)+1$ edges, and a graph $W$ obtained from the five-cycle blow-up with $k$ vertices in each class by deleting exactly $5k-(2n-1)$ vertices, such that $W$ contains no triangle and the complement of $W$ contains no copy of $G$ as a subgraph?

## Source or original work

    Stephan Brandt, Gunnar Brinkmann and Thomas Harmuth. All Ramsey numbers for a triangle and a connected graph of order nine. Electronic Journal of Combinatorics 5 (1998), Research Paper 7. DOI 10.37236/1345. Section 3, printed page 7, Problem 1. Construction starts in the last paragraph of page 6.

## Definitions and assumptions

    A connected simple graph $G$ on $n$ vertices is triangle-good if $R(K_3,G)=2n-1$. The Ramsey number $R(K_3,G)$ is the least order of a complete graph whose every red-blue edge coloring contains a red triangle or a blue copy of $G$ as a subgraph. For each $n\ge2$, let $F(n)$ be the largest integer $q$ in $0\le q\le\binom{n}{2}$ such that every connected simple graph on $n$ vertices with at most $q$ edges is triangle-good. The five-cycle blow-up replaces each cycle vertex by an independent set and joins every pair of classes corresponding to adjacent cycle vertices.

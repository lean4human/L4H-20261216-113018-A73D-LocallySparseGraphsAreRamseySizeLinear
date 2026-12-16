# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are locally sparse graphs Ramsey size linear? (Erdős Problem 566)

## Original statement

    Let $G$ be a finite simple graph such that every subgraph on $p\ge 2$ vertices has at most $2p-3$ edges. Does there exist a constant $C_G>0$ such that
    $$r(G,H)\le C_G e(H)$$
    for every nonempty finite simple graph $H$ without isolated vertices?

## Source or original work

    Erdős, Faudree, Rousseau and Schelp, Ramsey Size Linear Graphs (1993). See the published introduction and the question reproduced as Ramsey Theory Problem 31 in the UC San Diego Erdős graph problem archive.

## Definitions and assumptions

    Here $e(H)$ is the number of edges of $H$. The Ramsey number $r(G,H)$ is the least positive integer $N$ such that every red–blue coloring of the edges of $K_N$ contains a red copy of $G$ or a blue copy of $H$. Copies need not be induced. The constant $C_G$ may depend on $G$ and must work for all such $H$.

## Source attribution

Authors: Paul Erdős, R. J. Faudree, C. C. Rousseau, R. H. Schelp

Location: UC San Diego Erdős graph problem archive, “A Ramsey size linear problem”, the paragraph beginning “Suppose a graph”. Definitions: Ramsey Size Linear Graphs (1993), abstract and introduction, p. 389.

Will Howe, Grant Huffman, Jensen Kohlmeyer and Liam Kruer give the written disproof and a Lean formalization. Mira Leung ported and packaged the formalization for Palomar.

Previous manuscript commit: `b1d723acb0d73a3f1b9ca4c0212d23c9f673819f`

## 中文题名

局部稀疏图的拉姆齐数是否关于对手图的边数线性有界？（埃尔德什问题 566）

## 中文题面

设 $G$ 是有限简单图，且任意含 $p\ge 2$ 个顶点的子图至多有 $2p-3$ 条边。是否存在常数 $C_G>0$，使每个非空且无孤立顶点的有限简单图 $H$ 都满足
$$r(G,H)\le C_G e(H)$$
？

## 中文假设

$e(H)$ 表示 $H$ 的边数。拉姆齐数 $r(G,H)$ 是使完全图 $K_N$ 的每种红蓝边染色都含有红色的 $G$ 或蓝色的 $H$ 的最小正整数 $N$。副本允许是任意子图。常数 $C_G$ 可以依赖于 $G$，并须对所有上述 $H$ 同时成立。

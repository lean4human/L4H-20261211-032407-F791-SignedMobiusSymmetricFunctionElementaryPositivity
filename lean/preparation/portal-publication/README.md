# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Elementary positivity of the signed Möbius symmetric function of a graph

## Original statement

    For every finite simple graph $G$ with $n$ vertices and $k$ connected components, let $d=n-k$. For each integer partition $\lambda$ of $d$, there is a coefficient $c_\lambda\in\mathbb{Z}_{\ge 0}$, and these coefficients satisfy
    $$
    (-1)^d M_G(\mathbf{x})=\sum_{\lambda\vdash d} c_\lambda e_\lambda(\mathbf{x}).
    $$

## Source or original work

    Conjecture 6.21, part 1, on page 49 of the first arXiv version of Weighted Bond Posets and a New Chromatic Symmetric Function by Rafael S. González D’León and Michelle L. Wachs.

## Definitions and assumptions

    In the weighted bond poset $\Pi_G^\infty$, each block $B$ induces a connected subgraph of $G$ and carries a finitely supported sequence $\nu_B$ of nonnegative integers with sum $|B|-1$. A weighted partition lies below another if its underlying partition refines the other and, coordinate by coordinate, each upper block's weight dominates the sum of the weights of the lower blocks it contains. The bottom $\hat 0$ is the partition into singletons with zero weights. The maximal elements have the connected components of $G$ as their underlying blocks.
    
    The Möbius symmetric function is
    $$
    M_G(\mathbf{x})=\sum_{\pi\in\operatorname{Max}(\Pi_G^\infty)}
    \mu_{\Pi_G^\infty}(\hat 0,\pi)\,\mathbf{x}^{\sum_{B\in\pi}\nu_B},
    $$
    where $\mu$ is the incidence Möbius function and $\mathbf{x}^\nu=\prod_{i\ge 1}x_i^{\nu(i)}$. For $\lambda=(\lambda_1,\ldots,\lambda_\ell)$, use $e_\lambda=\prod_{j=1}^{\ell}e_{\lambda_j}$, where $e_s$ is the elementary symmetric function of degree $s$. The empty product is one.

## Source attribution

Authors: Rafael S. González D’León, Michelle L. Wachs

Location: Conjecture 6.21, part 1, on page 49 of the first arXiv version. The Möbius symmetric function is defined in Section 5.2 on pages 31 and 32.

Rafael S. González D’León and Michelle L. Wachs posed the conjecture and proved the chordal graph case in Corollary 6.19.

Previous manuscript commit: `ff70f2ecb81b0bc9461038fa2b4a267009ca0ae6`

## 中文题面

任取有限简单图 $G$，设它有 $n$ 个顶点和 $k$ 个连通分量，并令 $d=n-k$。对 $d$ 的每个整数分拆 $\lambda$，存在系数 $c_\lambda\in\mathbb{Z}_{\ge 0}$，使这些系数满足
$$
(-1)^d M_G(\mathbf{x})=\sum_{\lambda\vdash d} c_\lambda e_\lambda(\mathbf{x}).
$$

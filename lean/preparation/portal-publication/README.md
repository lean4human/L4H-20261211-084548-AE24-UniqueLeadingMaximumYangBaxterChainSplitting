# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A chain splitting for words with a unique leading maximum in the HOMFLYPT Yang–Baxter complex

## Original statement

    For every integer $m\ge 1$, let $D_\bullet^{(m)}$ be the subcomplex of the two-term HOMFLYPT Yang–Baxter complex $C_\bullet^{(m)}$ over $k=\mathbb{Z}[y^2]$ given by $D_0^{(m)}=0$ and
    $$
    D_n^{(m)}=v_m C_{n-1}^{(m-1)}=\operatorname{span}_k\{(v_m,a_2,\ldots,a_n):a_2,\ldots,a_n\in X_{m-1}\}\qquad(n\ge 1).
    $$
    Thus the largest letter occurs exactly once, in the first position. In degree one the empty suffix is allowed.
    
    Conjecture that for every $m\ge 1$ the inclusion $\iota_\bullet:D_\bullet^{(m)}\hookrightarrow C_\bullet^{(m)}$ admits a $k$-linear chain retraction. Explicitly, for each $m$ there should be a single family of $k$-linear maps $p_n:C_n^{(m)}\to D_n^{(m)}$ for all $n\ge 0$ satisfying $p_n\circ\iota_n=\operatorname{id}_{D_n^{(m)}}$ for all $n\ge 0$ and $p_{n-1}\circ\partial_n=\partial_n^D\circ p_n$ for all $n\ge 1$, where $\partial^D$ is the restricted boundary.

## Source or original work

    Anthony Christiana and coauthors, Low Dimensional Homology of the Yang-Baxter Operators Yielding the HOMFLYPT Polynomial, first arXiv version, 2025. Page eighteen, Section Five, subsection one, Conjecture Five dot Seven, part two.

## Definitions and assumptions

    Write $t=y^2$, so $k=\mathbb{Z}[t]$. For $r\ge 0$ put $X_r=\{v_1<\cdots<v_r\}$ with $X_0=\varnothing$. The chain module $C_n^{(r)}$ is the free $k$-module on words of length $n$ in $X_r$, with the empty word as the degree-zero basis. For letters $a,b\in X_r$, the normalized operator is given by
    $$
    R(a,b)=
    \begin{cases}
    (b,a), & b\le a,\\
    (1-t)(a,b)+t(b,a), & a<b.
    \end{cases}
    $$
    For each $1\le i\le n$, the left face $d_i^{\ell}$ applies $R$ successively to adjacent pairs at positions $(i-1,i),(i-2,i-1),\ldots,(1,2)$ and then deletes the first letter of each term. The right face $d_i^r$ applies $R$ to $(i,i+1),(i+1,i+2),\ldots,(n-1,n)$ and then deletes the last letter. Empty lists of pair operations are allowed. Extend the faces $k$-linearly and take
    $$
    \partial_n=\sum_{i=1}^n(-1)^i(d_i^{\ell}-d_i^r)\qquad(n\ge 1).
    $$
    The degree-zero differential is zero. The block boundary formula in Proposition Five dot Five gives $\partial(v_m w)=-v_m\partial w$ for words $w$ on $X_{m-1}$, with the degree-one boundary of $D_\bullet^{(m)}$ equal to zero.

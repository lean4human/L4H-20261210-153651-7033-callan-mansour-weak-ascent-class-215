# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    WA-Wilf equivalence for weak ascent sequences in Callan–Mansour Class 215

## Original statement

    For a finite sequence $u=(u_1,\ldots,u_m)$ of nonnegative integers, let $\operatorname{wasc}(u)$ count the indices $j$ with $1\le j<m$ and $u_j\le u_{j+1}$. A weak ascent sequence $a=(a_1,\ldots,a_n)$ has $a_1=0$ when $n>0$ and satisfies
    $$
    a_i\le 1+\operatorname{wasc}(a_1,\ldots,a_{i-1})\qquad (2\le i\le n).
    $$
    The empty sequence is included for $n=0$.
    
    A sequence contains a pattern if some subsequence reduces to that pattern when its distinct values are replaced, in increasing order, by $0,1,\ldots$. Equal entries receive the same rank. For a set $B$ of patterns, let $\mathrm{WA}_n(B)$ be the weak ascent sequences of length $n$ that avoid every pattern in $B$.
    
    Are the two pattern sets in Callan and Mansour’s Class 215 WA-Wilf equivalent? That is, for every integer $n\ge 0$, does
    $$
    \bigl|\mathrm{WA}_n(\{100,101,110,201\})\bigr|
    =
    \bigl|\mathrm{WA}_n(\{021,101,201,210\})\bigr|
    $$
    hold?

## Source or original work

    David Callan and Toufik Mansour, Ascent Sequences and Weak Ascent Sequences Avoiding a Quadruple of Length-3 Patterns, Integers 25 (2025), A80. DOI 10.5281/zenodo.17144266. Published September 17, 2025. §1, p. 2, paragraph after Theorem 2, and §4, Table 2, p. 38, Class 215 (“Open”).

## Definitions and assumptions

    The length ranges over all nonnegative integers $n$. Both families use weak ascent sequences and classical subsequence patterns.

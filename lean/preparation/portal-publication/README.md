# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s modulo 5 and modulo 7 conjectures for OEIS A193237

## Original statement

    Let $T_j=j(j+1)/2$ and define the rational formal power series
    $$
    F(x)=\sum_{j\ge0}(2j+1)3^j(-x)^{T_j}.
    $$
    There exists a series $A(x)\in\mathbb{Q}[[x]]$ with $A(0)=1$ and $A(x)^3F(x)=1$. For every such series, all coefficients $a(m)=[x^m]A(x)$ are integers, and for every $n\ge0$,
    $$
    a(5n+4)\equiv0\pmod{5},\qquad a(7n+5)\equiv0\pmod{7}.
    $$

## Source or original work

    Peter Bala, conjectures in Paul D. Hanna’s entry in The On-Line Encyclopedia of Integer Sequences. OEIS A193237, internal revision #18 (22 September 2025), %F beginning “Conjectures”, signed Peter Bala, 26 February 2021. The series and normalization are in %N and %e, and %O gives offset 0.

## Definitions and assumptions

    The indices $j,m,n$ are nonnegative integers. Coefficients are taken in the ordinary generating function $A(x)$, with the normalization $A(0)=1$. Divisibility is over $\mathbb{Z}$.

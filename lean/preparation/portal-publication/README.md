# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The elementary divisor criterion for noncommutative duo Bézout domains

## Original statement

    Let $R$ be a noncommutative duo Bézout domain. Is $R$ an elementary divisor domain if and only if every full nonsingular matrix $A\in M_2(R)$ is nontrivially clear?

## Source or original work

    Oleh Romaniv, Clear Rings, Unit-Regular Stable Range One, and Peirce–Schur Decompositions, arXiv v1, 2026. Printed page 13, Section 6, Question (1), the noncommutative duo Bézout domain case.

## Definitions and assumptions

    The ring $R$ is associative with identity, has $1\ne 0$, and satisfies $ab=0\Longrightarrow a=0\lor b=0$ for all $a,b\in R$. Noncommutativity means $ab\ne ba$ for some pair. The duo property means $aR=Ra$ for each $a\in R$. Under the duo property the Bézout condition says $aR+bR=dR$ for every pair $a,b$ and some $d$.
    
    The elementary divisor property of $R$ says that for every rectangular $m\times n$ matrix $A$ there are $P\in\mathrm{GL}_m(R)$ and $Q\in\mathrm{GL}_n(R)$ such that $PAQ$ is diagonal, with entries $d_i\ (0\le i<\min(m,n))$ satisfying $d_{i+1}\in d_iR$ whenever both indices are on the diagonal.
    
    A matrix $A\in M_2(R)$ is full if $\sum_{i=0}^{k-1}X_iAY_i=I_2$ for some finite family $X_i,Y_i\in M_2(R)$. It is nonsingular if $AB=0\Longrightarrow B=0$ and $BA=0\Longrightarrow B=0$ for all $B\in M_2(R)$.
    
    It is nontrivially clear if $A=B+V$ for some $B\in M_2(R)$ and $V,W\in\mathrm{GL}_2(R)$ with $BWB=B$, $B\ne 0$, and $B\notin\mathrm{GL}_2(R)$.

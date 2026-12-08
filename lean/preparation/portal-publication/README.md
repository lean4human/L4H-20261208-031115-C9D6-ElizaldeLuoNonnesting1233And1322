# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Elizalde–Luo’s Table 4 conjecture for nonnesting permutations avoiding 1233 and 1322

## Original statement

    For each integer $n\ge 0$, consider the words on the multiset $\{1,1,2,2,\ldots,n,n\}$. A word contains a pattern if it has a subsequence with the same strict order and equality relations as the pattern. It avoids the pattern if no such subsequence exists. The word is nonnesting if it avoids both $1221$ and $2112$. Write $c_n(\{1233,1322\})$ for the number of nonnesting words that also avoid both $1233$ and $1322$.
    
    Elizalde and Luo conjecture the ordinary generating function
    $$R(x)=\sum_{n\ge0}c_n(\{1233,1322\})x^n=\frac{(1-x)^2-\sqrt{(1-x)^4-4x(1-x)^2}}{2x}.$$
    
    Take the formal square root with constant term $1$. The unique empty word gives $c_0(\{1233,1322\})=1$. Equivalently, the counting series $R\in\mathbb Z[[x]]$ satisfies
    $$xR(x)^2-(1-x)^2R(x)+(1-x)^2=0.$$

## Source or original work

    Sergi Elizalde and Amya Luo. Pattern avoidance in nonnesting permutations. arXiv:2412.00336v6 (16 January 2026). DOI 10.48550/arXiv.2412.00336. Section 4, Table 4, third data row {1233,1322}. The OGF and OEIS cells from the preceding row each span two rows. Definitions in Section 1.

## Definitions and assumptions

    The exponent $n$ indexes the number of distinct letters. The word length is $2n$. The pattern positions form a strictly increasing subsequence of indices. The equation is interpreted in the ring of formal power series.

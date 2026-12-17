# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pointwise limit of the Hasheminezhad–McKay normalized count of Latin rectangles

## Original statement

    Let $F(n,k)$ count the labelled $k\times n$ Latin rectangles. For integers $n\ge 2$ and $0\le k\le n-1$, write $R_0(n,k)$ for the Hasheminezhad–McKay normalizer at densities $1-k/n$ and $k$ copies of $1/n$.
    
    $$
    R_0(n,k)=(n!)^k
    \left(\frac{n!}{(n-k)!}\right)^{2n}
    \frac{((n-k)n)!}{(n^2)!}
    \left(1-\frac1n\right)^{k(n-1)/2}.
    $$
    
    For every fixed real $x\in[0,1]$, set $k_n=\lfloor x(n-1)\rfloor$. Prove the pointwise limit
    
    $$
    \lim_{\substack{n\to\infty\\ n\in\mathbb{N}}}
    \frac{F(n,k_n)}{R_0(n,k_n)}
    =\exp\!\left(\frac{x}{12}\right).
    $$

## Source or original work

    Mahdieh Hasheminezhad and Brendan D. McKay, Factorisation of the complete bipartite graph into spanning semiregular factors, arXiv:2206.12793v2 (2022), Annals of Combinatorics 27 (2023), pp. 599–613. The limit is suggested in Section 4, p. 11, in the final paragraph discussing Figure 1. Conjecture 1.2 on p. 2 defines the normalizer. The full limit follows from Daniel Alex Mineev and Devin, Resolving Erdős Problem 725 (December 2026), Theorem 1.1 and Section 1.1. Dilan Steven Mejia independently gives the same profile for fixed proportions below one.

## Definitions and assumptions

    Rows, columns and symbols are labelled. Each row is a permutation of the $n$ symbols, and the entries in each column are distinct. The exponent $k(n-1)/2$ in the normalizer is real. For every $n\ge 2$, the floor gives $0\le k_n\le n-1$.
    
    At $x=0$, the unique empty rectangle gives $F(n,0)=R_0(n,0)=1$. At $x=1$, the chosen height is $n-1$, and the limit is $\exp(1/12)$. The missing symbols in the columns form the unique last row, so $F(n,n-1)=F(n,n)$.

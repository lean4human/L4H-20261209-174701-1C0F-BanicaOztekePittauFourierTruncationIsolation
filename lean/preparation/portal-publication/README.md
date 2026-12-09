# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Banica–Özteke–Pittau Conjecture 1.14 on Fourier truncation (analytic formulation)

## Original statement

    Does there exist a real constant $\varepsilon>0$ such that for every prime $p$ and every row set $S\subseteq\mathbb Z/p\mathbb Z$ with $|S|\ge(1-\varepsilon)p$, the Fourier truncation $F_{S,p}$ is isolated?
    
    In the paper, isolation is in the dephased space of partial complex Hadamard matrices. The Lean formulation asks whether, under the same density bound, every globally real-analytic curve $\gamma$ through $F_{S,p}$ that is partial Hadamard near $t=0$ is given on a neighborhood of $0$ by row and column phases. The quantifier includes the full row set, for which the paper gives isolation in Proposition 1.12.

## Source or original work

    Teodor Banica, Duygu Özteke and Lorenzo Pittau, “Isolated partial Hadamard matrices, and related topics,” arXiv:1706.00986v2 (7 October 2017), published in Open Systems & Information Dynamics 25 (2018), DOI 10.1142/S1230161218500099. §1, Conjecture 1.14 (Truncation), p. 9. Definition 1.1 is on p. 4, Definition 1.3 on p. 5, dephased isolation and Proposition 1.7 on p. 6, Definition 1.9 on p. 7, and Proposition 1.12 on p. 8.

## Definitions and assumptions

    The rows are indexed by $S$ and the columns by all of $\mathbb Z/p\mathbb Z$. The entries are $(F_{S,p})_{sj}=\exp(2\pi\mathrm{i}sj/p)$, with integer representatives for $s,j$. A partial complex Hadamard matrix has entries of modulus $1$ and pairwise orthogonal rows for the Hermitian inner product.
    
    The curve satisfies $\gamma(0)=F_{S,p}$. In the Lean formulation, the row and column phases are arbitrary real-valued functions $a_s(t)$ and $b_j(t)$ such that $\gamma(t)_{sj}=(F_{S,p})_{sj}\exp(\mathrm{i}(a_s(t)+b_j(t)))$ for all $s,j$ and all $t$ sufficiently close to $0$. Definition 1.3 uses smooth deformations in the parameter $q=e^{\mathrm{i}t}$ and fixed exponents for its trivial deformations. These exponents give phases $a_s(t)=t a_s$ and $b_j(t)=t b_j$.

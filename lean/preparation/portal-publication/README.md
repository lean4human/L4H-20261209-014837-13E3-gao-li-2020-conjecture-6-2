# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gao–Li Conjecture 6.2 on complete maximal identity in strong products of paths

## Original statement

    Let $P_n$ denote the path graph on $n$ vertices. For all integers $1<i\le j$, the strong product $P_i\boxtimes P_j$ has the complete maximal identity property if and only if $i=2$ and either $j=2$ or $j\equiv 1\pmod 3$. The case $i=j=2$ gives $K_4$.
    
    In the strong product, distinct vertex pairs are adjacent exactly when in each coordinate the two entries are equal or adjacent in the corresponding path. A connected graph has the complete maximal identity property if for every choice of sink $s$, the maximal stable configuration is the recurrent identity of the sandpile group with sink $s$.

## Source or original work

    Yibo Gao and Rupert Li, Compatible recurrent identities of the sandpile group and maximal stable configurations, arXiv:2008.10079v1 (2020). Journal DOI 10.1016/j.dam.2020.08.028. §6, Conjecture 6.2, p. 23 of arXiv:2008.10079v1. The strong product is defined in §6, pp. 21–22. See Definitions 2.1, 2.3 and 3.2 and Lemma 3.1 for the sandpile property.

## Definitions and assumptions

    The parameters are vertex counts satisfying $1<i\le j$. For a sink $s$, the maximal stable configuration assigns $\deg_G(v)-1$ chips to each $v\ne s$, with degrees taken in the full strong product $G=P_i\boxtimes P_j$. The reduced Laplacian $\Delta^{(s)}$ is the integer degree matrix minus the adjacency matrix with the row and column of $s$ deleted. By Lemma 3.1, the condition at $s$ is that this configuration lies in the integer image of $\Delta^{(s)}$.

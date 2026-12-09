# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mayer's conjecture on sharpness of the 0-fidelity lower bound and its equality cases

## Original statement

    Let $n\ge 1$, $d=2^n$, and choose a single-qubit SIC at each of the $n$ sites. For a quantum channel $\mathcal E(\rho)=\sum_{j=1}^r K_j\rho K_j^\dagger$ with $\sum_j K_j^\dagger K_j=I_d$, let $F_0(\mathcal E)$ and $F(\mathcal E)$ be Mayer's 0-fidelity and process fidelity with respect to the identity. Prove the following joint sharpening of Theorem 1.
    
    1. For every such channel, $F(\mathcal E)\ge 1-\frac32(1-F_0(\mathcal E))$. Equality holds if and only if each Kraus operator belongs to the complex linear span of the identity and Pauli strings of weight one. Equivalently, for every $j$ and every tensor product $P$ of single-qubit Pauli matrices with at least two nonidentity factors, $\operatorname{Tr}(P^\dagger K_j)=0$.
    2. For every choice of local SICs and every $f\in[\frac13,1]$, there exists such a channel with $F_0(\mathcal E)=f$ and $F(\mathcal E)=1-\frac32(1-f)$.
    
    The second assertion gives pointwise sharpness of the affine bound throughout its nonnegative range. The first describes all processes attaining that affine bound.

## Source or original work

    Karl Mayer, A short note on the 0-fidelity, arXiv:2109.09629v1 (2021). PDF and printed p. 3, §III after Eq. (20), “This leads us to conjecture that the lower bound in Th. 1 is tight for all n”; §IV, first paragraph, “A description of the worst-case process is an open problem.” Definitions 1–2 and Theorem 1 are on p. 1.

## Definitions and assumptions

    At each site $i$, the SIC consists of four unit vectors $s_{i,k}\in\mathbb C^2$ satisfying $|\langle s_{i,k},s_{i,l}\rangle|^2=1/3$ for $k\ne l$. Write $\psi_\kappa=\bigotimes_{i=1}^n s_{i,\kappa_i}$ for the $4^n=d^2$ product states. Kraus families are finite and trace preserving. In Kraus form the fidelities in Definitions 1 and 2 are
    $$F_0(\mathcal E)=\frac{1}{d^2}\sum_\kappa\sum_j |\langle\psi_\kappa,K_j\psi_\kappa\rangle|^2,\qquad F(\mathcal E)=\frac{1}{d^2}\sum_j |\operatorname{Tr}K_j|^2.$$
    A Pauli string is a tensor product of matrices from $\{I,X,Y,Z\}$ and its weight is the number of factors different from $I$.

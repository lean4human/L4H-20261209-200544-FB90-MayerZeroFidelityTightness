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

## Source attribution

Authors: Karl Mayer

Location: PDF and printed p. 3, §III after Eq. (20), “This leads us to conjecture that the lower bound in Th. 1 is tight for all n”; §IV, first paragraph, “A description of the worst-case process is an open problem.” Definitions 1–2 and Theorem 1 are on p. 1.

Mayer proved the two-sided inequality in Theorem 1 and reported numerical SDP evidence of lower-bound tightness for n ≤ 4 in §III. TrureTuring at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5 proves the affine lower bound, its complete equality characterization and attainment for each f in [1/3, 1], in D5.S3.Quantum.QuantumChannels.MayerZeroFidelityTightness.result. This is the scope of the present formal target.

Previous manuscript commit: `947566603e4cc6dbc7612ef34ea5de8a15b73a86`

## 中文题面

设 $n\ge 1$、$d=2^n$，在 $n$ 个量子比特的每个位点任选一个单量子比特 SIC。对量子信道 $\mathcal E(\rho)=\sum_{j=1}^r K_j\rho K_j^\dagger$，其中 $\sum_j K_j^\dagger K_j=I_d$，记相对于恒等过程的 Mayer 0-保真度与过程保真度分别为 $F_0(\mathcal E)$ 与 $F(\mathcal E)$。Mayer 在定理 1 中证明了下述仿射下界。请刻画等号成立的情形，并证明该下界在其非负范围内逐值可达。

1. 对每个这样的信道，$F(\mathcal E)\ge 1-\frac32(1-F_0(\mathcal E))$。等号成立当且仅当每个 Kraus 算子均属于恒等算子与权重为一的 Pauli 串的复线性张成空间。等价地，对每个 $j$ 以及每个至少含两个非恒等因子的单量子比特 Pauli 矩阵张量积 $P$，均有 $\operatorname{Tr}(P^\dagger K_j)=0$。
2. 对任意局部 SIC 的选取以及每个 $f\in[\frac13,1]$，存在这样的信道使 $F_0(\mathcal E)=f$ 且 $F(\mathcal E)=1-\frac32(1-f)$。

第二条给出仿射下界在其非负范围内的逐值可达性。第一条刻画达到该仿射下界的所有过程。

## 中文假设

在每个位点 $i$，SIC 由四个单位向量 $s_{i,k}\in\mathbb C^2$ 组成，满足 $k\ne l$ 时 $|\langle s_{i,k},s_{i,l}\rangle|^2=1/3$。记 $\psi_\kappa=\bigotimes_{i=1}^n s_{i,\kappa_i}$ 为 $4^n=d^2$ 个乘积态。Kraus 算子族有限且满足保迹条件。定义 1 与定义 2 中的保真度可写成 Kraus 形式
$$F_0(\mathcal E)=\frac{1}{d^2}\sum_\kappa\sum_j |\langle\psi_\kappa,K_j\psi_\kappa\rangle|^2,\qquad F(\mathcal E)=\frac{1}{d^2}\sum_j |\operatorname{Tr}K_j|^2.$$
Pauli 串是 $\{I,X,Y,Z\}$ 中矩阵的张量积，其权重为非恒等因子的个数。

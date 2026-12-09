import Mathlib

open scoped BigOperators
open Matrix

/-- Four normalized single-qubit vectors forming a SIC. -/
def MayerSIC.IsQubitSIC (s : Fin 4 → Fin 2 → ℂ) : Prop :=
  (∀ k, star (s k) ⬝ᵥ s k = 1) ∧
    ∀ k l, k ≠ l → ‖star (s k) ⬝ᵥ s l‖ ^ 2 = (1 / 3 : ℝ)

/-- Product of the local SIC vectors, in the computational basis. -/
def MayerSIC.productState {n : ℕ} (s : Fin n → Fin 4 → Fin 2 → ℂ)
    (κ : Fin n → Fin 4) : (Fin n → Fin 2) → ℂ :=
  fun x => ∏ i, s i (κ i) (x i)

/-- Average survival probability of the product SIC vectors under a Kraus channel. -/
noncomputable def MayerSIC.zeroFidelity {n r : ℕ}
    (s : Fin n → Fin 4 → Fin 2 → ℂ)
    (K : Fin r → Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ) : ℝ :=
  ((2 : ℝ) ^ n)⁻¹ ^ 2 * ∑ κ : Fin n → Fin 4,
    ∑ j, ‖star (MayerSIC.productState s κ) ⬝ᵥ K j *ᵥ MayerSIC.productState s κ‖ ^ 2

/-- Process fidelity with respect to the identity, in its Kraus trace form. -/
noncomputable def MayerSIC.processFidelity {n r : ℕ}
    (K : Fin r → Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ) : ℝ :=
  ((2 : ℝ) ^ n)⁻¹ ^ 2 * ∑ j, ‖trace (K j)‖ ^ 2

inductive MayerSIC.Pauli
  | I | X | Y | Z
  deriving DecidableEq

noncomputable def MayerSIC.pauliMatrix : MayerSIC.Pauli → Matrix (Fin 2) (Fin 2) ℂ
  | .I => 1
  | .X => !![0, 1; 1, 0]
  | .Y => Complex.I • ((!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℂ) * !![1, 0; 0, -1])
  | .Z => !![1, 0; 0, -1]

/-- Tensor product of a word of single-qubit Pauli matrices. -/
noncomputable def MayerSIC.wordOp {n : ℕ} (β : Fin n → MayerSIC.Pauli) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
  Matrix.of fun x y => ∏ i, MayerSIC.pauliMatrix (β i) (x i) (y i)

/-- Each Kraus operator has zero coefficient on every Pauli word of weight at least two. -/
noncomputable def MayerSIC.HasWeightOneSupport {n r : ℕ}
    (K : Fin r → Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ) : Prop :=
  ∀ j β, 2 ≤ hammingDist β (fun _ => MayerSIC.Pauli.I) →
    trace ((MayerSIC.wordOp β)ᴴ * K j) = 0

/-- Mayer's sharp affine lower bound, equality cases and pointwise attainment. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ s : Fin n → Fin 4 → Fin 2 → ℂ,
    (∀ i, MayerSIC.IsQubitSIC (s i)) →
      (∀ (r : ℕ) (K : Fin r → Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ),
        (∑ j, (K j)ᴴ * K j) = 1 →
          1 - (3 / 2 : ℝ) * (1 - MayerSIC.zeroFidelity s K) ≤ MayerSIC.processFidelity K ∧
          (MayerSIC.processFidelity K = 1 - (3 / 2 : ℝ) * (1 - MayerSIC.zeroFidelity s K) ↔
            MayerSIC.HasWeightOneSupport K)) ∧
      ∀ f : ℝ, (1 / 3 : ℝ) ≤ f → f ≤ 1 →
        ∃ (r : ℕ) (K : Fin r → Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ),
          (∑ j, (K j)ᴴ * K j) = 1 ∧ MayerSIC.zeroFidelity s K = f ∧
          MayerSIC.processFidelity K = 1 - (3 / 2 : ℝ) * (1 - f)

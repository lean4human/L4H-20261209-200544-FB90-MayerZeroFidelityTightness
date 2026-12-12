-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.MayerZeroFidelityTightness

open scoped BigOperators
open Matrix D5.S3.Quantum.QuantumChannels
open D5.S3.Quantum.Information.StabilizerPairLocalUnitaryInequivalence

/-- Relabel the self-contained target's four Pauli symbols by the upstream symbols. -/
private def mayerPauliEquiv : MayerSIC.Pauli ≃ Pauli where
  toFun := fun p => match p with
    | .I => .I
    | .X => .X
    | .Y => .Y
    | .Z => .Z
  invFun := fun p => match p with
    | .I => .I
    | .X => .X
    | .Y => .Y
    | .Z => .Z
  left_inv := by intro p; cases p <;> rfl
  right_inv := by intro p; cases p <;> rfl

private theorem mayerWeightEq {n : ℕ} (β : Fin n → MayerSIC.Pauli) :
    hammingDist (fun i => mayerPauliEquiv (β i)) (fun _ => Pauli.I) =
      hammingDist β (fun _ => MayerSIC.Pauli.I) := by
  have hI : mayerPauliEquiv MayerSIC.Pauli.I = Pauli.I := rfl
  unfold hammingDist
  congr 1
  ext i
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  rw [← hI]
  exact not_congr mayerPauliEquiv.injective.eq_iff

private theorem mayerWordEq {n : ℕ} (β : Fin n → MayerSIC.Pauli) :
    MayerSIC.wordOp β = wordOp (fun i => mayerPauliEquiv (β i)) := by
  have hp (p : MayerSIC.Pauli) :
      MayerSIC.pauliMatrix p = pauliMatrix (mayerPauliEquiv p) := by
    cases p <;> rfl
  apply Matrix.ext
  intro x y
  change (∏ i, MayerSIC.pauliMatrix (β i) (x i) (y i)) =
    ∏ i, pauliMatrix (mayerPauliEquiv (β i)) (x i) (y i)
  simp only [hp]

private theorem mayerSupportEq {n r : ℕ}
    (K : Fin r → Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ) :
    MayerSIC.HasWeightOneSupport K ↔ MayerZeroFidelityTightness.HasWeightOneSupport K := by
  unfold MayerSIC.HasWeightOneSupport MayerZeroFidelityTightness.HasWeightOneSupport
  constructor
  · intro h j β hw
    let w : Fin n → MayerSIC.Pauli := fun i => mayerPauliEquiv.symm (β i)
    have hβ : (fun i => mayerPauliEquiv (w i)) = β := by
      funext i
      exact mayerPauliEquiv.apply_symm_apply (β i)
    have hw' : 2 ≤ hammingDist w (fun _ => MayerSIC.Pauli.I) := by
      rw [← mayerWeightEq w, hβ]
      exact hw
    have hz := h j w hw'
    rw [mayerWordEq w, hβ] at hz
    exact hz
  · intro h j β hw
    rw [mayerWordEq β]
    apply h j (fun i => mayerPauliEquiv (β i))
    rw [mayerWeightEq β]
    exact hw

private theorem mayerZeroEq {n r : ℕ} (s : Fin n → Fin 4 → Fin 2 → ℂ)
    (K : Fin r → Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ) :
    MayerSIC.zeroFidelity s K = MayerZeroFidelityTightness.zeroFidelity s K := by
  unfold MayerSIC.zeroFidelity MayerZeroFidelityTightness.zeroFidelity
  refine congrArg (fun total : ℝ => ((2 : ℝ) ^ n)⁻¹ ^ 2 * total) ?_
  refine Finset.sum_congr rfl ?_
  intro κ _
  change (∑ j, ‖star (MayerZeroFidelityTightness.productState s κ) ⬝ᵥ
    K j *ᵥ MayerZeroFidelityTightness.productState s κ‖ ^ 2) = _
  rw [MayerKnillInfidelityScalingCore.kraus_survival]

private theorem mayerProcessEq {n r : ℕ}
    (K : Fin r → Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ) :
    MayerSIC.processFidelity K = MayerZeroFidelityTightness.processFidelity K :=
  (MayerZeroFidelityTightness.process_trace K).symm

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn s hs
  have hu := MayerZeroFidelityTightness.result n hn s hs
  constructor
  · intro r K hTP
    rw [mayerZeroEq s K, mayerProcessEq K, mayerSupportEq K]
    exact hu.1 r K hTP
  · intro f hf hf1
    obtain ⟨r, K, hTP, hzero, hprocess⟩ := hu.2 f hf hf1
    exact ⟨r, K, hTP, (mayerZeroEq s K).trans hzero, (mayerProcessEq K).trans hprocess⟩

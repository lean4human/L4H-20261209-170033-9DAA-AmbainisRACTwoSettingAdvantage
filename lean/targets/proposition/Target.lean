import Mathlib

open scoped BigOperators Matrix

/-- The average success probability of a deterministic classical code. -/
noncomputable def ambainisRACDeterministicValue (n d : ℕ)
    (E : (Fin n → Fin d) → Fin d) (D : Fin d → Fin n → Fin d) : ℝ :=
  (1 / ((n : ℝ) * (d : ℝ) ^ n)) *
    ∑ x, ∑ j, if D (E x) j = x j then 1 else 0

/-- A finite shared-randomness mixture of deterministic classical codes. -/
structure AmbainisRACClassicalStrategy (n d : ℕ) where
  Λ : Type
  finite : Fintype Λ
  weight : Λ → ℝ
  nonneg : ∀ l, 0 ≤ weight l
  total : @Finset.sum Λ ℝ _ (@Finset.univ Λ finite) weight = 1
  encode : Λ → (Fin n → Fin d) → Fin d
  decode : Λ → Fin d → Fin n → Fin d

noncomputable def ambainisRACClassicalValue {n d : ℕ}
    (S : AmbainisRACClassicalStrategy n d) : ℝ :=
  @Finset.sum S.Λ ℝ _ (@Finset.univ S.Λ S.finite)
    (fun l => S.weight l * ambainisRACDeterministicValue n d (S.encode l) (S.decode l))

/-- The average Born-rule success probability with the two bases selected by the query. -/
noncomputable def ambainisRACQuantumValue (n d : ℕ) (ψ : (Fin n → Fin d) → Fin d → ℂ)
    (U : Fin 2 → Matrix (Fin d) (Fin d) ℂ) (s : Fin n → Fin 2) : ℝ :=
  (1 / ((n : ℝ) * (d : ℝ) ^ n)) *
    ∑ x, ∑ j, ‖star (fun k => U (s j) k (x j)) ⬝ᵥ ψ x‖ ^ 2

/-- Ambainis et al., arXiv:1510.03045v4, §5, p. 23. -/
def wishpool_target_prop : Prop :=
  ∀ n d : ℕ, 2 ≤ n → 2 ≤ d →
    ∃ (ψ : (Fin n → Fin d) → Fin d → ℂ)
      (U : Fin 2 → Matrix (Fin d) (Fin d) ℂ) (s : Fin n → Fin 2),
      (∀ x, star (ψ x) ⬝ᵥ ψ x = 1) ∧
      (∀ i, U i ∈ Matrix.unitaryGroup (Fin d) ℂ) ∧
      ∀ S : AmbainisRACClassicalStrategy n d,
        ambainisRACClassicalValue S < ambainisRACQuantumValue n d ψ U s

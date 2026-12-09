import Mathlib

-- Public proposal only. Source: https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/d61699cb29c060f30840d96268962a54b2298403/research/problems/goldbach/routes/threshold-reflection-coloring/tasks/L-goldbach-general-threshold-reflection-coloring.json
#check (∀ z : ℕ → ℝ,
  ∃ C : ℝ, 0 < C ∧ ∃ N₀ : ℕ, 4 ≤ N₀ ∧ ∀ n ≥ N₀, Even n →
    ∀ E : Finset ℕ, E ⊆ Finset.range (n + 1) →
      ∃ U : Finset ℕ, U ⊆ E ∧ (∀ p ∈ U, n - p ∉ U) ∧
        ∀ l u q r : ℕ, l ≤ u → u ≤ n → 0 < q → r < q →
          let P := (Finset.Icc l u).filter (fun p => p % q = r)
          let A := E ∩ P
          let err := |2 * ((U ∩ P).card : ℝ) - (A.card : ℝ)|
          err ≤ C * (n : ℝ) ^ (1 / 4 : ℝ) ∧
            ((∀ p ∈ E, Nat.Prime p) →
              let D := C * (n : ℝ) ^ (1 / 4 : ℝ) / Real.log (n : ℝ) ^ (1 / 8 : ℝ)
              ∀ t : ℝ, 0 ≤ t →
                let Aneg := A.filter (fun p => z p < 0 ∧ t ≤ |z p|)
                let Apos := A.filter (fun p => 0 ≤ z p ∧ t ≤ |z p|)
                |2 * ((U ∩ Aneg).card : ℝ) - (Aneg.card : ℝ)| ≤ D ∧
                  |2 * ((U ∩ Apos).card : ℝ) - (Apos.card : ℝ)| ≤ D) : Prop)

import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Probability.Combinatorics.BinomialRandomGraph.Defs

open Filter
open scoped BigOperators Classical Topology unitInterval

/-- The three quotients are defined and the Laplacian quotient is a stronger lower bound. -/
noncomputable def jadavSection6Question2Event : (n : ℕ) → Set (SimpleGraph (Fin n))
  | 0 => ∅
  | m + 1 => {G |
      let N : ℝ := (m + 1 : ℕ)
      let adjEig (i : Fin (m + 1)) :=
        (G.isHermitian_adjMatrix ℝ).eigenvalues₀ ((finCongr (Fintype.card_fin (m + 1))).symm i)
      let lapEig (i : Fin (m + 1)) :=
        (G.isHermitian_lapMatrix ℝ).eigenvalues₀ ((finCongr (Fintype.card_fin (m + 1))).symm i)
      let d : ℝ := 2 * (G.edgeFinset.card : ℝ) / N
      let sA : ℝ := ∑ i ∈ Finset.univ.filter (fun i => 0 < adjEig i), (adjEig i) ^ 2
      let sL : ℝ := ∑ i ∈ Finset.univ.filter (fun i => lapEig i < d), (d - lapEig i) ^ 2
      let dW := N - adjEig 0
      let dA := N - Real.sqrt sA
      let dL := N - Real.sqrt sL
      0 < dW ∧ 0 < dA ∧ 0 < dL ∧
        N / dW < N / dL ∧ N / dA < N / dL ∧ N / dL ≤ (G.cliqueNum : ℝ)}

/-- Jadav–Mallik–Pant–Singh, Section 6, Question 2, for every fixed interior probability. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℝ) (hp : 0 < p) (hq : p < 1),
    Tendsto (fun n : ℕ =>
      SimpleGraph.binomialRandom (Fin n) (⟨p, ⟨hp.le, hq.le⟩⟩ : I)
        (jadavSection6Question2Event n)) atTop (𝓝 1)

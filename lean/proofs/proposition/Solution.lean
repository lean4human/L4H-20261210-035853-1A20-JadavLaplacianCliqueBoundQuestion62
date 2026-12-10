-- trureturing-ref: 90db0774c2ff81e0f04fdc7a3ff21df9f81b99a7
import Target
import D5.S3.Combinatorics.SpectralGraph.JadavCliqueBounds.Section6Question2

open Filter MeasureTheory Matrix Jadav42427
open scoped Topology

theorem wishpool_solution : wishpool_target_prop := by
  intro p hp hq
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le
    (Jadav42427.section6_question2 p hp hq) tendsto_const_nhds ?_ ?_
  · intro n
    apply measure_mono
    cases n with
    | zero =>
        exact Set.empty_subset _
    | succ m =>
        intro G hG
        simp only [Jadav42427.section6Question2Event, Set.mem_setOf_eq,
          Jadav42427.adjEigs, Jadav42427.lapEigs, sortedEig_eq_eigenvalues₀] at hG
        simp only [jadavSection6Question2Event, Set.mem_setOf_eq]
        rcases hG with ⟨hW, hA, hL, hWA, hAL, hClique⟩
        exact ⟨hW, hA, hL, hWA.trans hAL, hAL, hClique.le⟩
  · intro n
    exact prob_le_one

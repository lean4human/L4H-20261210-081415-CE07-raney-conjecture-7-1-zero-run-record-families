-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Raney.ZeroRunFamilies

theorem wishpool_solution : wishpool_target_prop := by
  intro k r p hk hr hp hdiv
  obtain ⟨coefficients, positive, covers⟩ :=
    (TrureTuring.Raney.raney_zero_run_coefficient_families k r p hk hr hp hdiv).2
  refine ⟨coefficients, positive, ?_⟩
  intro first last hrun _hrecord
  apply covers first last
  simpa only [TrureTuring.Raney.IsMaximalDeltaInterval, Finset.mem_singleton,
    raneyIsZeroRun, raneyZeroRunNumber, TrureTuring.Raney.raneyNumber] using hrun

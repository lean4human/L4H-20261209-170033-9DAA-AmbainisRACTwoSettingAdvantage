-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Information.RandomAccessCodeTwoSettingAdvantage

open D5.S3.Quantum.Information.RandomAccessCodeTwoSettingAdvantage in
theorem wishpool_solution : wishpool_target_prop := by
  intro n d hn hd
  obtain ⟨ψ, U, s, hunit, hU, hbetter⟩ := result n d hn hd
  refine ⟨ψ, U, s, hunit, hU, ?_⟩
  intro S
  exact hbetter
    { Λ := S.Λ
      finite := S.finite
      weight := S.weight
      nonneg := S.nonneg
      total := S.total
      encode := S.encode
      decode := S.decode }

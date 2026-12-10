-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Contextuality.SteeringTemporalCompatibilityRefutation

open D5.S3.Quantum.Contextuality.SteeringTemporalCompatibilityRefutation (TemporalForward result)

private theorem songTemporalForward_of_upstream (R : SongTwoQubitOperator)
    (h : TemporalForward R) : songTemporalForward R := by
  obtain ⟨channel, hEquation⟩ := h
  refine ⟨channel.toCompletelyPositiveMap, channel.trace_preserving, ?_⟩
  funext p q
  exact congrArg (fun M : SongTwoQubitOperator => M p q) hEquation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply result
  intro R hDensity hSteering
  have hAtemporal := h R hDensity hSteering
  exact ⟨fun hForward => hAtemporal.1 (songTemporalForward_of_upstream R hForward),
    fun hReverse => hAtemporal.2 (songTemporalForward_of_upstream _ hReverse)⟩

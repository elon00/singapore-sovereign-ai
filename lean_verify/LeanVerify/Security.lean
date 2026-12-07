import LeanVerify.Invariants
namespace LeanVerify
theorem singapore_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : singapore_sovereign_aiExecute st n c sig = none := by
  simp [singapore_sovereign_aiExecute, hP]

theorem singapore_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    singapore_sovereign_aiExecute st n c false = none := by
  simp [singapore_sovereign_aiExecute]

theorem singapore_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : singapore_sovereign_aiExecute st n c sig = none := by
  unfold singapore_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify

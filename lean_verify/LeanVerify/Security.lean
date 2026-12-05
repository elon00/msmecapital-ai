import LeanVerify.Invariants
namespace LeanVerify
theorem msmecapital_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : msmecapital_aiExecute st n c sig = none := by
  simp [msmecapital_aiExecute, hP]

theorem msmecapital_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    msmecapital_aiExecute st n c false = none := by
  simp [msmecapital_aiExecute]

theorem msmecapital_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : msmecapital_aiExecute st n c sig = none := by
  unfold msmecapital_aiExecute
  rw [hSeen]
  simp
end LeanVerify

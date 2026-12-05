import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_gaming_state_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_gaming_state_aiMint st amt val = none := by
  simp [hashkey_gaming_state_aiMint, hLock]

theorem hashkey_gaming_state_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_gaming_state_aiUnitCostWei) : hashkey_gaming_state_aiMint st amt val = none := by
  unfold hashkey_gaming_state_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_gaming_state_ai_zero_owner_rejected (st : ContractState) :
    hashkey_gaming_state_aiAcceptOwner st 0 = none := by
  simp [hashkey_gaming_state_aiAcceptOwner]
end LeanVerify

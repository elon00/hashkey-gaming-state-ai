import LeanVerify.Correctness
namespace LeanVerify
def hashkey_gaming_state_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_gaming_state_aiMint hashkey_gaming_state_aiInit 2 (2 * hashkey_gaming_state_aiUnitCostWei)).isSome = true := by decide
example : hashkey_gaming_state_aiMint { hashkey_gaming_state_aiInit with locked := 2 } 1 hashkey_gaming_state_aiUnitCostWei = none := by decide
example : hashkey_gaming_state_aiAcceptOwner hashkey_gaming_state_aiInit 0 = none := by decide
end LeanVerify

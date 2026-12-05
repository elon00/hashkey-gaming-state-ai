-- Grounded in hashkey-gaming-state-ai (contracts/HKGAMEProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_gaming_state_aiUnitCostWei : Nat := 100000
def hashkey_gaming_state_aiMaxCap : Nat := 10000
def hashkey_gaming_state_aiDecimals : Nat := 9
inductive HashkeyGamingStateAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

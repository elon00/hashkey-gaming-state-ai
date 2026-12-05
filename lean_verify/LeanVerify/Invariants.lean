import LeanVerify.Transitions
namespace LeanVerify
def hashkey_gaming_state_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_gaming_state_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

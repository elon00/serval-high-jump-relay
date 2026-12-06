import LeanVerify.Transitions
namespace LeanVerify
def serval_high_jump_relaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= serval_high_jump_relayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

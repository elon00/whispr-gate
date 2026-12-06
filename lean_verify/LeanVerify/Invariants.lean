import LeanVerify.Transitions
namespace LeanVerify
def whispr_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= whispr_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

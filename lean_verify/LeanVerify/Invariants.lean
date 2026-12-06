import LeanVerify.Transitions
namespace LeanVerify
def sybilwall_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sybilwall_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

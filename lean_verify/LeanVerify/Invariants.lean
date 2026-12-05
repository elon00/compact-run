import LeanVerify.Transitions
namespace LeanVerify
def compact_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compact_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

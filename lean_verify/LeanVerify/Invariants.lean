import LeanVerify.Transitions
namespace LeanVerify
def escapex_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escapex_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

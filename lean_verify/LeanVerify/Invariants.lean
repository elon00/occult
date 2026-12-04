import LeanVerify.Transitions
namespace LeanVerify
def occultSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= occultMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def bohmian_mechanics_trackerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bohmian_mechanics_trackerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

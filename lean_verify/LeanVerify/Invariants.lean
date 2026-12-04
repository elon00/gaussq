import LeanVerify.Transitions
namespace LeanVerify
def gaussqSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gaussqMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

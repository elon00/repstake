import LeanVerify.Transitions
namespace LeanVerify
def repstakeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= repstakeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

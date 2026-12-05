import LeanVerify.Transitions
namespace LeanVerify
def tiaraSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tiaraMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

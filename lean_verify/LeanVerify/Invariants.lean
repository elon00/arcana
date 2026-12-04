import LeanVerify.Transitions
namespace LeanVerify
def arcanaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arcanaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

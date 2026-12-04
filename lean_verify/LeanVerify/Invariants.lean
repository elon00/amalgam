import LeanVerify.Transitions
namespace LeanVerify
def amalgamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= amalgamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

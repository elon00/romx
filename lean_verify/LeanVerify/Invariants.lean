import LeanVerify.Transitions
namespace LeanVerify
def romxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= romxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

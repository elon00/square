import LeanVerify.Transitions
namespace LeanVerify
def squareSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= squareMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

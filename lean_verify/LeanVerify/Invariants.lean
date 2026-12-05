import LeanVerify.Transitions
namespace LeanVerify
def peace_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= peace_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

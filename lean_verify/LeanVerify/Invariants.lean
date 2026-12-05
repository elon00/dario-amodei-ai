import LeanVerify.Transitions
namespace LeanVerify
def dario_amodei_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dario_amodei_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

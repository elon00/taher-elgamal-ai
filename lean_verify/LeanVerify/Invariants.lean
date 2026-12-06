import LeanVerify.Transitions
namespace LeanVerify
def taher_elgamal_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taher_elgamal_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

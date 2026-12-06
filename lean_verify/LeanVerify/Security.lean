import LeanVerify.Invariants
namespace LeanVerify
theorem taher_elgamal_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taher_elgamal_aiMint st amt val = none := by
  simp [taher_elgamal_aiMint, hLock]

theorem taher_elgamal_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taher_elgamal_aiUnitCostWei) : taher_elgamal_aiMint st amt val = none := by
  unfold taher_elgamal_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem taher_elgamal_ai_zero_owner_rejected (st : ContractState) :
    taher_elgamal_aiAcceptOwner st 0 = none := by
  simp [taher_elgamal_aiAcceptOwner]
end LeanVerify

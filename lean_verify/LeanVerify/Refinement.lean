import LeanVerify.Correctness
namespace LeanVerify
def taher_elgamal_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taher_elgamal_aiMint taher_elgamal_aiInit 2 (2 * taher_elgamal_aiUnitCostWei)).isSome = true := by decide
example : taher_elgamal_aiMint { taher_elgamal_aiInit with locked := 2 } 1 taher_elgamal_aiUnitCostWei = none := by decide
example : taher_elgamal_aiAcceptOwner taher_elgamal_aiInit 0 = none := by decide
end LeanVerify

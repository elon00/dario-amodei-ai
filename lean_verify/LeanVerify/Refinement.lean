import LeanVerify.Correctness
namespace LeanVerify
def dario_amodei_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dario_amodei_aiMint dario_amodei_aiInit 2 (2 * dario_amodei_aiUnitCostWei)).isSome = true := by decide
example : dario_amodei_aiMint { dario_amodei_aiInit with locked := 2 } 1 dario_amodei_aiUnitCostWei = none := by decide
example : dario_amodei_aiAcceptOwner dario_amodei_aiInit 0 = none := by decide
end LeanVerify

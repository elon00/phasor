import LeanVerify.Correctness
namespace LeanVerify
def phasorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (phasorMint phasorInit 2 (2 * phasorUnitCostWei)).isSome = true := by decide
example : phasorMint { phasorInit with locked := 2 } 1 phasorUnitCostWei = none := by decide
example : phasorAcceptOwner phasorInit 0 = none := by decide
end LeanVerify

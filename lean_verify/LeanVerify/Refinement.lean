import LeanVerify.Correctness
namespace LeanVerify
def bohmian_mechanics_trackerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bohmian_mechanics_trackerMint bohmian_mechanics_trackerInit 2 (2 * bohmian_mechanics_trackerUnitCostWei)).isSome = true := by decide
example : bohmian_mechanics_trackerMint { bohmian_mechanics_trackerInit with locked := 2 } 1 bohmian_mechanics_trackerUnitCostWei = none := by decide
example : bohmian_mechanics_trackerAcceptOwner bohmian_mechanics_trackerInit 0 = none := by decide
end LeanVerify

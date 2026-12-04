import LeanVerify.Correctness
namespace LeanVerify
def genomInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (genomMint genomInit 2 (2 * genomUnitCostWei)).isSome = true := by decide
example : genomMint { genomInit with locked := 2 } 1 genomUnitCostWei = none := by decide
example : genomAcceptOwner genomInit 0 = none := by decide
end LeanVerify

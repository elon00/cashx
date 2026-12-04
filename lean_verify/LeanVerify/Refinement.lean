import LeanVerify.Correctness
namespace LeanVerify
def cashxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cashxMint cashxInit 2 (2 * cashxUnitCostWei)).isSome = true := by decide
example : cashxMint { cashxInit with locked := 2 } 1 cashxUnitCostWei = none := by decide
example : cashxAcceptOwner cashxInit 0 = none := by decide
end LeanVerify

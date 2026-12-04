import LeanVerify.Correctness
namespace LeanVerify
def arcanaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (arcanaMint arcanaInit 2 (2 * arcanaUnitCostWei)).isSome = true := by decide
example : arcanaMint { arcanaInit with locked := 2 } 1 arcanaUnitCostWei = none := by decide
example : arcanaAcceptOwner arcanaInit 0 = none := by decide
end LeanVerify

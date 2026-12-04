import LeanVerify.Correctness
namespace LeanVerify
def repstakeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (repstakeMint repstakeInit 2 (2 * repstakeUnitCostWei)).isSome = true := by decide
example : repstakeMint { repstakeInit with locked := 2 } 1 repstakeUnitCostWei = none := by decide
example : repstakeAcceptOwner repstakeInit 0 = none := by decide
end LeanVerify

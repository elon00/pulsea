import LeanVerify.Correctness
namespace LeanVerify
def pulseaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pulseaMint pulseaInit 2 (2 * pulseaUnitCostWei)).isSome = true := by decide
example : pulseaMint { pulseaInit with locked := 2 } 1 pulseaUnitCostWei = none := by decide
example : pulseaAcceptOwner pulseaInit 0 = none := by decide
end LeanVerify

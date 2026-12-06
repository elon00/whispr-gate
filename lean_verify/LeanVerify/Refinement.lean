import LeanVerify.Correctness
namespace LeanVerify
def whispr_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (whispr_gateMint whispr_gateInit 2 (2 * whispr_gateUnitCostWei)).isSome = true := by decide
example : whispr_gateMint { whispr_gateInit with locked := 2 } 1 whispr_gateUnitCostWei = none := by decide
example : whispr_gateAcceptOwner whispr_gateInit 0 = none := by decide
end LeanVerify

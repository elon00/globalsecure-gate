import LeanVerify.Correctness
namespace LeanVerify
def globalsecure_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (globalsecure_gateMint globalsecure_gateInit 2 (2 * globalsecure_gateUnitCostWei)).isSome = true := by decide
example : globalsecure_gateMint { globalsecure_gateInit with locked := 2 } 1 globalsecure_gateUnitCostWei = none := by decide
example : globalsecure_gateAcceptOwner globalsecure_gateInit 0 = none := by decide
end LeanVerify

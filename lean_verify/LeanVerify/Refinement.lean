import LeanVerify.Correctness
namespace LeanVerify
def custodixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (custodixMint custodixInit 2 (2 * custodixUnitCostWei)).isSome = true := by decide
example : custodixMint { custodixInit with locked := 2 } 1 custodixUnitCostWei = none := by decide
example : custodixAcceptOwner custodixInit 0 = none := by decide
end LeanVerify

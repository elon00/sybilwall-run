import LeanVerify.Correctness
namespace LeanVerify
def sybilwall_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sybilwall_runMint sybilwall_runInit 2 (2 * sybilwall_runUnitCostWei)).isSome = true := by decide
example : sybilwall_runMint { sybilwall_runInit with locked := 2 } 1 sybilwall_runUnitCostWei = none := by decide
example : sybilwall_runAcceptOwner sybilwall_runInit 0 = none := by decide
end LeanVerify

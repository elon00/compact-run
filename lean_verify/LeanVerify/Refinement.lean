import LeanVerify.Correctness
namespace LeanVerify
def compact_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compact_runMint compact_runInit 2 (2 * compact_runUnitCostWei)).isSome = true := by decide
example : compact_runMint { compact_runInit with locked := 2 } 1 compact_runUnitCostWei = none := by decide
example : compact_runAcceptOwner compact_runInit 0 = none := by decide
end LeanVerify

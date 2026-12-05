import LeanVerify.Correctness
namespace LeanVerify
def escapex_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escapex_runMint escapex_runInit 2 (2 * escapex_runUnitCostWei)).isSome = true := by decide
example : escapex_runMint { escapex_runInit with locked := 2 } 1 escapex_runUnitCostWei = none := by decide
example : escapex_runAcceptOwner escapex_runInit 0 = none := by decide
end LeanVerify

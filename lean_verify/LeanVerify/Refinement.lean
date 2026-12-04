import LeanVerify.Correctness
namespace LeanVerify
def sagaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sagaxMint sagaxInit 2 (2 * sagaxUnitCostWei)).isSome = true := by decide
example : sagaxMint { sagaxInit with locked := 2 } 1 sagaxUnitCostWei = none := by decide
example : sagaxAcceptOwner sagaxInit 0 = none := by decide
end LeanVerify

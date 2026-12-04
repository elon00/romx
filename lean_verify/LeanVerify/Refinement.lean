import LeanVerify.Correctness
namespace LeanVerify
def romxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (romxMint romxInit 2 (2 * romxUnitCostWei)).isSome = true := by decide
example : romxMint { romxInit with locked := 2 } 1 romxUnitCostWei = none := by decide
example : romxAcceptOwner romxInit 0 = none := by decide
end LeanVerify

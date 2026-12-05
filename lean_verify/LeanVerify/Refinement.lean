import LeanVerify.Correctness
namespace LeanVerify
def peace_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (peace_aiMint peace_aiInit 2 (2 * peace_aiUnitCostWei)).isSome = true := by decide
example : peace_aiMint { peace_aiInit with locked := 2 } 1 peace_aiUnitCostWei = none := by decide
example : peace_aiAcceptOwner peace_aiInit 0 = none := by decide
end LeanVerify

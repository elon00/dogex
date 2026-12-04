import LeanVerify.Correctness
namespace LeanVerify
def dogexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dogexMint dogexInit 2 (2 * dogexUnitCostWei)).isSome = true := by decide
example : dogexMint { dogexInit with locked := 2 } 1 dogexUnitCostWei = none := by decide
example : dogexAcceptOwner dogexInit 0 = none := by decide
end LeanVerify

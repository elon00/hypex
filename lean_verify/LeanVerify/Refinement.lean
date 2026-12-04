import LeanVerify.Correctness
namespace LeanVerify
def hypexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hypexMint hypexInit 2 (2 * hypexUnitCostWei)).isSome = true := by decide
example : hypexMint { hypexInit with locked := 2 } 1 hypexUnitCostWei = none := by decide
example : hypexAcceptOwner hypexInit 0 = none := by decide
end LeanVerify

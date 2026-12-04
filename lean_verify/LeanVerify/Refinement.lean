import LeanVerify.Correctness
namespace LeanVerify
def squareInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (squareMint squareInit 2 (2 * squareUnitCostWei)).isSome = true := by decide
example : squareMint { squareInit with locked := 2 } 1 squareUnitCostWei = none := by decide
example : squareAcceptOwner squareInit 0 = none := by decide
end LeanVerify

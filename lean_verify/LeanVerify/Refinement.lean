import LeanVerify.Correctness
namespace LeanVerify
def gaussqInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gaussqMint gaussqInit 2 (2 * gaussqUnitCostWei)).isSome = true := by decide
example : gaussqMint { gaussqInit with locked := 2 } 1 gaussqUnitCostWei = none := by decide
example : gaussqAcceptOwner gaussqInit 0 = none := by decide
end LeanVerify

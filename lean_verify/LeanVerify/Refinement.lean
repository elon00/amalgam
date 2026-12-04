import LeanVerify.Correctness
namespace LeanVerify
def amalgamInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (amalgamMint amalgamInit 2 (2 * amalgamUnitCostWei)).isSome = true := by decide
example : amalgamMint { amalgamInit with locked := 2 } 1 amalgamUnitCostWei = none := by decide
example : amalgamAcceptOwner amalgamInit 0 = none := by decide
end LeanVerify

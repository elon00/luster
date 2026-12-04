import LeanVerify.Correctness
namespace LeanVerify
def lusterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lusterMint lusterInit 2 (2 * lusterUnitCostWei)).isSome = true := by decide
example : lusterMint { lusterInit with locked := 2 } 1 lusterUnitCostWei = none := by decide
example : lusterAcceptOwner lusterInit 0 = none := by decide
end LeanVerify

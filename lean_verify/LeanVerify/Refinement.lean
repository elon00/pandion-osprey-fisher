import LeanVerify.Correctness
namespace LeanVerify
def pandion_osprey_fisherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pandion_osprey_fisherMint pandion_osprey_fisherInit 2 (2 * pandion_osprey_fisherUnitCostWei)).isSome = true := by decide
example : pandion_osprey_fisherMint { pandion_osprey_fisherInit with locked := 2 } 1 pandion_osprey_fisherUnitCostWei = none := by decide
example : pandion_osprey_fisherAcceptOwner pandion_osprey_fisherInit 0 = none := by decide
end LeanVerify

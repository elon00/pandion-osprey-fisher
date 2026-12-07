import LeanVerify.Invariants
namespace LeanVerify
theorem pandion_osprey_fisher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pandion_osprey_fisherMint st amt val = none := by
  simp [pandion_osprey_fisherMint, hLock]

theorem pandion_osprey_fisher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pandion_osprey_fisherUnitCostWei) : pandion_osprey_fisherMint st amt val = none := by
  unfold pandion_osprey_fisherMint
  simp [Nat.not_le_of_lt hUnder]

theorem pandion_osprey_fisher_zero_owner_rejected (st : ContractState) :
    pandion_osprey_fisherAcceptOwner st 0 = none := by
  simp [pandion_osprey_fisherAcceptOwner]
end LeanVerify

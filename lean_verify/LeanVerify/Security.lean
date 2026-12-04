import LeanVerify.Invariants
namespace LeanVerify
theorem luster_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lusterMint st amt val = none := by
  simp [lusterMint, hLock]

theorem luster_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lusterUnitCostWei) : lusterMint st amt val = none := by
  unfold lusterMint
  simp [Nat.not_le_of_lt hUnder]

theorem luster_zero_owner_rejected (st : ContractState) :
    lusterAcceptOwner st 0 = none := by
  simp [lusterAcceptOwner]
end LeanVerify

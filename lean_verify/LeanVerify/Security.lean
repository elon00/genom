import LeanVerify.Invariants
namespace LeanVerify
theorem genom_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : genomMint st amt val = none := by
  simp [genomMint, hLock]

theorem genom_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * genomUnitCostWei) : genomMint st amt val = none := by
  unfold genomMint
  simp [Nat.not_le_of_lt hUnder]

theorem genom_zero_owner_rejected (st : ContractState) :
    genomAcceptOwner st 0 = none := by
  simp [genomAcceptOwner]
end LeanVerify

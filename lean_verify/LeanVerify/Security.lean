import LeanVerify.Invariants
namespace LeanVerify
theorem bohmian_mechanics_tracker_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bohmian_mechanics_trackerMint st amt val = none := by
  simp [bohmian_mechanics_trackerMint, hLock]

theorem bohmian_mechanics_tracker_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bohmian_mechanics_trackerUnitCostWei) : bohmian_mechanics_trackerMint st amt val = none := by
  unfold bohmian_mechanics_trackerMint
  simp [Nat.not_le_of_lt hUnder]

theorem bohmian_mechanics_tracker_zero_owner_rejected (st : ContractState) :
    bohmian_mechanics_trackerAcceptOwner st 0 = none := by
  simp [bohmian_mechanics_trackerAcceptOwner]
end LeanVerify

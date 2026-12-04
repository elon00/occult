import LeanVerify.Invariants
namespace LeanVerify
theorem occult_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : occultMint st amt val = none := by
  simp [occultMint, hLock]

theorem occult_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * occultUnitCostWei) : occultMint st amt val = none := by
  unfold occultMint
  simp [Nat.not_le_of_lt hUnder]

theorem occult_zero_owner_rejected (st : ContractState) :
    occultAcceptOwner st 0 = none := by
  simp [occultAcceptOwner]
end LeanVerify

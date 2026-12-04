import LeanVerify.Invariants
namespace LeanVerify
theorem tiara_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tiaraMint st amt val = none := by
  simp [tiaraMint, hLock]

theorem tiara_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tiaraUnitCostWei) : tiaraMint st amt val = none := by
  unfold tiaraMint
  simp [Nat.not_le_of_lt hUnder]

theorem tiara_zero_owner_rejected (st : ContractState) :
    tiaraAcceptOwner st 0 = none := by
  simp [tiaraAcceptOwner]
end LeanVerify

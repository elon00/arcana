import LeanVerify.Invariants
namespace LeanVerify
theorem arcana_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arcanaMint st amt val = none := by
  simp [arcanaMint, hLock]

theorem arcana_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arcanaUnitCostWei) : arcanaMint st amt val = none := by
  unfold arcanaMint
  simp [Nat.not_le_of_lt hUnder]

theorem arcana_zero_owner_rejected (st : ContractState) :
    arcanaAcceptOwner st 0 = none := by
  simp [arcanaAcceptOwner]
end LeanVerify

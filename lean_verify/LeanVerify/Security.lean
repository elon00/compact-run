import LeanVerify.Invariants
namespace LeanVerify
theorem compact_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compact_runMint st amt val = none := by
  simp [compact_runMint, hLock]

theorem compact_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compact_runUnitCostWei) : compact_runMint st amt val = none := by
  unfold compact_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem compact_run_zero_owner_rejected (st : ContractState) :
    compact_runAcceptOwner st 0 = none := by
  simp [compact_runAcceptOwner]
end LeanVerify

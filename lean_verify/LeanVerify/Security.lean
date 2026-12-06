import LeanVerify.Invariants
namespace LeanVerify
theorem sybilwall_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sybilwall_runMint st amt val = none := by
  simp [sybilwall_runMint, hLock]

theorem sybilwall_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sybilwall_runUnitCostWei) : sybilwall_runMint st amt val = none := by
  unfold sybilwall_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem sybilwall_run_zero_owner_rejected (st : ContractState) :
    sybilwall_runAcceptOwner st 0 = none := by
  simp [sybilwall_runAcceptOwner]
end LeanVerify

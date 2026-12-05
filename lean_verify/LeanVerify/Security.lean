import LeanVerify.Invariants
namespace LeanVerify
theorem augurx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : augurx_runMint st amt val = none := by
  simp [augurx_runMint, hLock]

theorem augurx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * augurx_runUnitCostWei) : augurx_runMint st amt val = none := by
  unfold augurx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem augurx_run_zero_owner_rejected (st : ContractState) :
    augurx_runAcceptOwner st 0 = none := by
  simp [augurx_runAcceptOwner]
end LeanVerify

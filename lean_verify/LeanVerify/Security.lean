import LeanVerify.Invariants
namespace LeanVerify
theorem escapex_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escapex_runMint st amt val = none := by
  simp [escapex_runMint, hLock]

theorem escapex_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escapex_runUnitCostWei) : escapex_runMint st amt val = none := by
  unfold escapex_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem escapex_run_zero_owner_rejected (st : ContractState) :
    escapex_runAcceptOwner st 0 = none := by
  simp [escapex_runAcceptOwner]
end LeanVerify

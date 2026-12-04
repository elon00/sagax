import LeanVerify.Invariants
namespace LeanVerify
theorem sagax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sagaxMint st amt val = none := by
  simp [sagaxMint, hLock]

theorem sagax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sagaxUnitCostWei) : sagaxMint st amt val = none := by
  unfold sagaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem sagax_zero_owner_rejected (st : ContractState) :
    sagaxAcceptOwner st 0 = none := by
  simp [sagaxAcceptOwner]
end LeanVerify

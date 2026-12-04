import LeanVerify.Invariants
namespace LeanVerify
theorem romx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : romxMint st amt val = none := by
  simp [romxMint, hLock]

theorem romx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * romxUnitCostWei) : romxMint st amt val = none := by
  unfold romxMint
  simp [Nat.not_le_of_lt hUnder]

theorem romx_zero_owner_rejected (st : ContractState) :
    romxAcceptOwner st 0 = none := by
  simp [romxAcceptOwner]
end LeanVerify

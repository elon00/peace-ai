import LeanVerify.Invariants
namespace LeanVerify
theorem peace_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : peace_aiMint st amt val = none := by
  simp [peace_aiMint, hLock]

theorem peace_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * peace_aiUnitCostWei) : peace_aiMint st amt val = none := by
  unfold peace_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem peace_ai_zero_owner_rejected (st : ContractState) :
    peace_aiAcceptOwner st 0 = none := by
  simp [peace_aiAcceptOwner]
end LeanVerify

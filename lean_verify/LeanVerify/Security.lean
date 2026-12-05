import LeanVerify.Invariants
namespace LeanVerify
theorem dario_amodei_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dario_amodei_aiMint st amt val = none := by
  simp [dario_amodei_aiMint, hLock]

theorem dario_amodei_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dario_amodei_aiUnitCostWei) : dario_amodei_aiMint st amt val = none := by
  unfold dario_amodei_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem dario_amodei_ai_zero_owner_rejected (st : ContractState) :
    dario_amodei_aiAcceptOwner st 0 = none := by
  simp [dario_amodei_aiAcceptOwner]
end LeanVerify

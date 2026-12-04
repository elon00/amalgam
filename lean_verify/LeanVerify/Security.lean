import LeanVerify.Invariants
namespace LeanVerify
theorem amalgam_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : amalgamMint st amt val = none := by
  simp [amalgamMint, hLock]

theorem amalgam_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * amalgamUnitCostWei) : amalgamMint st amt val = none := by
  unfold amalgamMint
  simp [Nat.not_le_of_lt hUnder]

theorem amalgam_zero_owner_rejected (st : ContractState) :
    amalgamAcceptOwner st 0 = none := by
  simp [amalgamAcceptOwner]
end LeanVerify

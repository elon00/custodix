import LeanVerify.Invariants
namespace LeanVerify
theorem custodix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : custodixMint st amt val = none := by
  simp [custodixMint, hLock]

theorem custodix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * custodixUnitCostWei) : custodixMint st amt val = none := by
  unfold custodixMint
  simp [Nat.not_le_of_lt hUnder]

theorem custodix_zero_owner_rejected (st : ContractState) :
    custodixAcceptOwner st 0 = none := by
  simp [custodixAcceptOwner]
end LeanVerify

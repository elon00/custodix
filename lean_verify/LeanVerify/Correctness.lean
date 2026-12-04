import LeanVerify.Security
namespace LeanVerify
theorem custodix_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : custodixMint st amt val = some st') :
    st'.totalSupply <= custodixMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold custodixMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem custodix_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : custodixMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold custodixMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

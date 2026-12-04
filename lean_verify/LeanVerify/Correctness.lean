import LeanVerify.Security
namespace LeanVerify
theorem arcana_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : arcanaMint st amt val = some st') :
    st'.totalSupply <= arcanaMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold arcanaMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem arcana_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : arcanaMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold arcanaMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

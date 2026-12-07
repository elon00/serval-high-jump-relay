import LeanVerify.Security
namespace LeanVerify
theorem serval_high_jump_relay_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : serval_high_jump_relayMint st amt val = some st') :
    st'.totalSupply <= serval_high_jump_relayMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold serval_high_jump_relayMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem serval_high_jump_relay_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : serval_high_jump_relayMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold serval_high_jump_relayMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

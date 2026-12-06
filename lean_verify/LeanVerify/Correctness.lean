import LeanVerify.Security
namespace LeanVerify
theorem lynx_optics_indexer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : lynx_optics_indexerMint st amt val = some st') :
    st'.totalSupply <= lynx_optics_indexerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold lynx_optics_indexerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem lynx_optics_indexer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : lynx_optics_indexerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold lynx_optics_indexerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

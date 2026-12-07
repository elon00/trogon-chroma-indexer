import LeanVerify.Security
namespace LeanVerify
theorem trogon_chroma_indexer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : trogon_chroma_indexerMint st amt val = some st') :
    st'.totalSupply <= trogon_chroma_indexerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold trogon_chroma_indexerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem trogon_chroma_indexer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : trogon_chroma_indexerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold trogon_chroma_indexerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

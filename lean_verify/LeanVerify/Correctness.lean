import LeanVerify.Security
namespace LeanVerify
theorem pandion_osprey_fisher_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pandion_osprey_fisherMint st amt val = some st') :
    st'.totalSupply <= pandion_osprey_fisherMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pandion_osprey_fisherMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pandion_osprey_fisher_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pandion_osprey_fisherMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pandion_osprey_fisherMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

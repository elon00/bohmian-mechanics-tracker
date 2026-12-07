import LeanVerify.Security
namespace LeanVerify
theorem bohmian_mechanics_tracker_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bohmian_mechanics_trackerMint st amt val = some st') :
    st'.totalSupply <= bohmian_mechanics_trackerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bohmian_mechanics_trackerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bohmian_mechanics_tracker_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bohmian_mechanics_trackerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bohmian_mechanics_trackerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

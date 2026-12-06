import LeanVerify.Security
namespace LeanVerify
theorem narwhal_tusk_sequencer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : narwhal_tusk_sequencerMint st amt val = some st') :
    st'.totalSupply <= narwhal_tusk_sequencerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold narwhal_tusk_sequencerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem narwhal_tusk_sequencer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : narwhal_tusk_sequencerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold narwhal_tusk_sequencerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

import LeanVerify.Security
namespace LeanVerify
theorem globalsecure_gate_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : globalsecure_gateMint st amt val = some st') :
    st'.totalSupply <= globalsecure_gateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold globalsecure_gateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem globalsecure_gate_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : globalsecure_gateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold globalsecure_gateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

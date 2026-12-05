import LeanVerify.Invariants
namespace LeanVerify
theorem globalsecure_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : globalsecure_gateMint st amt val = none := by
  simp [globalsecure_gateMint, hLock]

theorem globalsecure_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * globalsecure_gateUnitCostWei) : globalsecure_gateMint st amt val = none := by
  unfold globalsecure_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem globalsecure_gate_zero_owner_rejected (st : ContractState) :
    globalsecure_gateAcceptOwner st 0 = none := by
  simp [globalsecure_gateAcceptOwner]
end LeanVerify

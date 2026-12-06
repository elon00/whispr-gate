import LeanVerify.Invariants
namespace LeanVerify
theorem whispr_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : whispr_gateMint st amt val = none := by
  simp [whispr_gateMint, hLock]

theorem whispr_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * whispr_gateUnitCostWei) : whispr_gateMint st amt val = none := by
  unfold whispr_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem whispr_gate_zero_owner_rejected (st : ContractState) :
    whispr_gateAcceptOwner st 0 = none := by
  simp [whispr_gateAcceptOwner]
end LeanVerify

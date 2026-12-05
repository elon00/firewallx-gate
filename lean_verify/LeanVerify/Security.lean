import LeanVerify.Invariants
namespace LeanVerify
theorem firewallx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : firewallx_gateMint st amt val = none := by
  simp [firewallx_gateMint, hLock]

theorem firewallx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * firewallx_gateUnitCostWei) : firewallx_gateMint st amt val = none := by
  unfold firewallx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem firewallx_gate_zero_owner_rejected (st : ContractState) :
    firewallx_gateAcceptOwner st 0 = none := by
  simp [firewallx_gateAcceptOwner]
end LeanVerify

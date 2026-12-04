import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_rwa_t_bills_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_rwa_t_bills_protocolMint st amt val = none := by
  simp [qmoosa_rwa_t_bills_protocolMint, hLock]

theorem qmoosa_rwa_t_bills_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_rwa_t_bills_protocolUnitCostWei) : qmoosa_rwa_t_bills_protocolMint st amt val = none := by
  unfold qmoosa_rwa_t_bills_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_rwa_t_bills_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_rwa_t_bills_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_rwa_t_bills_protocolAcceptOwner]
end LeanVerify

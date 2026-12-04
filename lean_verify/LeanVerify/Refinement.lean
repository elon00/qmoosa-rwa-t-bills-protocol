import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_rwa_t_bills_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_rwa_t_bills_protocolMint qmoosa_rwa_t_bills_protocolInit 2 (2 * qmoosa_rwa_t_bills_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_rwa_t_bills_protocolMint { qmoosa_rwa_t_bills_protocolInit with locked := 2 } 1 qmoosa_rwa_t_bills_protocolUnitCostWei = none := by decide
example : qmoosa_rwa_t_bills_protocolAcceptOwner qmoosa_rwa_t_bills_protocolInit 0 = none := by decide
end LeanVerify

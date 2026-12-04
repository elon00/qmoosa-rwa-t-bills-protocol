-- Grounded in qmoosa-rwa-t-bills-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_rwa_t_bills_protocolUnitCostWei : Nat := 100000
def qmoosa_rwa_t_bills_protocolMaxCap : Nat := 10000
def qmoosa_rwa_t_bills_protocolDecimals : Nat := 18
inductive QmoosaRwaTBillsProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

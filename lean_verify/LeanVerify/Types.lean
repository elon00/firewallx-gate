-- Grounded in firewallx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def firewallx_gateUnitCostWei : Nat := 100000
def firewallx_gateMaxCap : Nat := 10000
def firewallx_gateDecimals : Nat := 18
inductive FirewallxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

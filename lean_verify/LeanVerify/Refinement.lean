import LeanVerify.Correctness
namespace LeanVerify
def firewallx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (firewallx_gateMint firewallx_gateInit 2 (2 * firewallx_gateUnitCostWei)).isSome = true := by decide
example : firewallx_gateMint { firewallx_gateInit with locked := 2 } 1 firewallx_gateUnitCostWei = none := by decide
example : firewallx_gateAcceptOwner firewallx_gateInit 0 = none := by decide
end LeanVerify

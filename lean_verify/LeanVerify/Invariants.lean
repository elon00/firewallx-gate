import LeanVerify.Transitions
namespace LeanVerify
def firewallx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= firewallx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

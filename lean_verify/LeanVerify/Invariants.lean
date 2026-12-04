import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_rwa_t_bills_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_rwa_t_bills_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

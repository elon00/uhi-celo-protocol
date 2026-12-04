import LeanVerify.Transitions
namespace LeanVerify
def uhi_celo_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= uhi_celo_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

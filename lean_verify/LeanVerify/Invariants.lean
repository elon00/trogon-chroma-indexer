import LeanVerify.Transitions
namespace LeanVerify
def trogon_chroma_indexerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= trogon_chroma_indexerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

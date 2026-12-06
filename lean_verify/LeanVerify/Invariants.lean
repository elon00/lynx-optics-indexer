import LeanVerify.Transitions
namespace LeanVerify
def lynx_optics_indexerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lynx_optics_indexerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def globalsecure_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= globalsecure_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

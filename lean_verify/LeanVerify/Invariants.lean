import LeanVerify.Transitions
namespace LeanVerify
def cashxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cashxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

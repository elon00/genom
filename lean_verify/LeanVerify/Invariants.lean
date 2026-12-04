import LeanVerify.Transitions
namespace LeanVerify
def genomSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= genomMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

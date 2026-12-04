import LeanVerify.Transitions
namespace LeanVerify
def bitbridSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bitbridMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

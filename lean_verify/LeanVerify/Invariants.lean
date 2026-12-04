import LeanVerify.Transitions
namespace LeanVerify
def lusterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lusterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

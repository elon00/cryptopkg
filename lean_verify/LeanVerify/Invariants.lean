import LeanVerify.Transitions
namespace LeanVerify
def cryptopkgSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cryptopkgMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

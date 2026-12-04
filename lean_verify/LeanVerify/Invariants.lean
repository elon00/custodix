import LeanVerify.Transitions
namespace LeanVerify
def custodixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= custodixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

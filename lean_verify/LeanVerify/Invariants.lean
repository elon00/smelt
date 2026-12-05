import LeanVerify.Transitions
namespace LeanVerify
def smeltSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= smeltMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

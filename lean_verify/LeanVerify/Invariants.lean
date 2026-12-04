import LeanVerify.Transitions
namespace LeanVerify
def dogexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dogexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

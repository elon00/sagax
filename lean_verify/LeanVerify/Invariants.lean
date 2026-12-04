import LeanVerify.Transitions
namespace LeanVerify
def sagaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sagaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def hypexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hypexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

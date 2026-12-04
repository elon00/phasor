import LeanVerify.Transitions
namespace LeanVerify
def phasorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= phasorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def pulseaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pulseaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

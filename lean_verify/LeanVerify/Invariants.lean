import LeanVerify.Transitions
namespace LeanVerify
def augurx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= augurx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def narwhal_tusk_sequencerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= narwhal_tusk_sequencerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

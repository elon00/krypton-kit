import LeanVerify.Transitions
namespace LeanVerify
def krypton_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= krypton_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

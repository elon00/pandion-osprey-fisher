import LeanVerify.Transitions
namespace LeanVerify
def pandion_osprey_fisherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pandion_osprey_fisherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

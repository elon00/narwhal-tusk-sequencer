import LeanVerify.State
namespace LeanVerify
def narwhal_tusk_sequencerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * narwhal_tusk_sequencerUnitCostWei then none
  else if st.totalSupply + amount > narwhal_tusk_sequencerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def narwhal_tusk_sequencerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify

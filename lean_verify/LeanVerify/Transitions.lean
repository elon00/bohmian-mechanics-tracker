import LeanVerify.State
namespace LeanVerify
def bohmian_mechanics_trackerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * bohmian_mechanics_trackerUnitCostWei then none
  else if st.totalSupply + amount > bohmian_mechanics_trackerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def bohmian_mechanics_trackerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify

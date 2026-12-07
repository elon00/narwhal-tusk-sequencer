import LeanVerify.Correctness
namespace LeanVerify
def narwhal_tusk_sequencerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (narwhal_tusk_sequencerMint narwhal_tusk_sequencerInit 2 (2 * narwhal_tusk_sequencerUnitCostWei)).isSome = true := by decide
example : narwhal_tusk_sequencerMint { narwhal_tusk_sequencerInit with locked := 2 } 1 narwhal_tusk_sequencerUnitCostWei = none := by decide
example : narwhal_tusk_sequencerAcceptOwner narwhal_tusk_sequencerInit 0 = none := by decide
end LeanVerify

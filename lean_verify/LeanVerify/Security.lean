import LeanVerify.Invariants
namespace LeanVerify
theorem narwhal_tusk_sequencer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : narwhal_tusk_sequencerMint st amt val = none := by
  simp [narwhal_tusk_sequencerMint, hLock]

theorem narwhal_tusk_sequencer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * narwhal_tusk_sequencerUnitCostWei) : narwhal_tusk_sequencerMint st amt val = none := by
  unfold narwhal_tusk_sequencerMint
  simp [Nat.not_le_of_lt hUnder]

theorem narwhal_tusk_sequencer_zero_owner_rejected (st : ContractState) :
    narwhal_tusk_sequencerAcceptOwner st 0 = none := by
  simp [narwhal_tusk_sequencerAcceptOwner]
end LeanVerify

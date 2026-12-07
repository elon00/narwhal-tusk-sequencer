-- Grounded in narwhal-tusk-sequencer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def narwhal_tusk_sequencerUnitCostWei : Nat := 100000
def narwhal_tusk_sequencerMaxCap : Nat := 10000
def narwhal_tusk_sequencerDecimals : Nat := 18
inductive NarwhalTuskSequencerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

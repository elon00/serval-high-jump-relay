-- Grounded in serval-high-jump-relay (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def serval_high_jump_relayUnitCostWei : Nat := 100000
def serval_high_jump_relayMaxCap : Nat := 10000
def serval_high_jump_relayDecimals : Nat := 18
inductive ServalHighJumpRelayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

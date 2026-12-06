import LeanVerify.Correctness
namespace LeanVerify
def serval_high_jump_relayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (serval_high_jump_relayMint serval_high_jump_relayInit 2 (2 * serval_high_jump_relayUnitCostWei)).isSome = true := by decide
example : serval_high_jump_relayMint { serval_high_jump_relayInit with locked := 2 } 1 serval_high_jump_relayUnitCostWei = none := by decide
example : serval_high_jump_relayAcceptOwner serval_high_jump_relayInit 0 = none := by decide
end LeanVerify

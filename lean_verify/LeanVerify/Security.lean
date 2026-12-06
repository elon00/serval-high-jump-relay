import LeanVerify.Invariants
namespace LeanVerify
theorem serval_high_jump_relay_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : serval_high_jump_relayMint st amt val = none := by
  simp [serval_high_jump_relayMint, hLock]

theorem serval_high_jump_relay_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * serval_high_jump_relayUnitCostWei) : serval_high_jump_relayMint st amt val = none := by
  unfold serval_high_jump_relayMint
  simp [Nat.not_le_of_lt hUnder]

theorem serval_high_jump_relay_zero_owner_rejected (st : ContractState) :
    serval_high_jump_relayAcceptOwner st 0 = none := by
  simp [serval_high_jump_relayAcceptOwner]
end LeanVerify

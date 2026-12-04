import LeanVerify.Invariants
namespace LeanVerify
theorem phasor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : phasorMint st amt val = none := by
  simp [phasorMint, hLock]

theorem phasor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * phasorUnitCostWei) : phasorMint st amt val = none := by
  unfold phasorMint
  simp [Nat.not_le_of_lt hUnder]

theorem phasor_zero_owner_rejected (st : ContractState) :
    phasorAcceptOwner st 0 = none := by
  simp [phasorAcceptOwner]
end LeanVerify

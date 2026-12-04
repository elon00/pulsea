import LeanVerify.Invariants
namespace LeanVerify
theorem pulsea_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pulseaMint st amt val = none := by
  simp [pulseaMint, hLock]

theorem pulsea_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pulseaUnitCostWei) : pulseaMint st amt val = none := by
  unfold pulseaMint
  simp [Nat.not_le_of_lt hUnder]

theorem pulsea_zero_owner_rejected (st : ContractState) :
    pulseaAcceptOwner st 0 = none := by
  simp [pulseaAcceptOwner]
end LeanVerify

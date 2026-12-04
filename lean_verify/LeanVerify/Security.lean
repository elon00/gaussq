import LeanVerify.Invariants
namespace LeanVerify
theorem gaussq_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gaussqMint st amt val = none := by
  simp [gaussqMint, hLock]

theorem gaussq_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gaussqUnitCostWei) : gaussqMint st amt val = none := by
  unfold gaussqMint
  simp [Nat.not_le_of_lt hUnder]

theorem gaussq_zero_owner_rejected (st : ContractState) :
    gaussqAcceptOwner st 0 = none := by
  simp [gaussqAcceptOwner]
end LeanVerify

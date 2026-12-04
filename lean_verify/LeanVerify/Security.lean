import LeanVerify.Invariants
namespace LeanVerify
theorem dogex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dogexMint st amt val = none := by
  simp [dogexMint, hLock]

theorem dogex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dogexUnitCostWei) : dogexMint st amt val = none := by
  unfold dogexMint
  simp [Nat.not_le_of_lt hUnder]

theorem dogex_zero_owner_rejected (st : ContractState) :
    dogexAcceptOwner st 0 = none := by
  simp [dogexAcceptOwner]
end LeanVerify

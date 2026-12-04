import LeanVerify.Invariants
namespace LeanVerify
theorem square_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : squareMint st amt val = none := by
  simp [squareMint, hLock]

theorem square_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * squareUnitCostWei) : squareMint st amt val = none := by
  unfold squareMint
  simp [Nat.not_le_of_lt hUnder]

theorem square_zero_owner_rejected (st : ContractState) :
    squareAcceptOwner st 0 = none := by
  simp [squareAcceptOwner]
end LeanVerify

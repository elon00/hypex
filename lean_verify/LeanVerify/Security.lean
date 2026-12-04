import LeanVerify.Invariants
namespace LeanVerify
theorem hypex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hypexMint st amt val = none := by
  simp [hypexMint, hLock]

theorem hypex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hypexUnitCostWei) : hypexMint st amt val = none := by
  unfold hypexMint
  simp [Nat.not_le_of_lt hUnder]

theorem hypex_zero_owner_rejected (st : ContractState) :
    hypexAcceptOwner st 0 = none := by
  simp [hypexAcceptOwner]
end LeanVerify

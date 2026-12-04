import LeanVerify.Invariants
namespace LeanVerify
theorem smelt_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : smeltMint st amt val = none := by
  simp [smeltMint, hLock]

theorem smelt_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * smeltUnitCostWei) : smeltMint st amt val = none := by
  unfold smeltMint
  simp [Nat.not_le_of_lt hUnder]

theorem smelt_zero_owner_rejected (st : ContractState) :
    smeltAcceptOwner st 0 = none := by
  simp [smeltAcceptOwner]
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem cryptopkg_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cryptopkgMint st amt val = none := by
  simp [cryptopkgMint, hLock]

theorem cryptopkg_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cryptopkgUnitCostWei) : cryptopkgMint st amt val = none := by
  unfold cryptopkgMint
  simp [Nat.not_le_of_lt hUnder]

theorem cryptopkg_zero_owner_rejected (st : ContractState) :
    cryptopkgAcceptOwner st 0 = none := by
  simp [cryptopkgAcceptOwner]
end LeanVerify

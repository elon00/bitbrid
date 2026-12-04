import LeanVerify.Invariants
namespace LeanVerify
theorem bitbrid_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bitbridMint st amt val = none := by
  simp [bitbridMint, hLock]

theorem bitbrid_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bitbridUnitCostWei) : bitbridMint st amt val = none := by
  unfold bitbridMint
  simp [Nat.not_le_of_lt hUnder]

theorem bitbrid_zero_owner_rejected (st : ContractState) :
    bitbridAcceptOwner st 0 = none := by
  simp [bitbridAcceptOwner]
end LeanVerify

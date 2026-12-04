import LeanVerify.Invariants
namespace LeanVerify
theorem cashx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cashxMint st amt val = none := by
  simp [cashxMint, hLock]

theorem cashx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cashxUnitCostWei) : cashxMint st amt val = none := by
  unfold cashxMint
  simp [Nat.not_le_of_lt hUnder]

theorem cashx_zero_owner_rejected (st : ContractState) :
    cashxAcceptOwner st 0 = none := by
  simp [cashxAcceptOwner]
end LeanVerify

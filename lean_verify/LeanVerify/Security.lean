import LeanVerify.Invariants
namespace LeanVerify
theorem krypton_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : krypton_kitMint st amt val = none := by
  simp [krypton_kitMint, hLock]

theorem krypton_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * krypton_kitUnitCostWei) : krypton_kitMint st amt val = none := by
  unfold krypton_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem krypton_kit_zero_owner_rejected (st : ContractState) :
    krypton_kitAcceptOwner st 0 = none := by
  simp [krypton_kitAcceptOwner]
end LeanVerify

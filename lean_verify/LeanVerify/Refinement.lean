import LeanVerify.Correctness
namespace LeanVerify
def krypton_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (krypton_kitMint krypton_kitInit 2 (2 * krypton_kitUnitCostWei)).isSome = true := by decide
example : krypton_kitMint { krypton_kitInit with locked := 2 } 1 krypton_kitUnitCostWei = none := by decide
example : krypton_kitAcceptOwner krypton_kitInit 0 = none := by decide
end LeanVerify

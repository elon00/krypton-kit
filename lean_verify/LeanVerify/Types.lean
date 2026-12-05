-- Grounded in krypton-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def krypton_kitUnitCostWei : Nat := 100000
def krypton_kitMaxCap : Nat := 10000
def krypton_kitDecimals : Nat := 18
inductive KryptonKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

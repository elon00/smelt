-- Grounded in smelt (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def smeltUnitCostWei : Nat := 1
def smeltMaxCap : Nat := 10000
def smeltDecimals : Nat := 9
inductive SmeltErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

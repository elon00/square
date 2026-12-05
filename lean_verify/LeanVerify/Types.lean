-- Grounded in square (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def squareUnitCostWei : Nat := 1
def squareMaxCap : Nat := 10000
def squareDecimals : Nat := 9
inductive SquareErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

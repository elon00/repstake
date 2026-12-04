-- Grounded in repstake (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def repstakeUnitCostWei : Nat := 100000
def repstakeMaxCap : Nat := 10000
def repstakeDecimals : Nat := 18
inductive RepstakeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in hypex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hypexUnitCostWei : Nat := 1
def hypexMaxCap : Nat := 10000
def hypexDecimals : Nat := 9
inductive HypexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

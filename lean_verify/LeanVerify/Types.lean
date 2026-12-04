-- Grounded in dogex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dogexUnitCostWei : Nat := 1
def dogexMaxCap : Nat := 10000
def dogexDecimals : Nat := 9
inductive DogexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in occult (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def occultUnitCostWei : Nat := 1
def occultMaxCap : Nat := 10000
def occultDecimals : Nat := 9
inductive OccultErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

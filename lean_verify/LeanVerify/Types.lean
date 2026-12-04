-- Grounded in arcana (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def arcanaUnitCostWei : Nat := 1
def arcanaMaxCap : Nat := 10000
def arcanaDecimals : Nat := 9
inductive ArcanaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

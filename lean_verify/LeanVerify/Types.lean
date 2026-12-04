-- Grounded in gaussq (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gaussqUnitCostWei : Nat := 1
def gaussqMaxCap : Nat := 10000
def gaussqDecimals : Nat := 9
inductive GaussqErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

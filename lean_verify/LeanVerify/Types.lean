-- Grounded in sagax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sagaxUnitCostWei : Nat := 1
def sagaxMaxCap : Nat := 10000
def sagaxDecimals : Nat := 9
inductive SagaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

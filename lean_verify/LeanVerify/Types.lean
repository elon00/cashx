-- Grounded in cashx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cashxUnitCostWei : Nat := 1
def cashxMaxCap : Nat := 10000
def cashxDecimals : Nat := 9
inductive CashxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

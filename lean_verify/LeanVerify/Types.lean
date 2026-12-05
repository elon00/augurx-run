-- Grounded in augurx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def augurx_runUnitCostWei : Nat := 100000
def augurx_runMaxCap : Nat := 10000
def augurx_runDecimals : Nat := 18
inductive AugurxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

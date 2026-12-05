-- Grounded in escapex-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def escapex_runUnitCostWei : Nat := 100000
def escapex_runMaxCap : Nat := 10000
def escapex_runDecimals : Nat := 18
inductive EscapexRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

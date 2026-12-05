-- Grounded in compact-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compact_runUnitCostWei : Nat := 100000
def compact_runMaxCap : Nat := 10000
def compact_runDecimals : Nat := 18
inductive CompactRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

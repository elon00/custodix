-- Grounded in custodix (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def custodixUnitCostWei : Nat := 100000
def custodixMaxCap : Nat := 10000
def custodixDecimals : Nat := 18
inductive CustodixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

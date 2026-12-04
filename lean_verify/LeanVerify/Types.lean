-- Grounded in cryptopkg (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cryptopkgUnitCostWei : Nat := 100000
def cryptopkgMaxCap : Nat := 10000
def cryptopkgDecimals : Nat := 18
inductive CryptopkgErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in amalgam (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def amalgamUnitCostWei : Nat := 1
def amalgamMaxCap : Nat := 10000
def amalgamDecimals : Nat := 9
inductive AmalgamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

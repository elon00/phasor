-- Grounded in phasor (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def phasorUnitCostWei : Nat := 1
def phasorMaxCap : Nat := 10000
def phasorDecimals : Nat := 9
inductive PhasorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

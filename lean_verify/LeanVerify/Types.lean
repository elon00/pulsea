-- Grounded in pulsea (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pulseaUnitCostWei : Nat := 1
def pulseaMaxCap : Nat := 10000
def pulseaDecimals : Nat := 9
inductive PulseaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

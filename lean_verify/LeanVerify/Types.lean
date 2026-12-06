-- Grounded in lynx-optics-indexer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lynx_optics_indexerUnitCostWei : Nat := 100000
def lynx_optics_indexerMaxCap : Nat := 10000
def lynx_optics_indexerDecimals : Nat := 18
inductive LynxOpticsIndexerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

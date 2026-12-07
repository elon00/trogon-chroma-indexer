-- Grounded in trogon-chroma-indexer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def trogon_chroma_indexerUnitCostWei : Nat := 100000
def trogon_chroma_indexerMaxCap : Nat := 10000
def trogon_chroma_indexerDecimals : Nat := 18
inductive TrogonChromaIndexerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

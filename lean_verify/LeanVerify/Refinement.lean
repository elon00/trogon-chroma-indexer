import LeanVerify.Correctness
namespace LeanVerify
def trogon_chroma_indexerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (trogon_chroma_indexerMint trogon_chroma_indexerInit 2 (2 * trogon_chroma_indexerUnitCostWei)).isSome = true := by decide
example : trogon_chroma_indexerMint { trogon_chroma_indexerInit with locked := 2 } 1 trogon_chroma_indexerUnitCostWei = none := by decide
example : trogon_chroma_indexerAcceptOwner trogon_chroma_indexerInit 0 = none := by decide
end LeanVerify

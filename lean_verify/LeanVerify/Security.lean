import LeanVerify.Invariants
namespace LeanVerify
theorem trogon_chroma_indexer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : trogon_chroma_indexerMint st amt val = none := by
  simp [trogon_chroma_indexerMint, hLock]

theorem trogon_chroma_indexer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * trogon_chroma_indexerUnitCostWei) : trogon_chroma_indexerMint st amt val = none := by
  unfold trogon_chroma_indexerMint
  simp [Nat.not_le_of_lt hUnder]

theorem trogon_chroma_indexer_zero_owner_rejected (st : ContractState) :
    trogon_chroma_indexerAcceptOwner st 0 = none := by
  simp [trogon_chroma_indexerAcceptOwner]
end LeanVerify

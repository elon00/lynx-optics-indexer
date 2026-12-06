import LeanVerify.Invariants
namespace LeanVerify
theorem lynx_optics_indexer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lynx_optics_indexerMint st amt val = none := by
  simp [lynx_optics_indexerMint, hLock]

theorem lynx_optics_indexer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lynx_optics_indexerUnitCostWei) : lynx_optics_indexerMint st amt val = none := by
  unfold lynx_optics_indexerMint
  simp [Nat.not_le_of_lt hUnder]

theorem lynx_optics_indexer_zero_owner_rejected (st : ContractState) :
    lynx_optics_indexerAcceptOwner st 0 = none := by
  simp [lynx_optics_indexerAcceptOwner]
end LeanVerify

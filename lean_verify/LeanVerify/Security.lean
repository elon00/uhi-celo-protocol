import LeanVerify.Invariants
namespace LeanVerify
theorem uhi_celo_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : uhi_celo_protocolMint st amt val = none := by
  simp [uhi_celo_protocolMint, hLock]

theorem uhi_celo_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * uhi_celo_protocolUnitCostWei) : uhi_celo_protocolMint st amt val = none := by
  unfold uhi_celo_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem uhi_celo_protocol_zero_owner_rejected (st : ContractState) :
    uhi_celo_protocolAcceptOwner st 0 = none := by
  simp [uhi_celo_protocolAcceptOwner]
end LeanVerify

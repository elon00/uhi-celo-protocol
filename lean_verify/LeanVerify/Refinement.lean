import LeanVerify.Correctness
namespace LeanVerify
def uhi_celo_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (uhi_celo_protocolMint uhi_celo_protocolInit 2 (2 * uhi_celo_protocolUnitCostWei)).isSome = true := by decide
example : uhi_celo_protocolMint { uhi_celo_protocolInit with locked := 2 } 1 uhi_celo_protocolUnitCostWei = none := by decide
example : uhi_celo_protocolAcceptOwner uhi_celo_protocolInit 0 = none := by decide
end LeanVerify

-- Grounded in uhi-celo-protocol (contracts/ApexUHIToken.sol, contracts/ConwayAutomatonEngine.sol, contracts/PQCQuantumVault.sol, contracts/UHIAutomator.sol)
namespace LeanVerify
def uhi_celo_protocolUnitCostWei : Nat := 100000
def uhi_celo_protocolMaxCap : Nat := 10000
def uhi_celo_protocolDecimals : Nat := 18
inductive UhiCeloProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

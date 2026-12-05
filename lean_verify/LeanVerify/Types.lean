-- Grounded in msmecapital-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def msmecapital_aiQuotaCap : Nat := 10000
def msmecapital_aiEpochUnit : Nat := 100000
inductive MsmecapitalAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify

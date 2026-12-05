import LeanVerify.Correctness
namespace LeanVerify
def msmecapital_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (msmecapital_aiExecute msmecapital_aiInitNode 101 5 true).isSome = true := by decide
example : msmecapital_aiExecute msmecapital_aiInitNode 101 5 false = none := by decide
example : msmecapital_aiExecute { msmecapital_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify

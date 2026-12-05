import LeanVerify.Transitions
namespace LeanVerify
def msmecapital_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= msmecapital_aiQuotaCap
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def singapore_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= singapore_sovereign_aiQuotaCap
end LeanVerify

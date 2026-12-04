import LeanVerify.Invariants
namespace LeanVerify
theorem repstake_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : repstakeMint st amt val = none := by
  simp [repstakeMint, hLock]

theorem repstake_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * repstakeUnitCostWei) : repstakeMint st amt val = none := by
  unfold repstakeMint
  simp [Nat.not_le_of_lt hUnder]

theorem repstake_zero_owner_rejected (st : ContractState) :
    repstakeAcceptOwner st 0 = none := by
  simp [repstakeAcceptOwner]
end LeanVerify

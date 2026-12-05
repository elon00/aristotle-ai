import LeanVerify.Invariants
namespace LeanVerify
theorem aristotle_ai_curve_price_nonzero (supply : Nat) :
    aristotle_aiCurvePrice supply > 0 := by
  unfold aristotle_aiCurvePrice aristotle_aiInitialPrice
  omega

theorem aristotle_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : aristotle_aiDisburse st caller amt = none := by
  simp [aristotle_aiDisburse, hAuth]

theorem aristotle_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : aristotle_aiDisburse st caller amt = none := by
  unfold aristotle_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

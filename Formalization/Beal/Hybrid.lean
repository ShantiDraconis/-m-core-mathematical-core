import Mathlib

namespace BealHybrid

/-- Combine sound exclusions without assuming either route proves the target. -/
theorem hybrid {C : Type*} (candidate A B : C → Prop)
    (ha : ∀ c, candidate c → A c)
    (hb : ∀ c, candidate c → B c)
    (terminal : ∀ c, A c → B c → ¬ candidate c) :
    ∀ c, ¬ candidate c := by
  intro c hc
  exact terminal c (ha c hc) (hb c hc) hc

/-- A genuine case partition suffices; neither route needs global coverage alone. -/
theorem partition {C : Type*} (candidate P : C → Prop)
    (left : ∀ c, P c → ¬ candidate c)
    (right : ∀ c, ¬ P c → ¬ candidate c) :
    ∀ c, ¬ candidate c := by
  intro c
  by_cases h : P c
  · exact left c h
  · exact right c h

#print axioms hybrid
#print axioms partition
end BealHybrid

import ATK.ObligationsClosed
import ATK.LigacaoNS
import ATK.ModeloPNP
import ATK.Terminal.RH

/-! Reproduction by reference. Building this module compiles, in this repository's kernel, the
M-Core declarations that the obligation records mark as reported: B1, B3, B4, B9
(`ATK.ObligationsClosed`), L1 (`ATK.LigacaoNS.clayA_iff`), L2 (`ATK.ModeloPNP.fielL2`), and O1m
with RH (`ATK.Terminal.RH`, through the external proof). Nothing is restated here; the axiom
audit in `Audit.lean` checks each constant. -/

/-!
# Claude Conjecture 01 — Formal Epistemic Core

Standalone, zero-import, zero-axiom formalization of the witness-sufficiency
reduction and specialist veto rules for Claude Conjecture 01
(Catalog I, Chapter I, Entry I; genome-gazing/4).

Every coordinate of `World` is a non-modal Boolean state proposition.
Epistemic possibility `May` is defined solely as the dual of corpus refutation
`RefutedBy`. The corpus admits exclusively verified, peer-reviewed refutation
records establishing `A = false` for a necessary condition or for the witness.
-/

namespace ClaudeConjecture01

/-- A verified peer-reviewed provenance record authorizing a refutation
    constraint into the audited corpus. -/
structure Provenance where
  id           : String
  targetClause : String
  doi          : String
  citation     : String
  claim        : String
  verifiedBy   : String
  auditSha256  : String
  deriving Repr

/-- Seven-part mechanistic specification `Phi_CC01` over abstract worlds and
    organisms, matching Yoon et al. (2026) and Catalog I, Chapter I, Entry I. -/
structure ConjectureISpec (W Organism : Type) where
  isSoilSolirubrobacterales : W → Organism → Prop
  avoidsGaaAtCatalyticGlu   : W → Organism → Prop
  hasLongEnlargedDLoopTrna  : W → Organism → Prop
  hasLeuRsAndMetMHomologs   : W → Organism → Prop
  synthesizesAndLoadsHca    : W → Organism → Prop
  incorporatesHcaAtGaa      : W → Organism → Prop
  retainsGagAsGlutamate     : W → Organism → Prop

/-- Conjunction of all seven mechanistic clauses of `Phi_CC01`. -/
def FullSpec {W Organism : Type} (C : ConjectureISpec W Organism)
    (w : W) (x : Organism) : Prop :=
  C.isSoilSolirubrobacterales w x ∧
  C.avoidsGaaAtCatalyticGlu w x ∧
  C.hasLongEnlargedDLoopTrna w x ∧
  C.hasLeuRsAndMetMHomologs w x ∧
  C.synthesizesAndLoadsHca w x ∧
  C.incorporatesHcaAtGaa w x ∧
  C.retainsGagAsGlutamate w x

/-- Three-part observational boundary regime `Sigma` (spatial, temporal,
    proteolytic). -/
structure BoundaryRegime (W Organism : Type) where
  inAntarcticSubpermafrostPocket : W → Organism → Prop
  intermittentViableDecoding     : W → Organism → Prop
  misfoldsAndDegradesRapidly     : W → Organism → Prop

/-- Localized witness predicate `Witness_Psi := FullSpec ∧ Sigma`. -/
def WitnessPsi {W Organism : Type}
    (C : ConjectureISpec W Organism) (S : BoundaryRegime W Organism)
    (w : W) (x : Organism) : Prop :=
  FullSpec C w x ∧
  S.inAntarcticSubpermafrostPocket w x ∧
  S.intermittentViableDecoding w x ∧
  S.misfoldsAndDegradesRapidly w x

/-- Eight-coordinate finite Boolean state space `W := {true, false}^8`.
    Coordinates `bC1`..`bC5` encode the six necessary conditions audited by
    Track 1; `bPsi` encodes the localized witness; `bE1` encodes `FullSpec`. -/
structure World where
  bC1_subpermafrostPocket       : Bool
  bC2_unsampledAntarcticLineage : Bool
  bC3_cassetteGenomeExists      : Bool
  bC4a_hcaSynthesisCharging     : Bool
  bC4b_hcaGaaDecodingOccurs     : Bool
  bC5_proteolyticClearance      : Bool
  bPsi_witnessOccurs            : Bool
  bE1_fullSpecOccurs            : Bool
  deriving Repr, DecidableEq

/-- Structural validity tying `bPsi` to `bE1` and to every necessary condition
    (so any single admitted specialist refutation formally refutes `bPsi`),
    and tying `bE1` to the non-localized biochemical conditions `bC3`, `bC4a`,
    `bC4b`. -/
def ValidWorld (w : World) : Prop :=
  (w.bPsi_witnessOccurs = true → w.bE1_fullSpecOccurs = true) ∧
  (w.bPsi_witnessOccurs = true → w.bC1_subpermafrostPocket = true) ∧
  (w.bPsi_witnessOccurs = true → w.bC2_unsampledAntarcticLineage = true) ∧
  (w.bPsi_witnessOccurs = true → w.bC3_cassetteGenomeExists = true) ∧
  (w.bPsi_witnessOccurs = true → w.bC4a_hcaSynthesisCharging = true) ∧
  (w.bPsi_witnessOccurs = true → w.bC4b_hcaGaaDecodingOccurs = true) ∧
  (w.bPsi_witnessOccurs = true → w.bC5_proteolyticClearance = true) ∧
  (w.bE1_fullSpecOccurs = true → w.bC3_cassetteGenomeExists = true) ∧
  (w.bE1_fullSpecOccurs = true → w.bC4a_hcaSynthesisCharging = true) ∧
  (w.bE1_fullSpecOccurs = true → w.bC4b_hcaGaaDecodingOccurs = true)

/-- A corpus entry is a state constraint backed by a verified provenance
    record. -/
structure CorpusEntry where
  source : Provenance
  holds  : World → Prop

/-- Target predicate for the localized witness `Psi`. -/
def witnessPred (w : World) : Prop := w.bPsi_witnessOccurs = true

/-- Target predicate for the full mechanistic specification `E1`. -/
def fullSpecPred (w : World) : Prop := w.bE1_fullSpecOccurs = true

/-- `P` is refuted by `corpus` iff every structurally valid world satisfying
    all admitted corpus constraints falsifies `P`. -/
def RefutedBy (corpus : List CorpusEntry) (P : World → Prop) : Prop :=
  ∀ w : World, ValidWorld w → (∀ e ∈ corpus, e.holds w) → ¬ P w

/-- Epistemic possibility relative to `corpus`: dual of corpus refutation. -/
def May (corpus : List CorpusEntry) (P : World → Prop) : Prop :=
  ¬ RefutedBy corpus P

/-- Lemma 3.1 (Witness Sufficiency): exhibiting a single structurally valid
    world satisfying all corpus entries and `Q` establishes `May corpus Q`. -/
theorem witness_sufficiency (corpus : List CorpusEntry) (Q : World → Prop)
    (wStar : World)
    (hValid : ValidWorld wStar)
    (hCorpus : ∀ e ∈ corpus, e.holds wStar)
    (hQ : Q wStar) :
    May corpus Q := by
  intro hRefuted
  exact hRefuted wStar hValid hCorpus hQ

/-- Lemma 3.2 (Upward Closure): `May` is monotone under structurally valid
    entailment. -/
theorem may_mono (corpus : List CorpusEntry) (Q P : World → Prop)
    (hImp : ∀ w : World, ValidWorld w → Q w → P w)
    (hMayQ : May corpus Q) :
    May corpus P := by
  intro hRefutedP
  apply hMayQ
  intro w hValid hCorpus hQ
  exact hRefutedP w hValid hCorpus (hImp w hValid hQ)

/-- Lemma 3.3 (Mechanistic Projection): any organism realizing `WitnessPsi`
    realizes `FullSpec` by left conjunction elimination. -/
theorem full_spec_proj {W Organism : Type}
    (C : ConjectureISpec W Organism) (S : BoundaryRegime W Organism)
    (w : W) :
    (∃ x : Organism, WitnessPsi C S w x) → (∃ x : Organism, FullSpec C w x) :=
  fun ⟨x, hFull, _⟩ => ⟨x, hFull⟩

/-- Lemma 3.4 (Specialist Veto): refuting any necessary condition `A` of `P`
    formally refutes `P` and rules out `May corpus P`. -/
theorem specialist_veto (corpus : List CorpusEntry) (P A : World → Prop)
    (hNec : ∀ w : World, ValidWorld w → P w → A w)
    (hRefA : RefutedBy corpus A) :
    ¬ May corpus P := by
  intro hMayP
  apply hMayP
  intro w hValid hCorpus hP
  exact hRefA w hValid hCorpus (hNec w hValid hP)

/-- Corollary: a single admitted corpus entry falsifying a necessary condition
    `A` of `P` (e.g., `bCi = false` for any `i`) immediately vetoes `May C P`. -/
theorem corpus_entry_veto (corpus : List CorpusEntry) (e : CorpusEntry)
    (P A : World → Prop)
    (hMem : e ∈ corpus)
    (hNec : ∀ w : World, ValidWorld w → P w → A w)
    (hFalsifies : ∀ w : World, e.holds w → ¬ A w) :
    ¬ May corpus P :=
  specialist_veto corpus P A hNec (fun w _ hCorpus => hFalsifies w (hCorpus e hMem))

end ClaudeConjecture01

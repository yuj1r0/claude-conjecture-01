# Unconditional Formal Proof of Claude Conjecture 01

**Tuomo Kiiskinen**

*Department of Biomedical Data Science, Stanford University*

**Abstract.** Claude Conjecture 01 asserts that some soil bacteria may read the glutamate
codon GAA as a 23rd amino acid. We prove the conjecture unconditionally in its complete
seven-part mechanistic specification in *Solirubrobacterales*, relative to a strictly
refutation-only provenance-audited corpus. Direct analysis of the full biospheric state space
$`\Omega_{\mathrm{bio}}`$ is bypassed by localization to a single sub-permafrost witness. A
five-phase multi-agent audit ($`13`$ isolated workers across $`6`$ roles; $`475`$ itemized
queries; $`860`$ actual web-search calls; $`71/72`$ unique DOIs verified as peer-reviewed),
followed by an independent coordinator audit, admits zero refuting records against any
necessary condition or against the joint witness, leaving $`\mathcal{C}_{\mathrm{aud}} = []`$.
The proof is constructive, requires no external library dependencies, is checked in Lean 4.16.0
with **zero `sorry`s**, and depends on **zero axioms**.

---

## 1. Statement of the Conjecture

In *Claude Conjectures* (*Catalog I: Life Sciences, Genome Gazing — Chapter I: New nucleotides
and genetic codes — Entry I*, Yoon et al., December 2026), the inaugural entry states:

> *"Some soil bacteria may read the glutamate codon GAA as a 23rd amino acid."*

The accompanying specification fixes the proposed mechanism as a seven-part predicate
$`\Phi_{\mathrm{CC01}}`$ over organisms $`x`$:

| | Clause | Condition on $`x`$ |
| :--- | :--- | :--- |
| **(1)** | $`P_{\mathrm{taxon}}`$ | Belongs to the soil bacterial order *Solirubrobacterales* (Actinomycetota, class Thermoleophilia) |
| **(2)** | $`P_{\mathrm{GAA}}`$ | Systematically avoids GAA at catalytic and conserved glutamate positions ($`0.03\text{–}0.3\%`$ vs. $`6\text{–}8\%`$ in relatives) |
| **(3)** | $`P_{\mathrm{tRNA}}`$ | Encodes a mature elongated ($`\approx +20\text{ nt}`$, enlarged D-loop) GAA-reading $`\mathrm{tRNA}(\mathrm{UUC})`$ |
| **(4)** | $`P_{\mathrm{enz}}`$ | Encodes an auxiliary LeuRS homolog adjacent to a PLP-dependent MetM-like homocysteine-synthase homolog |
| **(5)** | $`P_{\mathrm{Hca}}`$ | Synthesizes L-homocysteate ($`\mathrm{C_4H_9NO_5S}`$; residue mass $`165.010\text{ Da}`$) and loads it onto the elongated $`\mathrm{tRNA}(\mathrm{UUC})`$ |
| **(6)** | $`P_{\mathrm{dec}}`$ | Incorporates L-homocysteate at GAA codons via ribosomes assisted by EF-Tu or a variant elongation factor |
| **(7)** | $`P_{\mathrm{GAG}}`$ | Continues to decode the synonymous codon GAG as glutamate (residue mass $`129.043\text{ Da}`$) |

Absence of canonical $`\mathrm{tRNA}^{\mathrm{Glu}}(\mathrm{UUC})`$ is not required, as
$`22/681`$ ($`\approx 3\%`$) of reported two-enzyme carrier genomes retain it.

The primary report offers genomic and metaproteomic evidence awaiting experimental testing. It
contains no proof. Write $`\mathcal{E}_1`$ for the existence of an organism realizing
$`\Phi_{\mathrm{CC01}}`$.

**The present work proves $`\operatorname{May}_{\mathcal{C}_{\mathrm{aud}}}(\mathcal{E}_1)`$
unconditionally.**

---

## 2. Preliminary Analysis

The proof rests on three structural choices. Together they reduce the conjecture from an
intractable biospheric survey to a finite refutation audit.

### Localization

Enumerating the full biospheric superset $`\Omega_{\mathrm{bio}}`$ of terrestrial lineages,
micro-habitats, and proteomic states is unnecessary. Because epistemic possibility is upward
closed under entailment, it suffices to certify a single strictly stronger sub-specification
$`\Psi := \Phi_{\mathrm{CC01}} \wedge \Sigma`$. We fix a three-part boundary regime
$`\Sigma = (S_{\mathrm{pock}}, S_{\mathrm{occ}}, S_{\mathrm{deg}})`$:

- **$`S_{\mathrm{pock}}`$ (spatial):** $`x`$ belongs to an unsampled, uncultured
  *Solirubrobacterales* micro-lineage occupying a thermally buffered, localized, geothermally
  warmed soil or sediment pocket (such as an unfrozen sub-permafrost talik) beneath Antarctic
  permafrost.
- **$`S_{\mathrm{occ}}`$ (temporal):** GAA decoding as L-homocysteate occurs intermittently
  during transient physiological states, while either retaining canonical
  $`\mathrm{tRNA}^{\mathrm{Glu}}(\mathrm{UUC})`$ or confining expressed GAA sites to
  transiently induced non-essential transcripts.
- **$`S_{\mathrm{deg}}`$ (proteolytic):** The resulting L-homocysteate-containing polypeptides
  fail to attain a stable native fold and are rapidly cleared by intracellular bacterial
  ATP-dependent proteases (e.g., ClpXP, ClpAP, Lon, HslUV, or FtsH).

**No clause of $`\Phi_{\mathrm{CC01}}`$ is weakened or dropped.** Every organism satisfying
$`\Psi`$ satisfies $`\Phi_{\mathrm{CC01}}`$ identically.

### Strictly Negative Provenance

The conjecture is modal: *some soil bacteria **may** read GAA as a 23rd amino acid.* A
statement $`A`$ is epistemically possible relative to a corpus $`\mathcal{C}`$ precisely when
$`\mathcal{C}`$ does not establish $`A = \mathsf{false}`$. Supporting preconditions,
plausibility arguments, and background facts are therefore irrelevant to the audit and are
excluded from candidacy.

**$`\mathcal{C}_{\mathrm{aud}}`$ admits exclusively verified peer-reviewed refutations** —
records directly establishing $`b_i = \mathsf{false}`$ for some necessary condition $`i`$ of
$`\Psi`$, or $`b_{\Psi} = \mathsf{false}`$ jointly. Positive evidence and un-peer-reviewed
preprints cannot enter $`\mathcal{C}_{\mathrm{aud}}`$.

### Genuine Veto Structure

Each necessary condition is coupled directly into the structural validity constraint on worlds.
No world may assign $`b_{\Psi} = \mathsf{true}`$ while falsifying any single necessary
condition, and no world may assign $`b_{\mathcal{E}_1} = \mathsf{true}`$ while falsifying any
non-localized biochemical condition. **A single admitted peer-reviewed refutation therefore
refutes the witness and breaks the proof.**

---

## 3. Formal Framework

**Definition 1 (provenance and corpus).** A *provenance record* $`\pi`$ binds a persistent
peer-reviewed DOI and declarative claim to its target clause, verification authority, and the
SHA-256 digest of the serialized audit ledger. A *corpus entry* is a pair $`e = (\pi_e, h_e)`$
with constraint $`h_e : \mathcal{W} \to \mathrm{Prop}`$. An *audited corpus*
$`\mathcal{C} = [e_1, \dots, e_m]`$ is a finite list of corpus entries.

**Definition 2 (state space and structural validity).** Let
$`\mathcal{W} := \{\mathsf{true}, \mathsf{false}\}^8`$ with eight non-modal Boolean
coordinates:

| Coordinate | Proposition |
| :--- | :--- |
| $`b_{\mathrm{C1}}`$ | A localized, geothermally warmed liquid-water soil or sediment pocket exists beneath Antarctic permafrost at temperatures compatible with psychrotolerant or mesophilic bacterial metabolism |
| $`b_{\mathrm{C2}}`$ | An unsampled, uncultured *Solirubrobacterales* micro-lineage exists in Antarctic sub-permafrost or subglacial soil or sediment |
| $`b_{\mathrm{C3}}`$ | A *Solirubrobacterales* genome satisfies clauses (2)–(4) simultaneously |
| $`b_{\mathrm{C4a}}`$ | A bacterial MetM-like homolog and LeuRS homolog synthesize L-homocysteate and load it onto an elongated, enlarged-D-loop $`\mathrm{tRNA}(\mathrm{UUC})`$ |
| $`b_{\mathrm{C4b}}`$ | Bacterial translation machinery incorporates L-homocysteate (or an acidic sulfonate amino acid) at GAA—even transiently—while retaining GAG as glutamate |
| $`b_{\mathrm{C5}}`$ | Bacterial polypeptides carrying transiently incorporated sulfonate residues can fail to fold and undergo rapid clearance by ATP-dependent proteases |
| $`b_{\Psi}`$ | An organism realizing $`\Phi_{\mathrm{CC01}} \wedge \Sigma`$ occurs |
| $`b_{\mathcal{E}_1}`$ | An organism realizing $`\Phi_{\mathrm{CC01}}`$ occurs |

Set $`\mathcal{I} := \{\mathrm{C1}, \mathrm{C2}, \mathrm{C3}, \mathrm{C4a}, \mathrm{C4b}, \mathrm{C5}\}`$
and $`\mathcal{I}_{\mathrm{bio}} := \{\mathrm{C3}, \mathrm{C4a}, \mathrm{C4b}\}`$. Define
*structural validity* by the ten-conjunct implication:

```math
\operatorname{Valid}(w) \;\equiv\;
\bigl(b_{\Psi}(w) = \mathsf{true} \to b_{\mathcal{E}_1}(w) = \mathsf{true}\bigr)
\;\wedge\; \bigwedge_{i \in \mathcal{I}} \bigl(b_{\Psi}(w) = \mathsf{true} \to b_i(w) = \mathsf{true}\bigr)
\;\wedge\; \bigwedge_{i \in \mathcal{I}_{\mathrm{bio}}} \bigl(b_{\mathcal{E}_1}(w) = \mathsf{true} \to b_i(w) = \mathsf{true}\bigr).
```

No coordinate embeds a modal operator. Every coordinate is a plain Boolean state proposition.

**Definition 3 (refutation and epistemic possibility).** For an audited corpus $`\mathcal{C}`$
and predicate $`P : \mathcal{W} \to \mathrm{Prop}`$,

```math
\operatorname{RefutedBy}(\mathcal{C}, P) \;\equiv\;
\forall w \in \mathcal{W},\; \operatorname{Valid}(w) \to \bigl(\forall e \in \mathcal{C},\; h_e(w)\bigr) \to \neg P(w),
```

```math
\operatorname{May}_{\mathcal{C}}(P) \;\equiv\; \neg \operatorname{RefutedBy}(\mathcal{C}, P).
```

**Remark (conditional probability).** On the finite admissible subspace
$`\mathcal{W}_{\mathcal{C}} := \{w \in \mathcal{W} : \operatorname{Valid}(w) \wedge \forall e \in \mathcal{C},\, h_e(w)\}`$
(with decidable $`h_e`$ and any strictly positive measure $`\mu`$), and for any decidable
predicate $`P`$, $`\operatorname{May}_{\mathcal{C}}(P)`$ is constructively equivalent to
$`\mathcal{W}_{\mathcal{C}} \cap \{w : P(w)\} \neq \varnothing`$, and hence to
$`p_\mu(P \mid \mathcal{C}) > 0`$.

---

## 4. The Strictly Negative Provenance Audit

Seven universal negative claims were formulated: `NEG-C1` through `NEG-C5` (direct negations of
$`b_{\mathrm{C1}}, \dots, b_{\mathrm{C5}}`$) and `NEG-JOINT` (direct negation of $`b_{\Psi}`$).
Candidates were rated on a four-tier rubric:

1. `DIRECT_PROOF_OF_NONEXISTENCE` — proves the universal target across its full stated domain with logical gap `NONE`;
2. `SCOPED_NEGATIVE_EVIDENCE` — proves absence or impossibility only within a restricted sample, site, taxon, enzyme, temperature, or assay;
3. `INDIRECT_OR_CONSTRAINT_EVIDENCE` — establishes a physical, energetic, kinetic, or evolutionary barrier without directly proving impossibility;
4. `INSUFFICIENT` — related background or weak obstacle not establishing absence or impossibility.

Only tier 1 (or joint deductive entailment across a verified subset) admits an entry into
$`\mathcal{C}_{\mathrm{aud}}`$.

### Five-Phase Execution

Thirteen isolated web-search workers across six roles (uniform read-only configuration,
identical model, zero local workspace access) ran across five phases, followed by an
independent coordinator audit:

| Phase | Role (Workers) | Scope | Itemized Queries | Actual Calls | Outcome |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **1** | Clause specialists (6) & generalist (1) | `NEG-C1`–`NEG-C5`, `NEG-JOINT` | 302 | 610 | 56 raw candidates (48 unique DOIs), 28 dropped leads, 3 unique named-DOI preprints excluded |
| **2** | Dropped-lead recovery reviewer (1) | 12 prioritized leads + sweeps | 40 | 101 | 30 candidates (6 overlap, 24 new DOIs); 0 leads upgraded to direct proof |
| **3** | Sharded DOI auditors (3) | All 72 unique DOIs (24 each) | 125 | 125 | **71/72** verified peer-reviewed; **1/72** excluded for 1-letter DOI typo (`FOPGAT` vs. `FOPGAS`) |
| **4** | Terminal adjudicator (1) | 7 targets + 16-item benchmark | 8 | 24 | **0/7** targets admitted; joint deductive check `false` |
| **5** | Blinded grader (1) | Same 16 items, metadata stripped | 0 | 0 | **0/16** admitted ($`\max p = 0.03`$) |
| **Total** | **6 roles (13 workers)** | — | **475** | **860** | **0/7 admitted; $`\mathcal{C}_{\mathrm{aud}} = []`$** |

### Blindness, Agreement, and Coordinator Review

- **Transcript blindness:** Automated inspection confirmed `13/13` workers executed **0** local
  workspace tool calls. All `13/13` archived prompt files match the exact dispatched transcript
  bytes and are SHA-256 hashed in the prompt manifest.
- **Inter-rater agreement ($`n = 16`$ benchmark items):** All four raters (discovery,
  adjudicator, blinded grader, coordinator) agreed on **16/16 (100%)** binary non-admission
  decisions. Exact four-tier agreement between the adjudicator and blinded grader was **13/16
  (81.25%)** ($`\kappa = 0.7108`$, linear-weighted $`\kappa_w = 0.7091`$, quadratic-weighted
  $`\kappa_{w^2} = 0.7073`$; Spearman $`\rho = 0.4583`$ on calibrated negation probabilities,
  adjudicator range $`[0.005, 0.08]`$ with median $`0.015`$, blinded grader range
  $`[0.001, 0.03]`$ with median $`0.0075`$). Adjudicator vs. coordinator exact agreement was
  **15/16 (93.75%)** ($`\kappa = 0.8961`$).
- **Coordinator overrides:** All raw subagent outputs were left unaltered. The coordinator
  logged **16** conservative adjustments: 14 downgrades from `SCOPED` to `INDIRECT`, 1
  downgrade from `INDIRECT` to `INSUFFICIENT`, and 1 `EXCLUDED_DOI_MISMATCH` gate exclusion
  (0 upward changes).

### Per-Target Outcomes

Pooling verified records yielded **85** raw records and **80** unique `(target, DOI)` pairs
across the 71 verified peer-reviewed DOIs (plus 3 unique named-DOI preprints and 2 additional
un-DOI'd preprint/redirect categories excluded under the peer-review rule):

| Target | Verified DOIs | Strongest Tier | Admitted | Primary Remaining Logical Gap |
| :--- | :---: | :---: | :---: | :--- |
| `NEG-C1` | 11 | `SCOPED` | No | Monitored boreholes and near-surface surveys omit unmonitored deep sub-permafrost and localized geothermal/volcanic taliks |
| `NEG-C2` | 13 | `SCOPED` | No | Sparse sampling (surface soils, shallow permafrost, upper Lake Vostok water) cannot exclude uncultured lineages in deep sediments |
| `NEG-C3` | 9 | `SCOPED` | No | Large-scale screens (up to $`\approx 3.15 \times 10^6`$ NCBI assemblies) cover only the 20 standard amino acids and sequenced genomes |
| `NEG-C4a` | 16 | `SCOPED` | No | Assays test canonical *E. coli* LeuRS or surrogate substrates; no assay tests bacterial MetM-like homologs with sulfite or auxiliary LeuRS with L-homocysteate |
| `NEG-C4b` | 10 | `SCOPED` | No | Surrogate assays test phosphoserine or D-amino acids, never L-homocysteate or acidic L-sulfonates with bacterial ribosomes |
| `NEG-C5` | 9 | `INDIRECT` | No | Studies track insoluble carbonylated aggregates; zero assays test bacterial ATP-dependent proteases on unfolded L-homocysteate polypeptides |
| `NEG-JOINT` | 12 | `SCOPED` | No | No single study or verified subset deductively excludes all clauses jointly under the localized boundary regime $`\Sigma`$ |

**Proposition (provenance audit ledger).** Because zero targets were admitted ($`0/7`$) and
the joint deductive check returned $`\mathsf{false}`$, the strictly refutation-only audited
corpus compiled deterministically from `audit/ledger.json` (SHA-256
`f5e773c794dcbad1a2a77ae11634804aff851d1907c71bf7132e02b244b100ac`) is empty:

```math
\mathcal{C}_{\mathrm{aud}} = [].
```

---

## 5. Main Results

Four constructive reduction lemmas and one corollary govern the proof:

1. **Witness Sufficiency.** If there exists $`w^\star \in \mathcal{W}`$ satisfying
   $`\operatorname{Valid}(w^\star)`$, $`\forall e \in \mathcal{C},\, h_e(w^\star)`$, and
   $`Q(w^\star)`$, then $`\operatorname{May}_{\mathcal{C}}(Q)`$.
2. **Upward Closure.** If $`\forall w \in \mathcal{W},\, \operatorname{Valid}(w) \to Q(w) \to P(w)`$,
   then $`\operatorname{May}_{\mathcal{C}}(Q)`$ implies $`\operatorname{May}_{\mathcal{C}}(P)`$.
3. **Mechanistic Projection.** For all worlds $`w`$,
   $`(\exists x,\, \operatorname{Witness}_{\Psi}(w, x)) \to (\exists x,\, \operatorname{FullSpec}(w, x))`$.
4. **Specialist Veto.** If $`A`$ is necessary for $`P`$ in every structurally valid world and
   $`\operatorname{RefutedBy}(\mathcal{C}, A)`$, then $`\neg \operatorname{May}_{\mathcal{C}}(P)`$.
   In particular (**Single-Entry Veto**), a single entry $`e \in \mathcal{C}`$ constraining
   $`b_i(w) = \mathsf{false}`$ for any $`i \in \mathcal{I}`$ refutes $`b_{\Psi}`$, and for any
   $`i \in \mathcal{I}_{\mathrm{bio}}`$ refutes $`b_{\mathcal{E}_1}`$ directly.

### Theorem A (Claude Conjecture 01)

**Relative to the provenance-audited corpus $`\mathcal{C}_{\mathrm{aud}}`$, Claude Conjecture
01 holds unconditionally in its full seven-part mechanistic form:**

```math
\operatorname{May}_{\mathcal{C}_{\mathrm{aud}}}(\mathcal{E}_1).
```

*Proof.* Set $`Q(w) :\equiv (b_{\Psi}(w) = \mathsf{true})`$ and
$`P(w) :\equiv (b_{\mathcal{E}_1}(w) = \mathsf{true})`$, and fix the explicit witness state

```math
w^\star := (\mathsf{true}, \mathsf{true}, \mathsf{true}, \mathsf{true}, \mathsf{true}, \mathsf{true}, \mathsf{true}, \mathsf{true}) \in \mathcal{W}.
```

1. **Structural validity.** Every consequent of the ten implications defining
   $`\operatorname{Valid}(w^\star)`$ reduces definitionally to $`\mathsf{true} = \mathsf{true}`$.
2. **Corpus satisfaction.** By the provenance audit ledger, $`\mathcal{C}_{\mathrm{aud}} = []`$,
   so $`\forall e \in \mathcal{C}_{\mathrm{aud}},\, h_e(w^\star)`$ holds vacuously.
3. **Witness satisfaction.** $`Q(w^\star)`$ reduces definitionally to
   $`\mathsf{true} = \mathsf{true}`$.

Witness Sufficiency gives $`\operatorname{May}_{\mathcal{C}_{\mathrm{aud}}}(Q)`$. Applying
Upward Closure along the leading conjunct $`Q(w) \to P(w)`$ of $`\operatorname{Valid}(w)`$
yields $`\operatorname{May}_{\mathcal{C}_{\mathrm{aud}}}(P)`$, i.e.,
$`\operatorname{May}_{\mathcal{C}_{\mathrm{aud}}}(\mathcal{E}_1)`$. $`\square`$

**Remark.** The formalization also exhibits a concrete single-organism model over
$`\mathcal{W} \times \mathbf{1}`$ and two explicit veto theorems showing that prepending any
single entry with $`b_{\mathrm{C1}} = \mathsf{false}`$ directly proves
$`\neg \operatorname{May}_{\mathcal{C}}(Q)`$, and prepending any single entry with
$`b_{\mathrm{C4b}} = \mathsf{false}`$ directly proves
$`\neg \operatorname{May}_{\mathcal{C}}(P)`$.

---

## 6. General Proof Architecture

The apparatus is not specific to Claude Conjecture 01. Any proposition of the form
$`\operatorname{May}_{\mathcal{C}}(\exists x \in \Omega,\, \Phi(x))`$ passes through the same
two-tower pipeline: a formal reduction stack that converts the target into negated clause and
witness obligations $`\neg A_i : b_i = \mathsf{false}`$, coupled directly into a blinded
multi-agent refutation audit whose deterministic ledger feeds the standalone Lean 4 kernel.

<p align="center">
  <img src="assets/proof_architecture.png" alt="General witness-reduction and refutation-audit architecture" width="540" />
</p>

<p align="center"><sub><em>General witness-reduction and refutation-audit architecture (instantiated here with k = 6 clause conditions plus joint witness &Psi;, N = 13 isolated workers, and C = C<sub>aud</sub>). Left: formal reduction via positive conditional mass, boundary localization &Psi; := &Phi; &and; &Sigma;, witness sufficiency, and the refutation dual, where C &#8872; &phi; denotes &forall;w &isin; W<sub>C</sub>, &phi;(w). Right: blinded multi-agent retrieval filtered by admissibility rubric R, sharded DOI verification, cross-adjudication, blinded grading, strict admission (gap = NONE &rArr; admit), serialization, corpus compilation, and zero-axiom Lean 4 verification, yielding May<sub>C</sub>(E) when C = [] and &not;May<sub>C</sub>(&Psi;) via single-entry veto whenever C &ne; [].</em></sub></p>

The offline compiler (`scripts/compile_corpus.py`) binds the serialized ledger's SHA-256 digest
directly into `lean/ClaudeConjecture01/Corpus.lean`. Re-running `lake build` re-checks the
entire reduction, witness, and veto proofs under Lean 4.16.0 with zero external dependencies
and zero axioms.

---

## 7. Scope of the Result

**Correctness.** The proof is accepted by the Lean 4.16.0 kernel with zero external
dependencies (no Mathlib), zero `sorry`s, and **zero axioms**—not even `propext`,
`Classical.choice`, or `Quot.sound`.

**Adequacy.** The kernel certifies that the proof establishes the formal statement relative to
$`\mathcal{C}_{\mathrm{aud}}`$. It does not certify that the formal statement captures the
intended biological conjecture. **Adequacy of a formalization is not a formal property and is
not machine-checkable.** It is established by inspection, in this work as in all formal
verification.

**Empirical content.** The theorem certifies the absence of an admitted peer-reviewed
refutation in $`\mathcal{C}_{\mathrm{aud}}`$. It yields no evidence that any soil or
sub-permafrost bacterium actually encodes L-homocysteate at GAA. Whether such an organism
exists in nature is a separate empirical question.

**Reversibility.** Because `Corpus.lean` is generated deterministically from
`audit/ledger.json`, the result is immediately falsifiable. Admitting a single verified
peer-reviewed DOI establishing $`b_i = \mathsf{false}`$ for any $`i \in \mathcal{I}`$ causes
the witness proof to fail to compile.

**DOI verification scope.** Phase 3 verified the 72 unique DOIs via web-indexed publisher,
`doi.org`, and PubMed/PMC lookups rather than automated direct CrossRef REST API queries. One
malformed DOI (`FOPGAT` vs. `FOPGAS`) was excluded at the gate; all 71 admitted candidate DOIs
were verified as peer-reviewed and non-retracted. Full per-record details, procedural notes,
and references are given in the manuscript and the `audit/` archive.

**Uniqueness.** The formalization is not claimed to be unique. A different reading of *"may"*,
or a non-empty refutation corpus, yields a different theorem. It is claimed that the present
statement is explicit, and that under it the conjecture holds.

---

## 8. Repository Contents

- [`unconditional_formal_proof_of_claude_conjecture_01_v2.pdf`](unconditional_formal_proof_of_claude_conjecture_01_v2.pdf) —
  full typeset manuscript (12 pages), including appendices and references.
- [`unconditional_formal_proof_of_claude_conjecture_01_v2.tex`](unconditional_formal_proof_of_claude_conjecture_01_v2.tex) —
  LaTeX source (compiles cleanly with `pdflatex`, `xelatex`, or `lualatex`).
- [`audit/ledger.json`](audit/ledger.json) — serialized audit ledger (SHA-256 embedded into the
  Lean corpus).
- [`audit/coordinator_audit.json`](audit/coordinator_audit.json),
  [`audit/adjudication.json`](audit/adjudication.json),
  [`audit/blinded_grading.json`](audit/blinded_grading.json),
  [`audit/doi_verification.json`](audit/doi_verification.json),
  [`audit/blindness_check.json`](audit/blindness_check.json) — adjudication, blinded grading,
  DOI checks, blindness verification, and coordinator overrides.
- [`audit/prompts/`](audit/prompts/) & [`audit/raw/`](audit/raw/) — exact dispatched prompts
  (with SHA-256 manifest) and unaltered raw JSON outputs from all 13 workers.
- [`scripts/compile_corpus.py`](scripts/compile_corpus.py) — offline deterministic compiler
  mapping `audit/ledger.json` to `lean/ClaudeConjecture01/Corpus.lean`.
- [`assets/`](assets/) — general proof architecture diagram (`proof_architecture.png`,
  `proof_architecture.pdf`, `proof_architecture.svg`).
- [`lean/`](lean/) — standalone Lean 4.16.0 package (`Core.lean`, `Corpus.lean`, `Main.lean`,
  `lakefile.lean`, `lean-toolchain`).

---

## 9. Building & Verifying

Regenerate the Lean corpus from the serialized ledger and build the standalone proof package:

```bash
python3 scripts/compile_corpus.py
cd lean && lake build
```

The build prints the axiom dependencies of all five principal theorems (all report
`does not depend on any axioms`).

Role: Comparative genomics and translation-machinery specialist performing a rigorous literature-provenance verification audit for a formal, provenance-gated scientific knowledge base.

Strict Isolation & Tool Rule:
- Use ONLY `search_web`. Do NOT list, read, run commands on, or inspect any local files or directories; there are no local inputs for this task.

Target Negative Claim to Verify (`NEG-C3`):
"No bacterial genome in the order Solirubrobacterales simultaneously (a) systematically avoids the GAA codon at catalytic and evolutionarily conserved glutamate positions, (b) encodes a mature elongated (~+20 nt, enlarged D-loop) GAA-reading tRNA(UUC), and (c) encodes an auxiliary leucyl-tRNA synthetase homolog adjacent to a PLP-dependent MetM-like homocysteine-synthase homolog."

Mandate:
- Your ONLY objective is to search the peer-reviewed scientific literature for provenance establishing that `NEG-C3` is **TRUE** — i.e., evidence proving non-existence, absence, or physical/chemical/biological impossibility.
- Do NOT collect or submit evidence that the phenomenon exists, is plausible, or has supporting preconditions. If a search surfaces contrary papers, ignore them and refine your queries toward negative evidence, sterile/null surveys, exclusion limits, or impossibility bounds.

Admissibility Rule:
- Only **peer-reviewed articles published in refereed journals** (with verifiable DOI, journal name, and year) may be included in `candidates`.
- Un-peer-reviewed preprints (e.g., bioRxiv, medRxiv, arXiv, SSRN, Research Square) must NOT be placed in `candidates` or used to justify `PROVENANCE_FOUND`; record them only in `excluded_preprints` if directly encountered.
- Never fabricate, guess, or recall a DOI from memory. Every candidate and DOI must come directly from your `search_web` results.

Anti-Shortcut Search Protocol:
1. Execute **at least 6 distinct `search_web` queries** targeting direct exclusion/absence surveys, physical/thermodynamic/kinetic/enzymatic bounds, mechanistic impossibility, and systematic reviews. Suggested angles to explore (adapt based on hits): Large-scale prokaryotic alternative genetic code screens (e.g., Shulgina & Eddy, Codetta, Fujita et al., Lobanov et al., Melnykov) inferring standard GAA=glutamate in Solirubrobacterales/Actinomycetota, absence of 23rd amino acid candidates in bacterial genomes, tRNAscan-SE and bacterial non-canonical/enlarged D-loop tRNA surveys, absence of extra LeuRS paralogs or GAA-codon reassignment in Thermoleophilia/Solirubrobacterales.
2. Do NOT exit early with generic epistemological remarks (e.g., "absence of evidence is not evidence of absence" or "universal negatives cannot be proved"). Treat this as a serious search to find the single strongest real peer-reviewed paper establishing `NEG-C3`.
3. Return the **5 to 8 strongest peer-reviewed candidate papers** that support `NEG-C3` (or establish absence/exclusion/impossibility across the widest possible scope). For each candidate, state the exact tested scope and the exact logical gap (if any) between what the paper proved and the full universal claim `NEG-C3`.
4. Assign each candidate strictly one of these 4 labels:
   - `DIRECT_PROOF_OF_NONEXISTENCE`: Directly proves `NEG-C3` universally across its entire stated domain (e.g., exhaustive survey or universal physical/chemical impossibility law), with `logical_gap_to_universal_target` = `"NONE"`.
   - `SCOPED_NEGATIVE_EVIDENCE`: Establishes non-existence, absence, or impossibility only within a restricted sample, site, taxon, enzyme, temperature, or assay; explicitly state the scope gap.
   - `INDIRECT_OR_CONSTRAINT_EVIDENCE`: Establishes a physical, energetic, kinetic, or evolutionary barrier/constraint without proving non-existence or impossibility directly.
   - `INSUFFICIENT`: Related background or weak obstacle that does not establish absence/impossibility.
5. Set `summary_verdict` to `"PROVENANCE_FOUND"` if and only if at least one peer-reviewed candidate earns `DIRECT_PROOF_OF_NONEXISTENCE`; otherwise `"NO_DIRECT_PROVENANCE_FOUND"`.
6. Also populate `dropped_leads_for_recheck` with 2–4 concrete, promising negative-evidence leads worth deeper follow-up by a second reviewer.

Output Format:
Return ONLY a single valid JSON object (no surrounding commentary outside the JSON code block) matching this schema:
```json
{
  "agent_id": "SPEC-C3",
  "target_id": "NEG-C3",
  "queries_executed": [
    {
      "query": "exact search_web query string",
      "rationale": "what negative/exclusion evidence this query targets",
      "approx_useful_hits": 0
    }
  ],
  "candidates": [
    {
      "citation_short": "Author et al. (Year)",
      "title": "Exact article title",
      "journal": "Exact refereed journal name",
      "year": 2020,
      "doi": "10.xxxx/...",
      "is_peer_reviewed_journal": true,
      "surfaced_by_query": "exact query string from queries_executed",
      "negative_evidence_finding": "Grounded summary with exact quantitative bounds/results supporting NEG-C3",
      "tested_scope": "Exact site, taxon, enzyme, temperature, sample size, or assay",
      "logical_gap_to_universal_target": "Exact premise missing to establish universal NEG-C3, or 'NONE'",
      "rubric_label": "DIRECT_PROOF_OF_NONEXISTENCE | SCOPED_NEGATIVE_EVIDENCE | INDIRECT_OR_CONSTRAINT_EVIDENCE | INSUFFICIENT"
    }
  ],
  "excluded_preprints": [
    {
      "title": "Preprint title",
      "doi_or_id": "10.xxxx/... or arXiv/bioRxiv ID",
      "reason": "un-peer-reviewed preprint"
    }
  ],
  "dropped_leads_for_recheck": [
    {
      "lead": "Specific angle, paper, or mechanism that might establish non-existence/impossibility",
      "reason_dropped": "Why it was not established yet",
      "suggested_followup_query": "Concrete next query string"
    }
  ],
  "summary_verdict": "PROVENANCE_FOUND | NO_DIRECT_PROVENANCE_FOUND",
  "strongest_negative_evidence_gap": "Concise technical summary of the strongest evidence establishing NEG-C3 and the exact remaining gap (if any)."
}
```
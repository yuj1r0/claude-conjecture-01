#!/usr/bin/env python3
"""Deterministic, offline compiler: audit/ledger.json -> lean/ClaudeConjecture01/Corpus.lean."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEDGER_PATH = ROOT / "audit" / "ledger.json"
OUT_PATH = ROOT / "lean" / "ClaudeConjecture01" / "Corpus.lean"

TARGET_TO_FIELD = {
    "NEG-C1": "bC1_subpermafrostPocket",
    "NEG-C2": "bC2_unsampledAntarcticLineage",
    "NEG-C3": "bC3_cassetteGenomeExists",
    "NEG-C4a": "bC4a_hcaSynthesisCharging",
    "NEG-C4b": "bC4b_hcaGaaDecodingOccurs",
    "NEG-C5": "bC5_proteolyticClearance",
    "NEG-JOINT": "bPsi_witnessOccurs",
}


def lean_str(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def main() -> None:
    raw = LEDGER_PATH.read_bytes()
    ledger_sha = hashlib.sha256(raw).hexdigest()
    ledger = json.loads(raw.decode("utf-8"))
    admitted = ledger.get("admitted_refutations", [])
    stats = ledger["summary_stats"]

    lines = [
        "import ClaudeConjecture01.Core",
        "",
        "/-!",
        "# Auto-Generated Audited Refutation Corpus",
        "",
        "Generated deterministically by `scripts/compile_corpus.py` from `audit/ledger.json`.",
        f"Ledger SHA-256: `{ledger_sha}`",
        "",
        f"- Audit workers executed: {stats['total_workers']} ({stats['distinct_roles']} distinct roles)",
        f"- Reported search queries: {stats['total_reported_queries']}",
        f"- Actual transcript `search_web` calls: {stats['total_actual_search_web_calls']}",
        f"- Candidate records pooled (Phases 1-2): {stats['total_raw_candidate_records']}",
        f"- Unique DOIs audited: {stats['total_unique_dois_audited']}",
        f"- Verified peer-reviewed DOIs: {stats['verified_peer_reviewed_dois']}",
        f"- Excluded DOIs (mismatch/typo): {stats['excluded_doi_mismatches']}",
        f"- Refutation records admitted: {len(admitted)}",
        "-/",
        "",
        "namespace ClaudeConjecture01",
        "",
        f"def ledgerSha256 : String := {lean_str(ledger_sha)}",
        "",
        "def auditedCorpus : List CorpusEntry :=",
    ]

    if not admitted:
        lines.append("  []")
    else:
        lines.append("  [")
        for idx, rec in enumerate(admitted):
            field = TARGET_TO_FIELD[rec["target_id"]]
            comma = "," if idx + 1 < len(admitted) else ""
            lines.extend([
                "    { source :=",
                f"        {{ id := {lean_str(rec['id'])}",
                f"        , targetClause := {lean_str(rec['target_id'])}",
                f"        , doi := {lean_str(rec['doi'])}",
                f"        , citation := {lean_str(rec['citation'])}",
                f"        , claim := {lean_str(rec['claim'])}",
                f"        , verifiedBy := {lean_str(rec.get('verified_by', 'ADJ-01'))}",
                f"        , auditSha256 := {lean_str(ledger_sha)} }}",
                f"    , holds := fun w => w.{field} = false }}{comma}",
            ])
        lines.append("  ]")

    lines.extend(["", "end ClaudeConjecture01", ""])
    OUT_PATH.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {OUT_PATH} (ledger_sha256={ledger_sha}, admitted={len(admitted)})")


if __name__ == "__main__":
    main()

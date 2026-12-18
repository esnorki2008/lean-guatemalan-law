"""Build the English results summary from the checked Spanish tables."""
import argparse
import csv
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "summary.json"


def rows(name):
    with (ROOT / "datos" / f"{name}.tsv").open(encoding="utf-8", newline="") as source:
        return list(csv.DictReader(source, delimiter="\t", quoting=csv.QUOTE_NONE))


def counts(records, column, labels):
    totals = Counter(record[column] for record in records)
    unknown = totals.keys() - labels.keys()
    if unknown:
        raise ValueError(f"Untranslated values in {column}: {sorted(unknown)}")
    return {key: totals[label] for label, key in labels.items()}


def summary():
    coverage = rows("cobertura")
    reviews = rows("revision")
    forms = rows("formalizaciones")
    refs = rows("remisiones")
    headings = sum(int(row["encabezados"]) for row in coverage)
    covered = sum(int(row["con_reglas"]) for row in coverage)
    if headings != covered + len(forms):
        raise ValueError("Heading counts disagree with the simulation table")

    results = {"único sin marca": "one_unmarked_heading", "sin encabezado": "no_heading",
               "varias coincidencias": "multiple_headings", "destino marcado": "one_marked_heading"}
    groups = {"within_instrument": [], "across_instruments": []}
    for row in refs:
        same = row["origen"].split("/")[1] == row["destino"]
        groups["within_instrument" if same else "across_instruments"].append(row)

    return {
        "toolchain": (ROOT / "lean-toolchain").read_text(encoding="utf-8").strip(),
        "instruments": len(coverage),
        "source_files": sum(int(row["archivos"]) for row in coverage),
        "article_headings": headings,
        "headings_with_at_least_one_rule": covered,
        "heading_coverage_percent": round(100 * covered / headings, 2),
        "executable_rules": sum(int(row["reglas"]) for row in coverage),
        "outside_default_engine": {
            **counts(forms, "estado", {"hipótesis": "hypotheses", "bloqueo": "blocked"}),
            "simulation_branches": sum(int(row["reglas"]) for row in forms),
        },
        "candidate_checks": len(rows("controles")),
        "headings_with_candidate_checks": sum(int(row["con_controles"]) for row in coverage),
        "review": {
            "proposals": len(reviews),
            "rules_added": sum(int(row["reglas_motor"]) for row in reviews),
            "decisions": counts(reviews, "decision", {
                "incorporación parcial": "partially_incorporated",
                "solo histórica": "historical_only",
                "reserva documental": "held_for_source_concerns",
                "conservar en simulación": "simulation_only",
                "reformular": "rewrite",
                "verificar remisión o edición": "check_reference_or_edition",
                "cotejar texto o cita": "check_text_or_citation",
            }),
        },
        "cross_references": {
            "mentions": len(refs),
            "outcomes": counts(refs, "resultado", results),
            **{group: counts(items, "resultado", results) for group, items in groups.items()},
        },
        "headings_with_transcription_alerts": len(rows("alertas-texto")),
        "version_records": len(rows("vigencia")),
        "audit_cases": {row["id"]: row["teorema"] for row in rows("hallazgos")},
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Compare without writing")
    args = parser.parse_args()
    text = json.dumps(summary(), ensure_ascii=False, indent=2) + "\n"
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_text(encoding="utf-8") != text:
            raise SystemExit("Outdated summary.json. Run python scripts/summary.py")
    else:
        OUTPUT.write_text(text, encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()

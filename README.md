# Guatemalan Law in Lean 4

**English** · [Español](README.es.md) · [Findings](FINDINGS.md) · [Results in JSON](summary.json) · [Spanish source texts](leyes/INDEX.md) · [Reproduce the results](#quickstart)

This project turns **90 Guatemalan legal instruments** into searchable Lean 4 data. It connects **14,268 executable rules** to **10,814 of 13,013 article headings**. Each rule points back to a specific passage in a Spanish source file. You can change a fact, compare interpretations, and inspect the provisions behind each result.

The collection includes statutes, regulations, compilations, and historical editions. **83.10% coverage** means that at least one rule addresses part of a heading. A rule can cover a single condition or exception.

## Three headline results

1. **Four invoices, one procurement question.** Four invoices from Morales, Izabal, totaled **Q190,920.31**. Each fell below the Q90,000 threshold cited in the audit for fiscal year 2012. The filter flags the group when the invoices serve one purchasing need. If that link is unknown, the alert disappears. [Reproduce the calculation and inspect the evidence](FINDINGS.md#cor-01-four-invoices-in-morales).
2. **Two scales for converting a fine into days of imprisonment.** Both scales accept daily rates of **Q5–Q25** in whole quetzales. Only one scale accepts any given rate in **Q1–Q4 or Q26–Q100**. Lean proves both ranges for every nonnegative integer rate. [Penal Code Art. 55 and Code of Criminal Procedure Art. 499](FINDINGS.md#con-01-converting-fines-into-days-of-imprisonment).
3. **23 cross-references need a second look.** Of **677 extracted mentions**, 654 resolve to one unmarked heading, 13 have no matching heading and 10 have multiple candidates. A missed heading, an editorial note, or a numbering restart can trigger a warning. [See examples and the full breakdown](FINDINGS.md#cross-reference-audit).

## At a glance

| Measure | Result | Evidence |
|---|---:|---|
| Corpus | 90 instruments · 209 source files · 13,013 distinct headings | [Coverage by instrument](datos/cobertura.tsv) |
| Executable rules | 14,268 rules across 10,814 headings | [Article index](datos/articulos.tsv) |
| Outside the default engine | 2,068 hypotheses with 2,079 branches · 131 blocked records | [Simulation records](datos/formalizaciones.tsv) |
| Automatically extracted checks | 5,487 candidates across 3,922 headings | [Candidate checks](datos/controles.tsv) |
| Extracted references | 529 within one instrument · 148 across instruments | [Reference table](datos/remisiones.tsv) |
| Source review | 304 headings flagged for transcription review | [Text alerts](datos/alertas-texto.tsv) |
| Legal analysis | 8 audit cases · 9 records of changes affecting specific passages | [Cases](datos/hallazgos.tsv) · [Version history](datos/vigencia.tsv) |
| Proof audit | Axiom dependencies reported for 37 theorems and 1 recursive function | [Audit.lean](Audit.lean) |

Candidate checks can overlap with executable rules. The reference counts cover the patterns recognized by the extractor. The [verification program](Verificar.lean) checks the source wording and location of each extracted mention. The [summary generator](scripts/summary.py) reads the Spanish tables and produces [summary.json](summary.json) with English field names.

## Selected findings

| Question | Result under the stated assumptions | Lean source |
|---|---|---|
| How many votes decide an *antejuicio* in a 160-member Congress? | 106–54 leaves the matter pending. 107–53 reaches two thirds of the full membership. [Art. 17(k), (m)](FINDINGS.md#vac-01-a-vote-that-leaves-the-case-pending) | [Umbrales](Guatemala/Umbrales.lean) |
| When do two weekly daytime work limits disagree? | At exactly 45–48 whole hours, the 48-hour test passes and the 44-hour test fails. [Constitution Art. 102(g) and Labor Code Art. 116](FINDINGS.md#weekly-daytime-work) | [Umbrales](Guatemala/Umbrales.lean) |
| Can two stays double-count a delay? | Two stays covering days `[1, 5)` and `[3, 9)` account for 8 distinct days. [Amparo Act Arts. 33 and 46](FINDINGS.md#dil-01-overlapping-stays) | [DilacionesProcesales](Guatemala/Auditoria/DilacionesProcesales.lean) |
| Can a dated query use a later amendment? | The model excludes the Art. 82 amendment before December 7, 2024. [Organized Crime Act Art. 82](FINDINGS.md#cst-02-the-effective-date-of-an-amendment) | [Constitucionalidad](Guatemala/Auditoria/Constitucionalidad.lean) |
| What if the source still contains language struck down by a court? | The date filter admits only the specific environmental study requirement that was checked. [Mining Act Art. 20](FINDINGS.md#cst-01-partial-invalidation-in-the-mining-act) | [Vigencia](Guatemala/Reformas/Vigencia.lean) |

[All eight audit cases, additional proofs, and review decisions](FINDINGS.md) · [Original Spanish reports](PUBLICACION.md)

## What Lean checks

| Layer | Machine check | What still needs review |
|---|---|---|
| Source texts | Reconstruct all 209 Markdown texts, allowing for line endings. | Compare the transcriptions with the official publications. Some copies use OCR or secondary sources. |
| Article identity | Distinguish suffixes, repeated numbers, and transitional provisions. Check candidate targets against those keys. | Identify the intended provision where a citation lacks context. |
| Rules and proofs | Test conditions, exceptions, and boundary cases. Prove properties of the encoded definitions. | Check whether the premises capture the intended legal meaning and all relevant exceptions. |
| Versions | Require explicit support for the passage and date in the strict query mode. | Verify amendments, case law, and effective dates beyond the nine recorded changes. |
| Case decisions | Show supporting and opposing evidence for the facts supplied. | Establish the facts, weigh competing authorities, and decide the case. |

The default engine evaluates the editions in this repository. The [date-sensitive mode](Guatemala/Reformas/Vigencia.lean) currently admits just two narrowly defined readings. An unsupported query can remain unresolved. For legal decisions, consult the official texts and qualified Guatemalan counsel.

## Quickstart

Use [Lean 4.36.0](lean-toolchain) with Lake and Python 3.10 or later. The commands below use core Lean and the Python standard library. Run them from the repository root.

```sh
python scripts/generar.py --check
python scripts/probar_controles.py
python scripts/probar_cobertura.py
python scripts/summary.py --check
lake build
lake env lean --run Ejemplos.lean
lake env lean --run Verificar.lean
lake env lean --run Audit.lean
```

On Windows, if Elan cannot locate its installation in your user profile, run `$env:ELAN_HOME = "$HOME\.elan"` in PowerShell. The command output, rule identifiers, and statutory texts remain in Spanish.

### Reproduce the invoice example

After building the project, save this snippet as `Example.lean` and run `lake env lean Example.lean`. Amounts use integer centavos, with 100 centavos per quetzal.

```lean
import Guatemala
open Guatemala

#eval Morales.importes.sum         -- 19092031
#eval Morales.alerta (some true)   -- true, one shared need
#eval Morales.alerta (some false)  -- false, independent needs
#eval Morales.alerta none          -- false, the link is unknown
```

The last two inputs produce the same Boolean. In the third scenario the auditor still needs the purchase requests and supporting records. The [example module](Guatemala/CasosDocumentados/Morales.lean) also checks the one-cent difference between Q90,000.00 and Q90,000.01.

## Explore the repository

| Path | Contents |
|---|---|
| [Guatemala/Textos](Guatemala/Textos) · [leyes](leyes/INDEX.md) | One Lean text module per instrument and the corresponding Spanish transcriptions |
| [Guatemala/Reglas](Guatemala/Reglas) · [Guatemala/Motor](Guatemala/Motor) | Rules, vocabulary, and evidence tracing. The [query guide](MOTOR.md) covers both modes. |
| [Guatemala/Formalizacion](Guatemala/Formalizacion) · [Guatemala/Logica](Guatemala/Logica) | Opt-in hypotheses, documented blocks, and extracted candidate checks |
| [Guatemala/Auditoria](Guatemala/Auditoria) · [Guatemala/CasosDocumentados](Guatemala/CasosDocumentados) | Proofs linked to audit questions, historical data, and synthetic examples |
| [Guatemala/Reformas](Guatemala/Reformas) · [Guatemala/Jurisprudencia](Guatemala/Jurisprudencia) | Changes to specific passages and their supporting sources |
| [datos](datos) · [scripts](scripts) | UTF-8 tab-separated exports, generators, and checks. Join article, review, and simulation tables on `origen` (file and line). |

### Sources and corrections

The [Spanish overview](README.es.md) describes provenance, including 15 copies and 121 individual additions from [lexifina/guatemala-law](https://github.com/lexifina/guatemala-law). The original PDF and TXT files are kept separately. To report a discrepancy, include the instrument, article, edition, file, line, and a public source. See the [contribution guide in Spanish](CONTRIBUTING.md).

---

Inspired by [Mexican Law in Lean 4](https://github.com/CoyStan/lean-mexican-law) by CoyStan.

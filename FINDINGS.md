# Findings from Guatemalan Law in Lean 4

[Project overview](README.md) · [Machine-readable results](summary.json) · [Hallazgos en español](HALLAZGOS.md) · [Auditoría en español](AUDITORIA.md)

The examples below separate the text in the repository, the assumptions supplied to Lean, and the result of the calculation or proof. Article links lead to Spanish transcriptions. English names and explanations are provided for navigation. The collection includes older editions and incomplete texts.

## Eight audit cases

The IDs match the [audit register](datos/hallazgos.tsv). Each row in that register names a theorem, its assumptions, the sources, and a proposal for discussion. The cases include mathematical comparisons, historical examples, and a proposed review procedure. They do not constitute eight confirmed legal defects.

| ID | Question | Type of result |
|---|---|---|
| [COR-01](#cor-01-four-invoices-in-morales) | Can separate purchases hide a threshold crossing? | Historical example and arithmetic check |
| [CON-01](#con-01-converting-fines-into-days-of-imprisonment) | Which daily rates fit both scales? | Exact range proof |
| [VAC-01](#vac-01-a-vote-that-leaves-the-case-pending) | Can a valid vote leave an immunity case undecided? | Vote threshold and state transition |
| [IMP-01](#imp-01-eligibility-for-commutation) | When do two readings of commutation conflict? | Conditional result |
| [DIL-01](#dil-01-overlapping-stays) | How much time did overlapping stays actually cover? | Interval arithmetic |
| [CPT-01](#cpt-01-protection-orders-and-official-acts) | Can urgent protection and independent review proceed together? | Synthetic scenario |
| [CST-01](#cst-01-partial-invalidation-in-the-mining-act) | What remains usable after partial invalidation? | Passage-specific filter |
| [CST-02](#cst-02-the-effective-date-of-an-amendment) | Can the engine apply a change too early? | Effective-date check |

### COR-01 Four invoices in Morales

The [Comptroller General’s audit of Morales, Izabal, fiscal year 2012, printed p. 29](https://www.contraloria.gob.gt/imagenes/i_docs/DM_012/archivos/parte2/IZABAL/MORALES.pdf#page=38) lists four consecutive invoices from the same supplier on August 15, 2012. All four appear under road improvements, program 13, budget line 262.

| Invoice | Amount including VAT |
|---|---:|
| 2586 | Q53,270.31 |
| 2587 | Q61,385.00 |
| 2588 | Q31,005.00 |
| 2589 | Q45,260.00 |
| **Total for these four invoices** | **Q190,920.31** |

**The edition matters.** The local copy of the [State Procurement Act, Art. 38](leyes/ley-de-contrataciones-del-estado/ley-completa.md#L361) contains an older Q30,000 threshold. The [audit criterion on p. 30](https://www.contraloria.gob.gt/imagenes/i_docs/DM_012/archivos/parte2/IZABAL/MORALES.pdf#page=39) cites the amendment under Decree 27-2009 and uses an amount exceeding Q90,000. The example therefore tests the first centavo above the limit, Q90,000.01.

| Relationship assumed between the purchases | Filter output | What to check next |
|---|---|---|
| One shared need | `true` | Examine whether the purchases should have been considered together. |
| Independent needs | `false` | Check the basis for treating them separately. |
| Unknown | `false` | Obtain the requests and procurement plans. The filter cannot tell this case apart from independent needs. |

The [general theorem](Guatemala/Auditoria/Corrupcion.lean) covers two positive amounts below an inclusive threshold for a shared need. The [four-invoice example](Guatemala/CasosDocumentados/Morales.lean) checks the sum, all three inputs, and two tests one centavo apart. [Run the example](README.md#reproduce-the-invoice-example).

The municipality attributed the purchases to different projects. The auditors upheld the finding and recorded Q47,173.80 in sanctions for the **broader set of transactions** in the [report, pp. 31–32](https://www.contraloria.gob.gt/imagenes/i_docs/DM_012/archivos/parte2/IZABAL/MORALES.pdf#page=40). The four-invoice calculation alone cannot establish an intent to evade procurement procedures. See the historical [State Procurement Act, Art. 81](leyes/ley-de-contrataciones-del-estado/ley-completa.md#L677) and [1992 implementing regulation, Art. 55](leyes/reglamento-de-la-ley-de-contrataciones-del-estado-1992/ley-completa.md#L557).

### CON-01 Converting fines into days of imprisonment

The [Penal Code, Art. 55](leyes/codigo-penal/01-libro-primero-parte-general.md#L517) and [Code of Criminal Procedure, Art. 499](leyes/codigo-procesal-penal/05-libro-quinto-ejecucion.md#L67) give different daily conversion scales in the editions examined.

| Whole quetzales per day | Penal Code | Code of Criminal Procedure |
|---|---|---|
| Q1–Q4 | Outside | Inside |
| Q5–Q25 | Inside | Inside |
| Q26–Q100 | Inside | Outside |

[`Multa.interseccion` and `Multa.discrepancia`](Guatemala/Umbrales.lean) prove the exact overlap and difference. For example, Q50 per day passes only the Penal Code test. Whether conversion is available at all and which provision governs require a separate legal analysis.

### VAC-01 A vote that leaves the case pending

An *antejuicio* is a preliminary proceeding concerning whether a protected official may face criminal proceedings. The model of the [Antejuicio Act, Art. 17(k) and (m)](leyes/ley-en-materia-de-antejuicio/ley-completa.md#L211) uses two thirds of **all members of Congress** in either direction.

For a 160-member chamber, [`Antejuicio.ejemplo_160`](Guatemala/Umbrales.lean) checks four outcomes. A 106–54 vote leaves the file available to the full chamber. A 107–53 vote grants the request, 53–107 rejects it, and 107–54 is impossible because the total exceeds 160.

[`espera_sin_plazo`](Guatemala/Auditoria/VaciosLegales.lean) proves that the pending state persists for any number of days when the model has no new vote or expiry event. Identifying a gap in the law would also require reviewing scheduling and recess provisions, including [Art. 18](leyes/ley-en-materia-de-antejuicio/ley-completa.md#L219). The [September 11, 2017 congressional record](https://www.congreso.gob.gt/assets/uploads/info_legislativo/diario_de_sesiones/1525713744_Diario%20final%20so%2061_11-09-2017.pdf#page=56) provides legislative context.

### IMP-01 Eligibility for commutation

A broad reading of [Decree 10-2019, Art. 6, adding Art. 491 Sexies](leyes/ley-de-aceptacion-de-cargos/ley-completa.md#L31) raises a question about the exclusion in [Penal Code Art. 51](leyes/codigo-penal/01-libro-primero-parte-general.md#L483), as amended by the [Anti-Corruption Act, Art. 3](leyes/ley-contra-la-corrupcion/ley-completa.md#L41).

[`choque_conmuta_iff`](Guatemala/Auditoria/Impunidad.lean) characterizes the modeled conflict exactly. The defendant accepts the charges, the final sentence is at most 60 months, the offense is against public administration, and the broad reading is enabled. Removing any one condition clears this particular flag. The model leaves the interpretation open.

### DIL-01 Overlapping stays

To measure delay in an *amparo* proceeding, start with documented periods during which the same case actually stopped. The model treats each interval as including its first day and excluding its end day. Two intervals `[1, 5)` and `[3, 9)` cover **8 days**. Adding their lengths directly gives 10 because days 3 and 4 appear twice.

[`demora_solapada`](Guatemala/Auditoria/DilacionesProcesales.lean) proves the result for ordered endpoints `a ≤ c ≤ b ≤ d`. The measure cannot establish bad faith or tell whether filing an application caused a stay. See the [Amparo Act, Art. 33](leyes/ley-de-amparo-exhibicion-personal-y-de-constitucionalidad/02-titulo-dos-amparo.md#L221) and [Art. 46](leyes/ley-de-amparo-exhibicion-personal-y-de-constitucionalidad/02-titulo-dos-amparo.md#L289).

### CPT-01 Protection orders and official acts

A [synthetic scenario](Guatemala/CasosDocumentados/Proteccion.lean) asks what to do when a protection order covers a specific official act and there is an urgent risk. The proposed procedure preserves the order, prioritizes urgent assistance, requests independent review, and flags possible interference. Changing only whether someone complained about a participant leaves the risk assessment and scope of the order unchanged.

The proposal separates the safety assessment from the review of authority for each act. It grants no power to override an order, suspend an entire case, or determine liability. The [Spanish draft](AUDITORIA.md#propuesta-para-discusión-legislativa) cites the [Act against Femicide, Arts. 7 and 9](leyes/ley-contra-el-femicidio/ley-completa.md#L71), [Domestic Violence Act, Art. 7](leyes/ley-contra-la-violencia-intrafamiliar/ley-completa.md#L33), [Constitution, Art. 251](leyes/constitucion-politica/05-titulo-v-estructura-y-organizacion-del-estado.md#L213), [Code of Criminal Procedure, Art. 289](leyes/codigo-procesal-penal/02-libro-segundo-el-procedimiento-comun.md#L41), and [Electoral Act, Art. 217](leyes/ley-electoral-y-de-partidos-politicos/09-libro-cuatro-titulo-unico-desarrollo-del-proceso-electoral.md#L273).

### CST-01 Partial invalidation in the Mining Act

The local copy of the [Mining Act, Arts. 19 and 20](leyes/ley-de-mineria/ley-completa.md#L187) still contains language about approval through administrative silence. The [court record encoded for case 1491-2007](Guatemala/Jurisprudencia/CC1491.lean) tracks seven partial exclusions from June 20, 2008, and separately records a prior change affecting [Art. 86](leyes/ley-de-mineria/ley-completa.md#L737) whose original date remains unresolved. See the [judgment, orders I–III](https://www.infoiarna.org.gt/rediarna/2008/Red%20IARNA_31%2810%29/adjuntos/sentencia_ley_mineria.pdf#page=25) and the [Amparo Act, Arts. 140–141](leyes/ley-de-amparo-exhibicion-personal-y-de-constitucionalidad/04-titulo-cuatro-constitucionalidad-de-las-leyes.md#L155).

The [date-sensitive filter](Guatemala/Reformas/Vigencia.lean) admits the exact rule requiring an environmental impact study for a mining exploitation license under [Art. 20](leyes/ley-de-mineria/ley-completa.md#L191). Sharing an article number does not give other conclusions the same support.

### CST-02 The effective date of an amendment

The local [Organized Crime Act, Art. 82](leyes/ley-contra-la-delincuencia-organizada/ley-completa.md#L369) predates [Decree 34-2024](https://www.congreso.gob.gt/noticias_congreso/12474/). The [amendment model](Guatemala/Reformas/Decreto34.lean) captures only the exclusion of political organizations from this provision. [`reforma_no_anticipada`](Guatemala/Auditoria/Constitucionalidad.lean) proves that the change cannot apply before the recorded effective date of [December 7, 2024](https://agn.gt/reforma-a-la-ley-contra-la-delincuencia-organizada-entrara-en-vigor-este-sabado/).

The model leaves open the treatment of earlier proceedings and the separate electoral regime, including [Electoral and Political Parties Act, Art. 92](leyes/ley-electoral-y-de-partidos-politicos/03-libro-dos-titulo-dos-partidos-politicos.md#L911).

## Cross-reference audit

The [extractor](scripts/generar.py) identifies individual references using conservative text patterns. [Lean checks](Verificar.lean) that each extracted phrase occurs on its recorded source line. The [classifier](Guatemala/Auditoria.lean) then matches the instrument, article number, and suffix.

| Result | Within one instrument | Across instruments | Total |
|---|---:|---:|---:|
| One unmarked heading | 514 | 140 | 654 |
| No matching heading | 12 | 1 | 13 |
| Multiple possible headings | 3 | 7 | 10 |
| One heading marked repealed or suppressed | 0 | 0 | 0 |
| **All extracted mentions** | **529** | **148** | **677** |

The [23 warnings](datos/remisiones.tsv) count mentions, including repetitions. An unmarked heading has no recognized repeal or suppression marker in this copy. Its legal status still requires verification.

- **Possible transcription problem.** [Labor Code Art. 151](leyes/codigo-de-trabajo/03-titulo-cuarto-trabajo-sujeto-a-regimenes-especiales.md#L69) references `7768`. A footnote may have merged with the number. The transcription retains the literal text.
- **Missing destination.** [Anti-Corruption Act Art. 24](leyes/ley-contra-la-corrupcion/ley-completa.md#L181) amends Penal Code Art. 442 Bis. The [Penal Code index](leyes/codigo-penal/index.md) lacks that heading.
- **Two destinations.** A note within [Labor Code Art. 92](leyes/codigo-de-trabajo/02-titulo-tercero-salario-jornadas-y-descansos.md#L36) cites constitutional Art. 4. The number occurs in both the [main text](leyes/constitucion-politica/02-titulo-ii-derechos-humanos.md#L13) and the [transitional provisions](leyes/constitucion-politica/08-titulo-viii-disposiciones-transitorias-y-finales.md#L21).
- **A recovered reference.** [Labor Code Art. 148](leyes/codigo-de-trabajo/03-titulo-cuarto-trabajo-sujeto-a-regimenes-especiales.md#L57) now resolves to [Art. 201](leyes/codigo-de-trabajo/04-titulo-quinto.md#L42) after a secondary source supplied the missing heading.

## Additional numerical comparisons

### Weekly daytime work

The [Constitution, Art. 102(g)](leyes/constitucion-politica/02-titulo-ii-derechos-humanos.md#L579) gives 44 hours and the first paragraph of [Labor Code Art. 116](leyes/codigo-de-trabajo/02-titulo-tercero-salario-jornadas-y-descansos.md#L145) gives 48. [`Jornada.diferencia_topes_diurnos`](Guatemala/Umbrales.lean) isolates the disagreement at **45 through 48 whole hours**. Article 116 also describes a normal 45-hour week, a 48-hour pay equivalence and exceptions. The comparison alone cannot determine overtime or wages.

### Presidential majority

For the [Electoral and Political Parties Act, Art. 201](leyes/ley-electoral-y-de-partidos-politicos/09-libro-cuatro-titulo-unico-desarrollo-del-proceso-electoral.md#L83), [two numerical readings](Guatemala/Mayoria.lean) agree for every even total. For `2k + 1` valid votes, `k + 1` exceeds half but falls short of exactly half plus one. With 101 valid votes, the respective minimums are 51 and 52. The proof compares formulas and leaves the choice of legal interpretation open.

## Review of 2,724 initially uncovered headings

Of these headings, 131 had documented blocks and 2,593 had proposed interpretations. The review added **1,192 rules for 525 headings** to the default engine. Those rules are already included in the 14,268 total. The remaining **2,199 headings** consist of the 131 blocks and 2,068 hypotheses.

| Outcome for the 2,068 hypotheses | Count |
|---|---:|
| Historical edition only | 598 |
| Held back over source concerns | 7 |
| Retain for simulation only | 305 |
| Rewrite the proposal | 797 |
| Check the reference or edition | 241 |
| Check the text or citation | 120 |

The last four rows comprise the [1,463 individually reviewed proposals](REVISION_INDIVIDUAL.md). The [simulation model](Guatemala/Formalizacion/Modelo.lean) requires explicit acceptance of each hypothesis and, where applicable, its historical edition. Blocked records cannot produce rules. See the [decision log](datos/revision.tsv), [review method](REVISION.md), and [list of headings outside the engine](COBERTURA_PENDIENTE.md).

import Guatemala.Auditoria.Ficha
import Guatemala.Reformas.Vigencia

namespace Guatemala.Auditoria

open Vigencia Std.Time

/-- El cambio de versión solo puede alimentar la consulta una vez alcanzada su fecha. -/
theorem reforma_no_anticipada (d : PlainDate)
    (h : d.toEpochDay.val < Reformas.decreto34.desde.toEpochDay.val) :
    Reformas.decreto34.cubre d = false := by
  simp [Cambio.cubre, Int.not_le.mpr h]

def mineria : Hallazgo := {
  id := "CST-01"
  titulo := "Persistencia de frases declaradas inconstitucionales en una copia"
  normas := [art .mineria 19, art .mineria 20, art .mineria 21, art .mineria 24,
    art .mineria 27, art .mineria 75, art .mineria 81, art .mineria 86,
    art .amparo 140, art .amparo 141]
  prueba := certificar ``Vigencia.fragmento_excluido Vigencia.fragmento_excluido
  supuesto := "Ante una baja parcial, el filtro impide usar otra consecuencia distinta de la exigencia cotejada del estudio ambiental."
  vigencia := "Siete exclusiones parciales desde 2008-06-20. Art. 86 con pérdida de vigencia previa de la exención y fecha original sin precisar."
  antecedente := "Corte de Constitucionalidad, expediente 1491-2007, resolutivos I a III."
  fuentes := [Jurisprudencia.fallo1491, Jurisprudencia.publicacion1491, Jurisprudencia.compilacionMEM]
  entidades := ["Corte de Constitucionalidad", "Ministerio de Energía y Minas"]
  impacto := "La copia permite leer aceptación por silencio en los arts. 19 y 20 aun después de la expulsión de esa frase."
  propuesta := "Publicar versiones consolidadas con fechas y anotar los efectos por fragmento, conservando la edición de origen."
}

def suspension82 : Hallazgo := {
  id := "CST-02"
  titulo := "Suspensión de inscripciones con una versión anterior del artículo 82"
  normas := [art .delincuenciaOrganizada 82, art .electoral 92]
  prueba := certificar ``reforma_no_anticipada reforma_no_anticipada
  supuesto := "La exclusión de organizaciones políticas se aplica solo al alcance del art. 82 y desde la reforma."
  vigencia := "Decreto 34-2024 desde 2024-12-07. Síntesis parcial, sin resolver el régimen electoral ni la situación de expedientes previos."
  antecedente := "Observaciones de la CIDH en 2023, comunicado 207. No se les atribuye efecto de sentencia."
  fuentes := Reformas.decreto34.fuentes ++ ["https://oas.org/es/CIDH/jsForm/?File=%2Fes%2Fcidh%2Fprensa%2Fcomunicados%2F2023%2F207.asp"]
  entidades := ["Juzgado penal", "Autoridad electoral"]
  impacto := "Aplicar una edición ajena a la fecha del acto cambia el análisis de competencia y alcance."
  propuesta := "Exigir identificar versión, fecha del acto, autoridad competente y régimen especial en la motivación."
}

end Guatemala.Auditoria

import Guatemala.Auditoria.Ficha
import Guatemala.CasosDocumentados.Proteccion

namespace Guatemala.Auditoria

def proteccion : Hallazgo := {
  id := "CPT-01"
  titulo := "Compatibilidad de una orden de protección con una diligencia oficial"
  normas := [art .femicidio 7, art .femicidio 9, art .violenciaIntrafamiliar 7,
    art .constitucion 251, art .procesalPenal 289, art .electoral 217]
  prueba := certificar ``Proteccion.concurrencia Proteccion.concurrencia
  supuesto := "Caso sintético. Orden que alcanza un acto y riesgo afirmativo. Se preservan la protección y la revisión independiente."
  vigencia := "Propuesta de protocolo. El art. 9 menciona la denuncia en el ámbito privado. No se extrapola automatismo a la actuación pública."
  antecedente := "Sin expediente individual. Se presupone la orden como dato, sin inferir su validez de una denuncia."
  entidades := ["Órgano de protección", "Órgano investigador", "Autoridad competente para revisar la medida"]
  impacto := "Una restricción ambigua puede afectar una diligencia. Una investigación oficial también puede coexistir con violencia real."
  propuesta := "Precisar actos y canales alcanzados, preservar la atención urgente y pedir revisión independiente sin paralizar automáticamente toda la causa."
}

end Guatemala.Auditoria

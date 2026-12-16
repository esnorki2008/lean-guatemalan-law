import Guatemala.Auditoria.Ficha
import Guatemala.Umbrales

namespace Guatemala.Auditoria

def escalas : Hallazgo := {
  id := "CON-01"
  titulo := "Escalas distintas para la conversión de multa"
  normas := [art .penal 55, art .procesalPenal 499]
  prueba := certificar ``Multa.discrepancia Multa.discrepancia
  supuesto := "Mismo supuesto de conversión y cantidades enteras de quetzales por día. Los intervalos difieren en 1–4 y 26–100."
  vigencia := "Comparación de copias. Pendiente resolver especialidad, sucesión temporal y ámbito."
  antecedente := "Sin fallo incorporado sobre la preferencia entre las dos escalas."
  entidades := ["Órgano sentenciador", "Juzgado de ejecución"]
  impacto := "Una misma cuota puede superar solo una de las dos pruebas numéricas."
  propuesta := "Precisar en ambos códigos el ámbito y la fecha de aplicación de cada escala, con remisión recíproca."
}

end Guatemala.Auditoria

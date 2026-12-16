import Guatemala.Consultas

namespace Guatemala.Auditoria

/-- Señales reproducibles de revisión humana. No modifican los originales ni deciden vigencia. -/
def indiciosTexto (a : Articulo) : List String := Id.run do
  let mut avisos := #[]
  let t := a.texto
  if t.contains "�" || t.contains "Ã" || t.contains "Â" then
    avisos := avisos.push "posible daño de codificación"
  if t.contains "ﬁ" || t.contains "ﬂ" then
    avisos := avisos.push "ligadura que dificulta búsqueda"
  if t.contains "_" || t.contains "?" then
    for palabra in t.splitToList (·.isWhitespace) do
      if palabra.contains "_" && palabra.toList.any Char.isAlpha then
        avisos := avisos.push "guion bajo en palabra o referencia"
        break
      if palabra.contains "?" && !palabra.endsWith "?" && palabra.toList.any Char.isAlpha then
        avisos := avisos.push "interrogación interna"
        break
  let cuerpo := ((t.splitOn "\n").drop 1).find? (!·.trimAscii.isEmpty)
  if let some s := cuerpo then
    if ["bis.", "ter.", "quater.", "quáter."].any (fun p => s.trimAscii.toString.toLower.startsWith p) then
      avisos := avisos.push "posible sufijo en el cuerpo"
  if t.contains "7768 de este Código" then avisos := avisos.push "posible llamada de nota unida"
  return avisos.toList

def tablaTexto (rs : List Regla) : String := Id.run do
  let mut lineas := #["origen\tartículo\treglas_asociadas\tindicios"]
  for a in articulos do
    let alertas := indiciosTexto a
    unless alertas.isEmpty do
      let n := (rs.filter (·.origen.cita == a.cita)).length
      lineas := lineas.push s!"{a.fuente.archivo}#L{a.linea}\t{a.cita.numero}\t{n}\t{String.intercalate " | " alertas}"
  return String.intercalate "\n" lineas.toList ++ "\n"

end Guatemala.Auditoria

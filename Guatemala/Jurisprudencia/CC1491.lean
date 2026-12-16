import Guatemala.Reformas.Modelo
import Guatemala.Textos.Mineria

namespace Guatemala.Jurisprudencia

open Std.Time Vigencia

def fallo1491 := "https://www.infoiarna.org.gt/rediarna/2008/Red%20IARNA_31%2810%29/adjuntos/sentencia_ley_mineria.pdf#page=25"
def publicacion1491 := "https://sustainabledevelopment.un.org/dsd_aofw_ni/ni_pdfs/NationalReports/guatemala/mining.pdf#page=15"
def compilacionMEM := "https://site.mem.gob.gt/wp-content/uploads/2020/12/Ley_Miner%C3%ADa_Reglamento-DGM-04.pdf#page=13"

private def parcial (art : Articulo) (ancla alcance : String) : Cambio :=
  let p := date("2008-06-19")
  { articulo := art, tipo := .inconstitucionalidadParcial
    instrumento := "CC 1491-2007, resolutivos I y III"
    publicacion := p, desde := efectoGeneral p none
    ancla, alcance, fuentes := [fallo1491, publicacion1491, compilacionMEM] }

/-- Anclas de las copias locales. El inciso 75 d se identifica por su inicio. -/
def cc1491 : List Cambio :=
  let fondo := "e ilimitadamente en la profundidad del subsuelo"
  let profundidad := "Excluir la profundidad ilimitada"
  [parcial Mineria.art19 "Transcurrido dicho plazo sin resolverse, se tendrá por aceptado dicho estudio"
      "Silencio en el estudio de mitigación",
   parcial Mineria.art20 "Transcurrido dicho plazo sin resolverse se tendrá por aceptado el estudio"
      "Silencio en el estudio de impacto ambiental",
   parcial Mineria.art21 fondo profundidad, parcial Mineria.art24 fondo profundidad,
   parcial Mineria.art27 fondo profundidad,
   parcial Mineria.art75 "d) Descargar las aguas" "Inciso d completo",
   parcial Mineria.art81 "en lo posible" "Calificación del deber de evitar el desperdicio",
   -- El resolutivo II desestima por falta de vigencia. La fecha de baja real es anterior.
   { (parcial Mineria.art86 "libre de tasas y derechos arancelarios"
       "Baja previa. Fecha original pendiente, se bloquea el uso del texto sin cotejo")
       with tipo := .sinVigenciaPrevia, instrumento := "CC 1491-2007, resolutivo II"
            desde := date("2008-06-19") }]

end Guatemala.Jurisprudencia

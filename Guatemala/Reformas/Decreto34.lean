import Guatemala.Reformas.Modelo
import Guatemala.Textos.DelincuenciaOrganizada

namespace Guatemala.Reformas

open Std.Time Vigencia

def decreto34 : Cambio := {
  articulo := DelincuenciaOrganizada.art82
  tipo := .reforma
  instrumento := "Decreto 34-2024, reforma del art. 82 del Decreto 21-2006"
  publicacion := date("2024-12-06")
  desde := date("2024-12-07")
  ancla := "Suspensión provisional de las inscripciones de las personas jurídicas"
  alcance := "Sustituye la redacción anterior. Se modela solo la exclusión de organizaciones políticas."
  fuentes := ["https://www.congreso.gob.gt/noticias_congreso/12474/2024/",
    "https://agn.gt/reforma-a-la-ley-contra-la-delincuencia-organizada-entrara-en-vigor-este-sabado/"]
}

/-- Lectura limitada de la nueva versión. La cita identifica el artículo afectado.
    El fundamento adicional del enunciado está en decreto34, no en su transcripción antigua. -/
def exclusion82 : Regla :=
  ⟨decreto34.articulo, [.hecho "organizacionPolitica"], .niega, "aplicacionArt82"⟩

end Guatemala.Reformas

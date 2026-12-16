import Guatemala.Motor.Inventario
import Guatemala.Motor.Diccionario

namespace Guatemala.Motor

private def indice := Std.HashSet.ofList (vocabulario.splitOn "\n")

def conocido (rol : Rol) (s : String) : Bool :=
  !s.isEmpty && indice.contains (fila rol s)

/-- Los alias se aplican únicamente a la entrada externa y dentro del mismo rol. -/
def aliasEntrada : List (Rol × String × String) :=
  [(.hecho, "sociedad anónima", "sociedadAnonima"),
   (.cantidad, "edad en años cumplidos", "edadCumplida"),
   (.objeto, "mayoría de edad", "mayoriaDeEdad")]

structure Clave (rol : Rol) where
  nombre : String
  valida : conocido rol nombre = true
  deriving Repr

def clave (rol : Rol) (texto : String) : Except String (Clave rol) :=
  let s := texto.trimAscii.toString
  let nombre := ((aliasEntrada.find? fun (r, k, _) => r == rol && k == s).map (·.2.2)).getD s
  if h : conocido rol nombre = true then .ok ⟨nombre, h⟩
  else .error s!"{rol.etiqueta} desconocido «{s}». Consulte datos/vocabulario.tsv."

structure EntradaCaso where
  hechos : List (Clave .hecho) := []
  negativos : List (Clave .hecho) := []
  cantidades : List (Clave .cantidad × Nat) := []
  lecturas : List (Clave .lectura) := []
  deriving Repr

def validar (c : Caso) : Except String EntradaCaso := do
  let hechos ← c.hechos.mapM (clave .hecho)
  let negativos ← c.negativos.mapM (clave .hecho)
  let cantidades ← c.cantidades.mapM fun (k, n) => do return (← clave .cantidad k, n)
  let lecturas ← c.lecturas.mapM (clave .lectura)
  return { hechos, negativos, cantidades, lecturas }

def EntradaCaso.caso (c : EntradaCaso) : Caso :=
  { hechos := c.hechos.map (·.nombre), negativos := c.negativos.map (·.nombre)
    cantidades := c.cantidades.map fun (k, n) => (k.nombre, n)
    lecturas := c.lecturas.map (·.nombre) }

def validarReglas (rs : List Regla) : Except String Unit := do
  for r in rs do
    for (rol, k) in nombres r do
      unless conocido rol k do
        throw s!"{r.origen.fuente.archivo}#L{r.origen.linea} · {rol.etiqueta} desconocido «{k}»"

end Guatemala.Motor

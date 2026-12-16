import Guatemala.Logica.Datos
import Guatemala.Consultas

namespace Guatemala.Logica

private def porArticulo : Std.HashMap Cita (List Control) :=
  controles.foldr (fun c m => m.insert c.origen.cita (c :: m.getD c.origen.cita [])) {}

/-- Mantiene separadas las cláusulas y las diferentes escalas de un artículo. -/
def controlesDe (id : Cita) : List Control := porArticulo.getD id []

def Control.esRango (c : Control) : Bool :=
  match c.lectura with
  | .rango .. => true
  | _ => false

def Control.tipo (c : Control) : String :=
  match c.lectura with
  | .rango u a b => s!"{repr u} [{a}, {(b.map toString).getD "∞"}]"
  | .clausula m .. => reprStr m

def Control.ubicacion (c : Control) : String :=
  s!"{c.origen.fuente.archivo}#L{c.linea}"

/-- Comprobar la referencia a la frase, incluidos número de línea y fragmentos.
    Una coincidencia textual no certifica que la interpretación sea la adecuada. -/
def Control.trazable (c : Control) : Bool :=
  let a := c.origen
  let lineas := a.texto.splitOn "\n"
  a.marca == .sinVerificar && a.linea < c.linea &&
    ((lineas[c.linea - a.linea]?).any (·.contains c.literal)) &&
    !c.objeto.isEmpty && c.literal.contains c.operador &&
    match c.lectura with
    | .rango _ a b => !c.operador.isEmpty && b.all (a <= ·)
    | .clausula m pre sujeto salvedad =>
      (m != .consecuencia || !pre.isEmpty) &&
      [pre, sujeto, c.objeto, salvedad].all (fun s => s.isEmpty || c.literal.contains s)

def tablaControles : String := Id.run do
  let mut filas := #["origen\tartículo\tcontrol\tcondición\tcontexto\toperador\tobjeto\texcepción\tfrase"]
  for c in controles do
    let (pre, sujeto, salvedad) := match c.lectura with
      | .clausula _ x y z => (x,y,z)
      | _ => ("","","")
    let cabecera := (c.origen.texto.splitOn "\n").headD ""
    let campos := [c.ubicacion,(cabecera.drop 7).toString,c.tipo,pre,sujeto,c.operador,c.objeto,salvedad,c.literal]
    filas := filas.push (String.intercalate "\t" (campos.map (·.replace "\t" " ")))
  return String.intercalate "\n" filas.toList ++ "\n"

end Guatemala.Logica

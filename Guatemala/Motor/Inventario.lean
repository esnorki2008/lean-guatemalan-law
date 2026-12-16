import Guatemala.Modelo
import Std.Data.HashSet

namespace Guatemala.Motor

inductive Rol where
  | hecho | objeto | cantidad | lectura
  deriving Repr, DecidableEq, Hashable

def Rol.etiqueta : Rol → String
  | .hecho => "hecho"
  | .objeto => "objeto"
  | .cantidad => "cantidad"
  | .lectura => "lectura"

def termino : Condicion → Rol × String
  | .hecho x | .negativo x => (.hecho, x)
  | .lectura x => (.lectura, x)
  | .minimo x _ | .maximo x _ | .intervalo x _ _ => (.cantidad, x)

def nombres (r : Regla) : List (Rol × String) :=
  (.objeto, r.objeto) :: r.condiciones.map termino

def fila (rol : Rol) (s : String) : String := rol.etiqueta ++ "\t" ++ s

def inventario (rs : List Regla) : String :=
  let filas := (rs.flatMap nombres).map fun (rol, s) => fila rol s
  String.intercalate "\n" (Std.HashSet.ofList filas).toList.mergeSort ++ "\n"

end Guatemala.Motor

import Guatemala.Instrumentos

namespace Guatemala

inductive Sufijo where
  | base | bis | ter | quater | quinquies
  | letra (valor : Char)
  /-- Orden de aparición de un número sin sufijo repetido en la misma sección.
      Es una distinción documental, sin atribuir al legislador un sufijo nuevo. -/
  | repeticion (orden : Nat)
  deriving Repr, BEq, DecidableEq, Hashable

structure Cita where
  ley : Ley
  numero : Nat
  sufijo : Sufijo := .base
  transitoriasYFinales : Bool := false
  deriving Repr, BEq, DecidableEq, Hashable

inductive Marca where
  | sinVerificar | derogado | suprimido
  deriving Repr, BEq, DecidableEq

structure Fuente where
  nombre : String
  archivo : String
  pdf : String
  deriving Repr

structure Articulo where
  cita : Cita
  fuente : Fuente
  linea : Nat
  jerarquia : List String
  marca : Marca
  /-- Incluye el encabezado y conserva el espaciado de la transcripción. -/
  texto : String
  deriving Repr

inductive Procedencia where
  | documento | copiaLexifina | incorporacionLexifina
  deriving Repr, BEq

/-- La copia del artículo puede tener un origen distinto al del documento que lo contiene. -/
def Articulo.procedencia (a : Articulo) : Procedencia :=
  if a.fuente.pdf.startsWith "leyes_raw/LEXIFINA_" then .copiaLexifina
  else if a.texto.contains "Artículo incorporado desde lexifina/guatemala-law" then
    .incorporacionLexifina
  else .documento

structure Documento where
  fuente : Fuente
  /-- El prefijo conserva la portada, el preámbulo y los encabezados entre artículos. -/
  partes : List (String × Articulo)
  resto : String
  deriving Repr

def Documento.original (d : Documento) : String :=
  d.partes.foldl (fun s p => s ++ p.1 ++ p.2.texto) "" ++ d.resto

def Documento.articulos (d : Documento) : List Articulo := d.partes.map Prod.snd

structure Entrada where
  ley : Ley
  carpeta : String
  titulo : String
  avisos : List String
  encabezados : Nat
  documentos : List Documento

structure Referencia where
  origen : Cita
  linea : Nat
  literal : String
  destino : Ley
  numero : Nat
  sufijo : Sufijo
  deriving Repr

/-- Un caso describe un solo sujeto, acto, instante y contexto de evaluación.
Las negaciones explícitas pueden coexistir con los hechos positivos. -/
structure Caso where
  hechos : List String := []
  negativos : List String := []
  cantidades : List (String × Nat) := []
  lecturas : List String := []
  deriving Repr

inductive Condicion where
  | hecho (nombre : String)
  | negativo (nombre : String)
  | minimo (nombre : String) (n : Nat)
  | maximo (nombre : String) (n : Nat)
  | intervalo (nombre : String) (inferior superior : Nat)
  | lectura (nombre : String)
  deriving Repr, BEq

def Condicion.cumple (c : Caso) : Condicion → Bool
  | .hecho h => c.hechos.contains h
  | .negativo h => c.negativos.contains h
  | .minimo h n => c.cantidades.any fun p => p.1 == h && n <= p.2
  | .maximo h n => c.cantidades.any fun p => p.1 == h && p.2 <= n
  | .intervalo h a b => c.cantidades.any fun p => p.1 == h && a <= p.2 && p.2 <= b
  | .lectura l => c.lecturas.contains l

inductive Modo where
  | afirma | niega | obliga | permite | prohibe | derecho | requiere | exime
  deriving Repr, BEq, DecidableEq

structure Regla where
  origen : Articulo
  condiciones : List Condicion
  modo : Modo
  objeto : String
  deriving Repr

def Regla.aplica (c : Caso) (r : Regla) : Bool :=
  r.origen.marca == .sinVerificar && r.condiciones.all (Condicion.cumple c)

/-- Conserva las fuentes. La ausencia de apoyo en una lista no añade apoyo a la otra. -/
structure Evidencia where
  favor : List Cita
  contra : List Cita
  deriving Repr, BEq

inductive Estado where
  | indeterminado | favorable | adverso | conflicto
  deriving Repr, BEq, DecidableEq

def Evidencia.estado (e : Evidencia) : Estado :=
  match e.favor, e.contra with
  | [], [] => .indeterminado
  | _::_, [] => .favorable
  | [], _::_ => .adverso
  | _::_, _::_ => .conflicto

def apoyos (rs : List Regla) (c : Caso) (modo : Modo) (objeto : String) : List Cita :=
  rs.filterMap fun r =>
    if r.objeto = objeto ∧ r.modo = modo ∧ r.aplica c = true then some r.origen.cita
    else none

/-- Se especifican los modos enfrentados para no confundir un derecho con una obligación. -/
def consultar (rs : List Regla) (c : Caso) (a b : Modo) (objeto : String) : Evidencia :=
  ⟨(apoyos rs c a objeto).eraseDups, (apoyos rs c b objeto).eraseDups⟩

theorem evidencia_local (rs : List Regla) (c : Caso) (m : Modo) (x : String) (id : Cita)
    (h : id ∈ apoyos rs c m x) :
    ∃ r ∈ rs, r.objeto = x ∧ r.modo = m ∧ r.aplica c = true ∧ r.origen.cita = id := by
  obtain ⟨r, hr, he⟩ := List.mem_filterMap.mp h
  split at he
  · next h => exact ⟨r, hr, h.1, h.2.1, h.2.2, Option.some.inj he⟩
  · contradiction

/-- Incluso si hay un conflicto en otra cuestión, sin regla aplicable no hay derivación. -/
theorem sin_apoyo (rs : List Regla) (c : Caso) (m : Modo) (x : String)
    (h : ∀ r ∈ rs, r.objeto = x → r.modo = m → r.aplica c = false) :
    apoyos rs c m x = [] := by
  apply List.eq_nil_iff_forall_not_mem.mpr
  intro id hi
  obtain ⟨r, hr, hx, hm, ha, _⟩ := evidencia_local rs c m x id hi
  simp [h r hr hx hm] at ha

structure Tension where
  objeto : String
  modos : Modo × Modo
  evidencia : Evidencia
  deriving Repr

/-- Pares que merecen revisión, sin atribuir preferencia a ninguna fuente. -/
def contrastes : List (Modo × Modo) :=
  [(.afirma, .niega), (.permite, .prohibe), (.obliga, .prohibe),
   (.derecho, .prohibe), (.requiere, .exime), (.obliga, .exime)]

def tensiones (rs : List Regla) (c : Caso) : List Tension :=
  let activas := rs.filter (Regla.aplica c)
  (activas.map Regla.objeto).eraseDups.flatMap fun x =>
    contrastes.filterMap fun par =>
      let e := consultar activas c par.1 par.2 x
      if e.estado == .conflicto then some ⟨x, par, e⟩ else none

end Guatemala

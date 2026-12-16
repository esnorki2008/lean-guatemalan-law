import Guatemala.Textos.ServicioCivil

namespace Guatemala

/- Lote 162: Ley de Servicio Civil (Decreto 1748), artículos seleccionados: principios, órganos,
   impedimentos de la Junta, nombramientos provisionales, dietas y servicio exento. Se omite el
   art. 67 (jornada) por redacción ambigua en el texto. -/
def reglasLote162 : List Regla := [
  ⟨ServicioCivil.art2, [.hecho "leyDeServicioCivil"], .afirma, "regulaRelacionesEntreLaAdministracionPublicaYSusServidores"⟩,
  ⟨ServicioCivil.art3, [.hecho "ciudadanoGuatemaltecoQueReuneRequisitos"], .derecho, "optarACargosPublicos"⟩,
  ⟨ServicioCivil.art3, [.hecho "otorgamientoDeCargoPublico"], .prohibe, "discriminarPorRazaSexoEstadoCivilReligionOPosicion"⟩,
  ⟨ServicioCivil.art4, [.hecho "personaConNombramientoOContratoBajoDependenciaContinuada", .hecho "salario"], .afirma, "servidorPublico"⟩,
  ⟨ServicioCivil.art6, [.hecho "actoJuridicoPorAplicacionDeLaLey", .negativo "nombramientoOContrato"], .exime, "impuestoDePapelSelladoYTimbres"⟩,
  ⟨ServicioCivil.art9, [.hecho "aplicacionDeLaLeyDeServicioCivil"], .afirma, "organosJuntaNacionalYOficinaNacionalDeServicioCivil"⟩,
  ⟨ServicioCivil.art10, [.hecho "ministroOFuncionarioDeDependenciaIncorporada"], .obliga, "cumplirYHacerCumplirLaLey"⟩,
  ⟨ServicioCivil.art12, [.hecho "ausenciaTemporalDeMiembroTitularDeLaJunta"], .obliga, "llamarAUnSuplente"⟩,
  ⟨ServicioCivil.art13, [.hecho "primeraReunionDeLaJunta"], .obliga, "elegirUnPresidenteEntreSusMiembros"⟩,
  ⟨ServicioCivil.art15, [.hecho "parienteDelPresidenteVicepresidenteOMinistroEnCuartoGradoDeConsanguinidadOSegundoDeAfinidad"], .prohibe, "serMiembroDeLaJuntaNacional"⟩,
  ⟨ServicioCivil.art15, [.hecho "condenadoPorDelitoContraLaProbidad"], .prohibe, "serMiembroDeLaJuntaNacional"⟩,
  ⟨ServicioCivil.art15, [.hecho "contratistaDeObrasConFondosDelEstado"], .prohibe, "serMiembroDeLaJuntaNacional"⟩,
  ⟨ServicioCivil.art15, [.hecho "ministroDeCualquierReligionOCulto"], .prohibe, "serMiembroDeLaJuntaNacional"⟩,
  ⟨ServicioCivil.art15, [.hecho "dirigenteDePartidoPolitico"], .prohibe, "serMiembroDeLaJuntaNacional"⟩,
  ⟨ServicioCivil.art16, [.hecho "servidorPublicoPorOposicionDesignadoMiembroDeLaJunta"], .derecho, "regresarASuPuestoAlConcluirSuPeriodo"⟩,
  ⟨ServicioCivil.art17, [.hecho "miembroDeLaJuntaQueAsisteASesion", .maximo "dietasPorDia" 1], .derecho, "dietaPorSesion"⟩,
  ⟨ServicioCivil.art17, [.hecho "sesionesDeLaJuntaPorSemana", .minimo "sesionesPorSemana" 6], .prohibe, "reconocerDietasPorLasSesionesExcedentes"⟩,
  ⟨ServicioCivil.art19, [.hecho "juntaNacionalDeServicioCivil"], .obliga, "rendirMemoriaAnualAlPresidenteYAlCongreso"⟩,
  ⟨ServicioCivil.art20, [.hecho "secretarioDeLaJunta"], .afirma, "nombradoDentroDelServicioSinOposicion"⟩,
  ⟨ServicioCivil.art21, [.hecho "oficinaNacionalDeServicioCivil"], .afirma, "organoEjecutivoIntegradoPorDirectorYSubdirector"⟩,
  ⟨ServicioCivil.art22, [.hecho "directorYSubdirector"], .afirma, "nombradosPorElPresidenteDeLaRepublica"⟩,
  ⟨ServicioCivil.art24, [.hecho "candidatoADirectorOSubdirector", .hecho "impedimentoDelArticulo15"], .prohibe, "serNombrado"⟩,
  ⟨ServicioCivil.art26, [.hecho "ausenciaTemporalDelDirector"], .afirma, "subdirectorLoSustituye"⟩,
  ⟨ServicioCivil.art35, [.hecho "oficinaNacionalDeServicioCivil"], .obliga, "elaborarUnPlanDeClasificacionDePuestos"⟩,
  ⟨ServicioCivil.art37, [.hecho "modificacionAlPlanDeClasificacion"], .requiere, "aprobacionDelPresidenteDeLaRepublica"⟩,
  ⟨ServicioCivil.art41, [.hecho "asignacionOReasignacionDePuestos"], .obliga, "notificarALaDireccionTecnicaDelPresupuestoYContaduriaGeneral"⟩,
  ⟨ServicioCivil.art45, [.hecho "solicitudDeAdmision", .hecho "requisitosDelPuestoCumplidos"], .derecho, "admisionLibreAExamenes"⟩,
  ⟨ServicioCivil.art52, [.hecho "nombramientoProvisionalODeEmergencia", .intervalo "mesesDeDuracion" 1 6], .afirma, "duraHastaSeisMesesSinProrroga"⟩,
  ⟨ServicioCivil.art57, [.hecho "promocionAPuestoSuperior"], .requiere, "aprobacionDeLaOficinaNacionalDeServicioCivil"⟩,
  ⟨ServicioCivil.art60, [.hecho "trasladoDeServidorPublico"], .requiere, "anuenciaDeLaOficinaNacionalDeServicioCivil"⟩,
  ⟨ServicioCivil.art71, [.hecho "planDeSalarios"], .afirma, "loElaboraElDirectorDeLaOficinaNacionalConConsultaAlMinistroDeFinanzas"⟩,
  ⟨ServicioCivil.art85, [.hecho "magisterioNacional"], .afirma, "regidoPorElDecreto1485ConAplicacionSupletoriaDeLaLey"⟩,
  ⟨ServicioCivil.art90, [.hecho "trabajadorQuePasaAlServicioExentoOSinOposicion"], .afirma, "conservaSusDerechosAdquiridos"⟩
]

end Guatemala

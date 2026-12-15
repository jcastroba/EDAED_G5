# Corre todo el proyecto en orden.
# Con SIN_INTERNET = "1" usa solo los JSON guardados en data/raw/ (no se conecta a internet).
Sys.setenv(SIN_INTERNET = "1")

archivos <- c("01_listas.qmd", "02_reccobeats.qmd", "03_deezer.qmd",
              "04_generos.qmd", "05_canciones_limpia.qmd", "06_personas.qmd",
              "07_preguntas.qmd", "08_analisis_exploratorio.qmd")

for (f in archivos) {
  message("Renderizando ", f)
  system2("quarto", c("render", f))
}

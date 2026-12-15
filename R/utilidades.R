library(httr2)
library(jsonlite)

dir_raw <- "data/raw"
dir_proc <- "data/procesado"
fecha_extraccion <- as.Date("2026-12-12")

# Descarga una respuesta y la guarda cruda en data/raw/.
# Si el archivo ya existe, lo lee sin conectarse a internet.
obtener_json <- function(url, archivo, pausa = 0.5, extraer = NULL, agente = "EDAED-G5 UNAL Medellin (estudiantes)") {
  if (file.exists(archivo)) return(fromJSON(archivo, simplifyVector = FALSE))
  if (Sys.getenv("SIN_INTERNET") == "1") return(NULL)
  dir.create(dirname(archivo), recursive = TRUE, showWarnings = FALSE)
  Sys.sleep(pausa)
  resp <- request(url) |>
    req_user_agent(agente) |>
    req_retry(max_tries = 3, backoff = \(i) 2 * i) |>
    req_error(is_error = \(r) FALSE) |>
    req_perform()
  if (resp_status(resp) != 200) return(NULL)
  txt <- resp_body_string(resp)
  if (!is.null(extraer)) txt <- extraer(txt)
  if (is.na(txt) || !nzchar(txt)) return(NULL)
  writeLines(txt, archivo, useBytes = TRUE)
  fromJSON(txt, simplifyVector = FALSE)
}

# Valor o NA cuando el campo no existe
campo <- function(x, ...) {
  v <- tryCatch(purrr::pluck(x, ...), error = function(e) NULL)
  if (is.null(v) || length(v) == 0) NA else v
}

nombre_archivo <- function(x) gsub("[^A-Za-z0-9_-]", "_", x)

# Familia de género: primera etiqueta que coincide con la tabla del grupo
familias_generos <- readr::read_csv("data/manual/familias_generos.csv", show_col_types = FALSE)

asignar_familia <- function(etiquetas) {
  if (is.na(etiquetas) || etiquetas == "") return(c(NA, NA))
  for (e in stringr::str_split(stringr::str_to_lower(etiquetas), ";")[[1]]) {
    f <- familias_generos$familia[stringr::str_detect(e, stringr::regex(familias_generos$patron))]
    if (length(f) > 0) return(c(e, f[1]))
  }
  c(NA, NA)
}

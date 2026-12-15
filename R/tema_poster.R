library(ggplot2)

# Colores tipo Spotify / Wrapped sobre fondo claro (más legible impreso)
sp_negro    <- "#121212"
sp_fondo    <- "#FFFFFF"
sp_gris     <- "#E6E6E6"
sp_gris_txt <- "#4D4D4D"
sp_blanco   <- "#FFFFFF"
sp_verde    <- "#1DB954"
sp_rosa     <- "#F573A0"
sp_amarillo <- "#CDF564"
sp_lila     <- "#9B8CFF"
sp_naranja  <- "#FF6437"
sp_azul     <- "#509BF5"

paleta_familias <- c(
  "Urbano latino" = sp_verde, "Pop" = sp_rosa, "Rock y metal" = sp_naranja,
  "Electrónica" = sp_azul, "Rap y hip hop" = "#E8B400", "Latino (otros)" = sp_lila,
  "Tropical" = "#FFC864", "R&B y soul" = "#B49BC8", "Otras" = "#A6A6A6"
)

# Fuente del póster (Montserrat, licencia OFL, incluida en R/fuentes)
fuente_poster <- "Montserrat Poster"
if (requireNamespace("systemfonts", quietly = TRUE) &&
    !fuente_poster %in% systemfonts::registry_fonts()$family) {
  systemfonts::register_font(
    name = fuente_poster,
    plain = "R/fuentes/Montserrat-Regular.ttf",
    bold = "R/fuentes/Montserrat-Black.ttf"
  )
}

tema_poster <- function(base = 17) {
  theme_minimal(base_size = base, base_family = fuente_poster) +
    theme(
      plot.background = element_rect(fill = sp_fondo, color = NA),
      panel.background = element_rect(fill = sp_fondo, color = NA),
      panel.grid.major = element_line(color = sp_gris, linewidth = 0.5),
      panel.grid.minor = element_blank(),
      text = element_text(color = sp_negro),
      axis.text = element_text(color = sp_gris_txt, size = rel(0.95)),
      axis.title = element_text(color = sp_gris_txt, size = rel(0.95)),
      plot.title = element_text(face = "bold", size = rel(1.45), color = sp_negro,
                                margin = margin(b = 6)),
      plot.title.position = "plot",
      plot.subtitle = element_text(color = sp_gris_txt, size = rel(0.85), margin = margin(b = 12)),
      legend.text = element_text(color = sp_negro),
      legend.position = "top",
      plot.margin = margin(18, 22, 14, 18)
    )
}

# Agrupa las familias de género menos frecuentes en "Otras"
fct_otros <- function(x, n = 6) {
  principales <- names(sort(table(x), decreasing = TRUE))[seq_len(min(n, length(unique(x))))]
  factor(ifelse(x %in% principales, x, "Otras"), levels = c(principales, "Otras"))
}

guardar_figura <- function(g, nombre, ancho, alto) {
  ggsave(file.path("figuras", paste0(nombre, ".png")), g, width = ancho, height = alto,
         dpi = 300, device = ragg::agg_png, bg = sp_fondo)
  # Versión vectorial para editar el póster (Illustrator)
  if (requireNamespace("svglite", quietly = TRUE)) {
    ggsave(file.path("figuras", paste0(nombre, ".svg")), g, width = ancho, height = alto,
           device = svglite::svglite, bg = sp_fondo)
  }
}

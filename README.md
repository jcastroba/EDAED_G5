# EDAED Grupo 5 - ¿Cómo me caracteriza mi música preferida?

Estadística Descriptiva y Análisis Exploratorio de Datos (3006927), UNAL Medellín, 2026-2.

## Estructura

```
00_correr_todo.R          corre todo el proyecto en orden, sin internet
01_listas.qmd             lee las 30 listas y arma la tabla canciones
02_reccobeats.qmd         rasgos de audio (ReccoBeats)
03_deezer.qmd             popularidad, explícito, fecha y BPM (Deezer)
04_generos.qmd            género y país del artista (MusicBrainz)
05_canciones_limpia.qmd   tabla limpia por canción y completitud por fuente
06_personas.qmd           tabla personas, unión con la encuesta y calidad de datos
07_preguntas.qmd          preguntas del grupo: relaciones bivariadas por persona y figuras del póster
08_analisis_exploratorio.qmd descripción univariada, variabilidad intrapersonal, ACP y clúster
R/utilidades.R            funciones de descarga y lectura
R/tema_poster.R           colores, tema de ggplot y fuente de las figuras del póster
R/fuentes/                fuente Montserrat (licencia OFL) usada en las figuras
figuras/                  figuras del póster generadas por 07_preguntas.qmd
resultados/               cifras del póster (correlaciones, V de Cramér, tablas)
poster/                   póster en HTML y PDF (90 x 120 cm)
consentimientos/          consentimiento informado (formulario de Google, 30 de 30 aceptaron)
data/encuesta/            cuestionario socioeconómico (Excel)
data/listas_declaradas/   listas escritas o transcritas (CSV)
data/manual/              codificación del grupo: idioma, familias de género, correcciones de enlaces
data/raw/                 respuestas crudas de cada fuente en JSON (no se editan)
data/procesado/           tablas generadas por los guiones
bitacora/                 bitácora de recolección, preguntas iniciales y decisiones
```

## Cómo reproducir

Requisitos: R (4.3 o superior), Quarto y los paquetes:

```r
install.packages(c("httr2", "jsonlite", "readxl", "dplyr", "tidyr", "stringr", "purrr", "readr", "tibble",
                   "ggplot2", "ragg", "systemfonts", "scales", "svglite", "knitr"))
```

1. Abrir la carpeta del proyecto en RStudio (o fijarla como directorio de trabajo).
2. Ejecutar `source("00_correr_todo.R")`.
3. Las figuras quedan en `figuras/` y las cifras del póster en `resultados/cifras_preguntas.csv`. El póster (`poster/poster.html`) toma las figuras de esa carpeta; el PDF se obtiene imprimiendo el HTML desde Chrome con tamaño de página 900 x 1200 mm y fondos activados.

El guion fija `SIN_INTERNET = "1"`: todas las consultas se leen de los JSON guardados en `data/raw/`, así que no hace falta conexión y los resultados son siempre los mismos. Cada `.qmd` también se puede abrir y correr por separado, en orden.

Para volver a descargar los datos de una fuente, se borran sus JSON en `data/raw/` y se corre sin `SIN_INTERNET`. Desde el 1 de diciembre de 2026 Last.fm exige una suscripción Pro (de pago) para usar las claves de API, por lo que este proyecto no usó Last.fm: sin clave, el guion 04 usa solo las etiquetas de MusicBrainz, con los géneros del álbum en Deezer como respaldo.

## Tablas principales

- `data/procesado/canciones.csv`: una fila por persona y canción (código, posición, título, artista, ID de Spotify, origen de la lista).
- `data/procesado/canciones_limpia.csv`: la tabla anterior con los rasgos de audio, los datos de Deezer, el género, el país del artista y el idioma.
- `data/procesado/completitud_fuentes.csv`: porcentaje de canciones con datos en cada fuente.
- `data/procesado/personas.csv`: una fila por persona con las medidas agregadas y la encuesta. Es la base del análisis.
- `data/procesado/calidad_*.csv`: canciones repetidas entre personas, valores atípicos y faltantes de la encuesta.

## Fuentes de las métricas

| Fuente | Variables |
|---|---|
| Spotify (página pública de la lista) | título, artista, ID de la canción, orden en la lista |
| ReccoBeats | acousticness, danceability, energy, instrumentalness, liveness, loudness, speechiness, tempo, valence, key, mode |
| Deezer | popularidad (rank), contenido explícito, fecha de lanzamiento, BPM, duración, géneros del álbum |
| MusicBrainz (Last.fm no se usó, ver arriba) | etiquetas de género y país del artista |
| Codificación del grupo | idioma principal de la canción |

Los valores de ReccoBeats no son idénticos a los de Spotify; no se presentan como "datos de Spotify".

## Declaración de uso de IA

Se usó Claude como asistente para escribir y depurar el código de descarga y procesamiento, transcribir las canciones de las capturas de pantalla de algunas listas declaradas y proponer una primera codificación del idioma de cada canción a partir del artista y el título. El grupo revisó manualmente la codificación de idioma de las 1.344 canciones y corrigió 10, la transcripción de G05-P26 contra las capturas y que las cifras del póster coincidan con las tablas generadas, además de la redacción de datos y detalles relevantes para el readme. También se usó Claude para escribir el código de las figuras y de las relaciones bivariadas (07_preguntas.qmd) y para proponer el diseño y los textos del póster; el grupo verificó que cada cifra del póster coincide con `resultados/cifras_preguntas.csv` y con las salidas de los guiones, tambien se utilizo para maquetar, construir y diseñar el poster de forma que quedara visualmente elegante, y tambien para la organización del proyecto en cada carpeta y la validación del cumplimiento de todos los apartados del enunciado, asi como su reproducibilidad.

Se utilizo github copilot para la agilización de escritura de codigo, consultar como crear algunas funciones para crear graficos, para calcular valores, y para revisar la estructura del codigo.
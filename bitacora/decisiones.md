# Decisiones de recolección, limpieza y codificación - Grupo 5

## Recolección de las listas

- Fecha de extracción registrada para todas las listas: 12 de diciembre de 2026. Las consultas a las APIs se hicieron el 14 de diciembre de 2026; esa fecha queda en los archivos de `data/raw/`.
- Se toman las primeras 50 canciones de cada lista de Spotify en el orden en que aparecen. Si la lista tiene entre 30 y 49 canciones, se toman todas. En las listas declaradas se toman 30.
- Varias personas compartieron playlists propias en lugar de una copia de sus 50 "Canciones que te gustan" más recientes. Se usaron tal como las enviaron y esto se declara como limitación.
- G05-P08 ("Daily Mix 1"), G05-P28 y G05-P29 ("On Repeat") son listas generadas por Spotify a partir de la escucha de la persona. el grupo decidió incluirlas debido al corto tiempo de recolección de las personas ya no habia tiempo de cambio.
- G05-P13: la primera lista tenía 17 canciones; la persona envió una nueva lista, que es la que se usa (`data/manual/correcciones_enlaces.csv`).
- G05-P26: la persona envió capturas de pantalla de su lista "Me gusta". Se transcribieron 30 canciones en el orden de la lista. No corresponden necesariamente a sus 50 canciones más recientes. Las canciones se buscaron en Deezer (título y artista) para obtener el ISRC.
- G05-P27: la persona compartió una lista de YouTube Music. Sus canciones se tomaron de una lista de Spotify con las mismas canciones; se registra como `origen_lista = declarada`.

## Fuentes y consultas

- Lectura de listas: página pública de inserción de Spotify (`open.spotify.com/embed/playlist/...`). Se guarda el JSON de la página sin modificar.
- Rasgos de audio: ReccoBeats, una consulta por canción con el ID de Spotify (o el ISRC cuando no hay ID).
- Popularidad (rank), contenido explícito, fecha de lanzamiento, BPM y géneros del álbum: Deezer. Primero por ISRC; si no aparece, por búsqueda de artista y título.
- Género y país del artista:MusicBrainz (país y etiquetas). Se usa el primer artista que aparece en cada canción.
- Si una canción no aparece en una fuente, queda como faltante; no se reemplaza a mano.
- Géneros: no se usó Last.fm porque desde el 1 de diciembre de 2026 sus claves de API exigen una suscripción Pro de pago. Las etiquetas salen de MusicBrainz. Cuando el artista no tiene etiquetas en MusicBrainz se usan los géneros del álbum en Deezer como respaldo (columna `fuente_genero`).

## Limpieza

- Municipio: se quitaron espacios sobrantes y se unificaron mayúsculas y tildes (Medellín, Itagüí). Manrique, Laureles y Poblado se registraron como barrios; se cambiaron a Medellín.
- Ingreso, nivel educativo y nivel educativo de los padres: "Prefiero no responder" y "No sabe" se tratan como faltantes.
- Deezer: BPM igual a 0 y fecha "0000-00-00" se tratan como faltantes. Si falta la fecha de la canción se usa la del álbum.
- Antigüedad = año de extracción (2026) menos año de lanzamiento. Las reediciones y remasterizaciones pueden tener una fecha posterior a la original.

## Codificación

- Familias de género: cada artista se asigna a la primera etiqueta que coincide con la tabla `data/manual/familias_generos.csv`.
- Idioma principal: archivo `data/manual/idioma_canciones.csv`. Primero se hizo una propuesta automática con asistencia de IA (por artista y título); luego el grupo la revisó canción por canción (1.344 filas, `revisado = SI`) y corrigió 10 asignaciones. La columna `confianza` marca las filas que la propuesta inicial consideró dudosas.

## Cambios en las preguntas después de ver los datos

- Pregunta 6 (zona rural frente a urbana): no se pudo responder; las 30 personas viven en zona urbana. Se reporta la composición total de canciones cantadas, de rap e instrumentales.
- Pregunta 7 (frecuencia con que agrega canciones según la ocupación): se respondió solo con la encuesta, porque las listas compartidas no conservan la fecha en que cada persona guardó sus canciones.
- Pregunta general: además del estrato, se usó el ingreso del hogar y el nivel educativo como medidas del nivel socioeconómico.

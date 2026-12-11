# Estado al 10 de diciembre de 2026

Implementado: proyectos, versiones con enlace inmutable, perfil local declarado o invitado, comentarios y respuestas compartidos en servidor, tiempo manual o captura nativa, marcadores navegables con reproductor nativo, prioridades, resolver/reabrir, historial y checklist por versión. Cierre requiere todos los controles, evidencia, autor y revisor distintos, y ausencia de incidencias mayores/críticas abiertas. Una versión cerrada bloquea modificaciones. Se trata de validación manual con nombre no verificado.

Persistencia: SQLite local para desarrollo; Worker espera D1 DB al alojar. No hay backend compartido publicado. localStorage solo guarda el perfil, no los comentarios. El listado consulta hasta 100 proyectos; no hay paginación.

Corrección local aplicada: preview usa Host validado localhost:8775 o 127.0.0.1:8775 para reconstruir la URL. Antes fijaba 127.0.0.1 y rechazaba las solicitudes del navegador abierto en localhost. Se comprobaron ambas cabeceras y rechazo de origen externo sin crear datos.

Problema de video confirmado en navegador: proyecto hd/v01 usa Drive. El iframe /preview redirige a accounts.google.com y el inicio de sesión no se puede incrustar. NO se resolvió la reproducción de ese archivo de Drive. Se añadió explicación, Abrir en Drive y Seleccionar video local. La copia local es blob de navegador y no se sube ni queda disponible a compañeros. Drive sigue usando tiempos manuales. URL HTTPS directa o copia local permiten control del reproductor nativo. Una sesión externa no garantiza que la vista incrustada funcione por cookies/permisos.

Verificado: build, sintaxis app.js, pruebas SQLite aisladas para tres categorías, aislamiento de versiones, tiempos fuera de rango, respuesta a hilo de otra versión, conflicto de revisión, bloqueo por incidencia mayor, resolución y cierre. Visor y alternativa de Drive vistos en navegador. No se probó reproducción real con copia local ni comparación de varios navegadores/usuarios. Falta prueba visual móvil completa.

Publicación: Site registrado con id appgprj_6b1ac3c047108191a3707db78ed81ee4, audiencia public por petición explícita; no hay despliegue exitoso. La sincronización inicial falló por DNS y otro intento fue rechazado por revisión automática al pasar credencial al terminal fuera del entorno gestionado. No continuar por bypass. 21st review no corrió: DNS y luego rechazo por posible ejecución remota/transmisión de código. El paquete no incluye credenciales ni herramientas propietarias.

Prioridades para continuar:
1. Con Carlo, probar reproducción local del video real y comentarios sincronizados. Para experiencia Frame.io compartida completa, evaluar carga de video a almacenamiento y streaming compatible; requiere implementación nueva. No prometerlo como existente.
2. Revisar UX de cambio de proyecto con checklist sin guardar: se puede mutar proyecto antes de confirmar el cambio de versión. Evitar desajuste si se cancela.
3. Revisar actualización por polling: si otro usuario cierra una versión, refrescar controles de edición sin borrar borradores.
4. Endurecer operaciones concurrentes: verificación de incidencias y cierre no es transacción única; comentario y cierre también pueden competir. Agregar condiciones atómicas y pruebas de carrera.
5. Considerar No aplica con justificación para checklist y evidencia individual por control si Carlo lo solicita.
6. Elegir alojamiento y publicar con base compartida, migraciones y respaldo. Luego prueba con dos participantes. Registrar estado real sin afirmar publicación por solo crear Site.
7. Revisión de accesibilidad, móvil, tamaños de texto y simplificación del CSS acumulado. No hay subida de archivos, anotaciones gráficas sobre fotogramas, comparación lado a lado ni notificaciones.

## Continuación en Claude Code — 10 de diciembre de 2026

Copia de trabajo: C:\Users\carlo\Documents\Codex\2026-11-10\ten\revision-multimedia (extraída del ZIP CLAUDE_revision_multimedia_2026-12-10.zip, que se conserva intacto). Respaldo restaurado en .local/review.sqlite; respaldo-local/review.sqlite sin cambios.

Verificado en esta copia: build correcto (sin identidad de hosting), validate OK (3 categorías, aislamiento, tiempos, concurrencia, bloqueos y cierre), sintaxis de app.js, visuals.js y worker/index.js. Vista previa local levantada en http://localhost:8776 (puerto 8776 porque el 8775 ya lo ocupaba otra copia del servidor iniciada fuera de Claude; no se detuvo). En navegador: selector de perfiles, proyecto hd/v01 con 0 comentarios, visor de Drive negro (sin reproducción) y panel de alternativa con Abrir en Drive y Seleccionar video local; sin errores de consola.

No verificado aún: reproducción con el archivo real de Carlo (copia local), comentarios con dos navegadores/usuarios, móvil.

### Hitos en la línea de tiempo (pedido de Carlo, 10-12-2026)

Implementado en web/app.js y web/app.css (respaldo previo en respaldos/2026-12-10_antes-hitos/):
- Barra «Hito» bajo la línea de tiempo: escribir mm:ss (p. ej. 00:28) o mover la línea fija el instante; «Comentar en este instante» (o Enter) abre el comentario con ese tiempo y enfoca el texto.
- Hito en preparación visible como línea punteada con su tiempo; el campo Tiempo del comentario y la barra se sincronizan en ambos sentidos.
- Comentarios guardados quedan como banderas sobre la barra (color por prioridad, atenuadas si están resueltas). Al pasar el cursor o enfocar se ve tiempo, autor, prioridad y texto; al hacer clic se abre y resalta el comentario y el reloj va a ese instante (en copia local/URL directa también salta el video).
- Tras enviar se limpia el tiempo para que el siguiente comentario no herede el hito.

Verificado en navegador local (8776) con proyecto hd/v01 (Drive): hito 00:28 → comentario guardado → bandera en 46,7 % (escala referencial de 60 s), globo visible, clic abre y selecciona el hilo, sin desborde horizontal ni errores de consola. El comentario de prueba se eliminó restaurando la base previa a la prueba. Build y validate OK.

Limitación: con Drive sin duración registrada, la escala de la barra es referencial (mín. 60 s, se amplía según los comentarios); la posición visual de la bandera es aproximada, pero el tiempo mm:ss guardado es exacto. Con Drive el visor no salta al instante. No probado: móvil, varios usuarios simultáneos, copia local con video real.

### Duración editable por versión (10-12-2026)

Respaldo previo: respaldos/2026-12-10_antes-duracion/. Nueva ruta PATCH /api/versions/:id/duration (solo versiones abiertas; 0 < duración ≤ 24 h; actualización atómica que rechaza con 409 si existe un comentario marcado después de la nueva duración). En la línea de tiempo, la etiqueta de duración es un botón: «Duración referencial · registrar» o «Duración mm:ss · editar»; abre un diálogo mm:ss. Deshabilitado en versiones cerradas y cuando la duración se lee del archivo reproducido (copia local/URL directa). Tras registrarla, las banderas se reubican y el servidor rechaza comentarios fuera de ese rango.

Verificado: validate con casos nuevos (rechazo por comentario posterior, 0 y texto inválido, guardado, persistencia, rechazo y aceptación de comentarios según rango). Navegador en copia aislada (puerto 8777, base del respaldo, eliminada después): bandera 00:28 pasó de 46,7 % a 25 % con duración 01:52; persistió tras recargar; sin errores salvo el 409 esperado. La base real de Carlo (.local) no se usó para pruebas: contiene el proyecto «hunter douglas» creado por Carlo.

No registra quién cambió la duración (no hay columna de historial para ello).

### Reproductor de Drive vía API (10-12-2026)

Respaldo previo: respaldos/2026-12-10_antes-drive-api/. Si existe DRIVE_API_KEY (variable de entorno o .env, nunca en el repositorio), las versiones de Drive se reproducen en <video> con https://www.googleapis.com/drive/v3/files/ID?alt=media&key=…; si falla (archivo no público, cuota, clave), vuelve al iframe de Drive con aviso. GET /api/config entrega la clave validada por formato. Referrer-Policy pasó de no-referrer a strict-origin para que funcione la restricción de la clave por sitio (solo se envía el origen).
Verificado: validate (config con y sin clave, clave con formato inválido descartada), sin clave la app sigue usando el visor de Drive. NO verificado todavía: reproducción real con una clave y el video de Carlo; archivos grandes; cuotas.
Repositorio publicado en https://github.com/diseno-lab/revision-multimedia (público, rama main, primer commit a236c6c). Excluidos: .local, respaldo-local, respaldos, referencias, dist, .env.

### Publicación en Cloudflare (10-12-2026)

Carlo autorizó publicar. Cuenta Cloudflare de Carlo; subdominio workers.dev `diseno-lab` registrado; base D1 `revision-multimedia` (id 1bf3fd49-46ce-483e-a139-51d0ed82beaf) con migración 0000 aplicada; Worker desplegado en https://revision-multimedia.diseno-lab.workers.dev (versión 7e89d352). La base en línea empieza vacía: los proyectos locales (hd, hunter douglas) no se migraron. DRIVE_API_KEY aún no configurada en producción (sin ella se usa el visor de Drive). Acceso libre: cualquiera con el enlace lee y escribe.
Prueba en línea (10-12-2026): página 200, /api/config responde, se creó proyecto/versión/comentario en 00:28, el cambio de duración a 00:20 fue rechazado como corresponde y la consulta devolvió los datos. Datos de prueba borrados con wrangler d1 execute; la base en línea quedó vacía. No se probó la interfaz completa en navegador en producción ni con varios usuarios.

### Línea de tiempo simplificada (10-12-2026, pedido de Carlo)

Respaldo: respaldos/2026-12-10_antes-simplificar/. Se retiraron la barra «Hito», el aviso «¿El video no aparece?» y el control de copia local (oculto). Con reproductor nativo (Drive vía API o URL directa): la duración se lee del archivo; al pausar, el tiempo se captura solo, aparece la marca en preparación y se enfoca el comentario; al reanudar sin texto se descarta. Al enviar queda la bandera. Con visor de Google (sin clave o si falla) se escribe mm:ss.
Verificado en copia aislada (8777) con video MP4 público de muestra: duración 00:05 detectada, pausa en 00:03 → campo 00:03 y foco en el comentario → bandera guardada; sin aviso de Drive. Con Drive real depende de DRIVE_API_KEY (pendiente).

### Drive con tiempo automático en producción (10-12-2026)

Clave de API «Revision multimedia - Drive» creada en el proyecto de Google Cloud existente de Carlo (Default Gemini Project; límite de proyectos alcanzado), restringida a Google Drive API y a los sitios https://revision-multimedia.diseno-lab.workers.dev/* y http://localhost:8776/*. Carlo la pegó como secreto DRIVE_API_KEY en Cloudflare (no está en el repositorio).
Verificado en producción con el video real de Carlo (HD_v2.mp4, 761 MB, 1920×1080): reproductor «VIDEO DE DRIVE», duración 04:57 detectada, pausa en 00:28 → tiempo 00:28 y foco en el comentario → bandera guardada. Proyecto de prueba borrado; el proyecto «hd» que Carlo creó en línea se conservó.
Para el servidor local falta copiar la clave a .env (opcional).

### Corrección: duración automática y versión eliminada (10-12-2026)

Incidente: Carlo comentó en el proyecto de prueba de Claude justo cuando se borró → «Versión no encontrada». Además, su versión «hd/v1» en producción tenía duración 4 s (campo manual mal interpretado), lo que habría rechazado comentarios posteriores; se corrigió a 297,13 s vía PATCH.
Cambios (respaldo en respaldos/2026-12-10_antes-duracion-auto/): se quitó el campo de duración del formulario de versión; al cargar el video, si la duración real difiere en más de 1 s, se guarda sola en la versión; si una versión ya no existe, el aviso lo explica y se recarga la lista de proyectos. Desplegado (versión e5c0430a).
Lección: no borrar datos de prueba en producción mientras Carlo usa el mismo navegador; preferir la copia aislada local.

### Reproductor propio con una sola línea de tiempo (10-12-2026)

Respaldo: respaldos/2026-12-10_antes-reproductor/. El video ya no usa controles nativos: bajo el video hay una sola barra con play/pausa, reloj actual/duración, línea de tiempo con banderas (avance fluido con requestAnimationFrame y timeupdate), silencio y pantalla completa del conjunto video+barra. Clic en el video o barra espaciadora = play/pausa. Con el visor de Google (respaldo) se ocultan play/sonido/pantalla completa y la línea solo muestra banderas con tiempos manuales.
Verificado en copia aislada (8777) con MP4 de muestra: sin controles nativos, 1 sola línea de tiempo, avanza durante la reproducción (44,7 % a los ~2 s de 5 s), pausa → 00:02 en el comentario, bandera guardada.

Incidencia Drive (10-12-2026): con la clave, Google respondió 403 «Sorry… automated queries» a alt=media para ambos videos (HD_v2 y HD_v3) desde la red de Carlo, aunque los metadatos sí responden. Es la protección anti-automatización de Google para descargas de video grandes; no se intentó eludir (sin proxy). Por eso «hdd» cayó al visor de Google. Alternativa robusta: almacenar el video en almacenamiento propio (p. ej. Cloudflare R2) y reproducir desde allí; requiere decisión de Carlo (R2 pide medio de pago en Cloudflare aunque tenga capa gratuita).

### Copia de videos de Drive a Cloudflare R2 (10-12-2026, en curso)

Respaldo: respaldos/2026-12-10_antes-r2/ (código + d1-produccion.sql exportado de producción). Migración drizzle/0001_media.sql ya aplicada en D1 remota (columnas media_* y tabla import_parts; compatible con el código anterior).
Funcionamiento: al abrir una versión de Drive, el navegador pide al Worker copiar el archivo en partes de 50 MB (POST /api/versions/:id/import/start|part|finish); el Worker descarga cada parte desde Drive API con la clave y la sube a R2 (multipart). Es reanudable: si se cierra la página, continúa desde las partes hechas. Al terminar, el video se reproduce desde /media/:id (rangos HTTP) con el reproductor propio. Mientras se copia se ve el visor de Google y una barra de progreso.
Verificado: validate (3 partes de 110 MB simuladas, bloqueo de Google 503, rangos 206/416) y copia aislada con Drive simulado (copia → reproducción → pausa 00:02 → bandera).
Pendiente: Carlo debe activar R2 en el panel de Cloudflare (requiere medio de pago). Luego: `wrangler r2 bucket create revision-multimedia-videos`, build y deploy (wrangler.toml ya tiene el binding VIDEOS).

### Decisión: opción gratuita sin R2 (10-12-2026)

Carlo no quiere pagar nada, así que R2 queda desactivado: el binding de wrangler.toml está comentado y el código de copia solo se activa si algún día se enlaza VIDEOS. La migración 0001 sigue aplicada y no molesta.
Ahora el Worker transmite el video directo desde Drive: /media/:id pide a Drive API, desde Cloudflare, solo el tramo que solicita el navegador (cabecera Range) y lo reenvía. Solo funciona para versiones de Drive registradas, así que no es un proxy abierto. No guarda copias. Respaldo: respaldos/2026-12-10_antes-proxy/.
Verificado en producción (Version 5cbb52d2): hd y hdd responden 206 video/mp4 en ~0,9 s; en el navegador, hdd se reproduce en el reproductor propio, duración 04:57 detectada (y guardada), pausa → tiempo en el comentario, salto a 02:46 con carga correcta. Si Drive falla, queda el visor de Google.
Límites del plan gratuito de Workers: 100.000 solicitudes al día, de sobra para el equipo. Google podría limitar también estas descargas si el uso crece mucho; no observado.
Corrección: la duración automática fallaba si el video cargaba antes de elegir perfil (api() reemplazaba actor por vacío → 400). Ahora usa el perfil o «Sistema». Duración de hdd fijada en 297,13 s.

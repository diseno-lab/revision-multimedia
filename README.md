# Revisión multimedia · v01
Sistema compartido de proyectos, versiones inmutables, comentarios con tiempo, respuestas, resolución y checklist de liberación.

Acceso libre por enlace. Los integrantes eligen un perfil o un invitado escribe su nombre. No hay autenticación: cualquier visitante puede consultar y modificar revisiones abiertas. No introducir información sensible.

Los datos se guardan en D1 compartido. Drive conserva sus permisos y su reproductor: las marcas se escriben manualmente. Para captura automática y salto a marcas usar un video con URL HTTPS directa o una copia local. La copia local no se sube ni comparte.

Checklist transcrito de la referencia de Carlo: 8 generales, 4 video/motion, 5 e-learning, 7 grabación en terreno. Cada producto recibe los generales y su categoría; otros multimedia recibe los generales. La revisión es manual; no hay análisis automático de los archivos. Requerimientos no aplicables deben aclararse en evidencia antes de marcar el control revisado.

Validar requiere controles completos, evidencia, autor y revisor distintos y ninguna incidencia mayor o crítica pendiente. Una versión validada se cierra. La identidad es declarada, no una firma verificada.

Desarrollo: node scripts/build.mjs; node scripts/validate.mjs; node scripts/preview.mjs. No publicar la carpeta .local ni sus datos. Worker ESM con D1 DB y migración drizzle/0000_review.sql.

Referencia de interacción: https://frame.io/ . No existe integración con Frame.io ni edición dentro de Premiere.

## Ver videos de Drive con tiempos sincronizados (Drive API)

Con una clave de la API de Google Drive, al pegar el enlace de Drive de una versión el video se reproduce en el reproductor del propio sistema: el tiempo del comentario se captura solo, la duración se lee del archivo y las marcas saltan al instante exacto. Sin clave se usa el visor de Drive (tiempos manuales).

1. En Google Cloud Console crea un proyecto, habilita **Google Drive API** y crea una **clave de API**.
2. Restringe la clave: «Restricciones de API» → solo Google Drive API; «Restricciones de aplicaciones» → sitios web: `http://localhost:8776/*` y el dominio donde publiques.
3. Copia `.env.example` como `.env` y pega la clave en `DRIVE_API_KEY=`. `.env` no se sube a GitHub. Reinicia `node scripts/preview.mjs`.
4. Cada video debe estar compartido en Drive como **«Cualquier persona con el enlace» (lector)**. Si no lo está, el sistema vuelve al visor de Drive y lo avisa.

Al alojar el Worker, configura `DRIVE_API_KEY` como secreto/variable del entorno. La clave se entrega al navegador (por eso debe ir restringida por sitio y API); no da acceso a archivos privados. Google aplica cuotas a la API.

## Publicación (Cloudflare Workers + D1)

En línea: https://revision-multimedia.diseno-lab.workers.dev (cuenta Cloudflare de Carlo, base D1 `revision-multimedia`, región ENAM). Configuración en `wrangler.toml`.

Para publicar cambios:
1. `node scripts/build.mjs` y `node scripts/validate.mjs`.
2. `npx wrangler@4 deploy` (requiere `npx wrangler@4 login` en ese equipo).
3. Si cambia el esquema, añade una migración nueva en `drizzle/` y aplica `npx wrangler@4 d1 migrations apply revision-multimedia --remote` antes de desplegar.

Clave de Drive en producción: `npx wrangler@4 secret put DRIVE_API_KEY` (pega la clave cuando la pida). Respaldo de la base: `npx wrangler@4 d1 export revision-multimedia --remote --output respaldo.sql` (no subir el respaldo al repositorio).
`scripts/registrar-subdominio.ps1` registró el subdominio workers.dev con la sesión de Wrangler; solo se necesitó una vez.

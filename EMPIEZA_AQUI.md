# Continuar en Claude

1. Extrae todo el ZIP en una carpeta de trabajo.
2. Abre esa carpeta con Claude Code y pega el texto de PROMPT_PARA_CLAUDE.md. Si usas Claude web, adjunta el ZIP y ese mismo prompt; para ejecutar y probar necesita acceso a un entorno de desarrollo.
3. Claude debe leer CLAUDE.md, CONTEXTO_Y_PEDIDA.md y ESTADO_Y_PENDIENTES.md antes de editar.
4. Necesitas Node.js con node:sqlite (se probó con Node 26.13.0). No hay dependencias npm.
5. Ejecuta desde la raíz: `node scripts/build.mjs`, `node scripts/validate.mjs` y `node scripts/preview.mjs`.
6. Abre http://localhost:8775 y elige tu perfil. Si quieres restaurar la prueba existente, antes de iniciar el servidor copia respaldo-local/review.sqlite a .local/review.sqlite (crea .local si no existe). Nunca reemplaces una base de datos que ya tenga trabajo nuevo.

El paquete no contiene tokens, Git, sesiones de Google ni herramientas privadas de Codex. Las guías en workflows sustituyen la dependencia de esos conectores. El respaldo local incluye el proyecto de prueba hd, su enlace de Drive y cualquier revisión guardada al generar este paquete. No es un respaldo de producción compartida.

La aplicación NO está publicada. La guía de engranajes original es otro proyecto y no se modifica aquí.

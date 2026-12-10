# Flujo de desarrollo portable

Estas guías son autosuficientes; no requieren skills ni MCP de Codex.

1. Leer contexto y estado; inspeccionar fuentes antes de editar.
2. Node con node:sqlite. Sin npm install. Ejecutar node scripts/build.mjs y node scripts/validate.mjs.
3. node scripts/preview.mjs inicia http://127.0.0.1:8775; también admite localhost. PORT permite otro puerto. Detener solo el proceso propio para reiniciar después de reconstruir: el Worker se importa al iniciar.
4. Base persistente .local/review.sqlite. Restaurar respaldo solo antes de trabajar y sin pisar datos nuevos. Para pruebas automatizadas usar :memory:, no la base del usuario.
5. Verificar crear proyecto/versión, comentario temporal/general, respuesta, resolución, filtros, cambio de versión y checklist. Verificar que aprobar incompleto falla y que cerrado no permite escribir.
6. La carpeta dist se genera. El build portable no exige identidad de Sites; si existe .openai/hosting.json la copia. Configura despliegue aparte. No reutilizar identidades por accidente.

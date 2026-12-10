# Datos y despliegue

Worker ESM exporta fetch y espera env.DB con API D1 prepare/bind/first/all/run. Migración drizzle/0000_review.sql crea projects, versions y comments. Aplicar migración por herramientas del proveedor antes de servir. No correr DDL por solicitud. El build incrusta assets y checklist en dist/server/index.js.

No se necesita acceso a cuentas de Google en el servidor. Los enlaces se muestran en navegador; no se descargan medios. Nombres son declarados. Cualquier persona con acceso al sistema puede leer y escribir revisiones abiertas: no es un sistema con roles/autorización. No guardar secretos ni información sensible allí.

Para Cloudflare directo hay que preparar configuración propia de Worker/D1 y vincular DB; no está incluida una cuenta, base remota ni credencial. Para Sites usar su flujo oficial en un entorno autorizado; el id existente se documenta en estado, no se activa automáticamente en esta copia. Para otro proveedor adaptar DB/estáticos sin romper API. No afirmar despliegue hasta comprobar respuesta final y funcionamiento compartido.

Respaldar DB antes de migrar. No subir respaldo-local ni .local a repositorio público. El ZIP contiene un enlace de Drive del proyecto de prueba; compartirlo solo con quien continuará el trabajo.

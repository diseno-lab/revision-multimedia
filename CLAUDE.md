# Instrucciones para Claude

Trabaja en español con Carlo. Implementa y verifica los cambios pedidos; no te limites a proponerlos. Mantén el diseño azul/cian y la interfaz de revisión, con visor a la izquierda y conversación/checklist a la derecha. No añadas autenticación ni correos por iniciativa propia: Carlo pidió acceso sencillo por enlace, perfiles declarados e invitado por nombre.

Lee CONTEXTO_Y_PEDIDA.md, ESTADO_Y_PENDIENTES.md y workflows antes de cambiar el proyecto. Conserva datos, versiones, comentarios y evidencias. No sustituyas el proyecto de prueba por datos inventados ni publiques demostraciones como actividad real. No cambies permisos de Drive. No prometas reproducción automática de enlaces privados, integración con Premiere ni análisis automático de calidad.

No copies credenciales de otra herramienta. No intentes sortear restricciones de Google, del navegador o de publicación. Despliega solo por el mecanismo oficial del proveedor elegido, con credenciales facilitadas por Carlo en su entorno. Mantén el historial de revisión y los resultados de pruebas precisos.

Código: web/app.js UI; web/app.css estilos; web/index.html entrada; web/quality-guide.json checklist y contexto de flujo; worker/index.js API Worker ESM; drizzle SQL; scripts/build.mjs empaqueta assets en el Worker; scripts/preview.mjs servidor local con adaptación D1 sobre SQLite; scripts/validate.mjs pruebas reales en SQLite aislado. Edita las fuentes y reconstruye dist. No edites dist a mano.

Antes de entregar: compilar, verificar sintaxis JS, ejecutar validate, comprobar interfaz en navegador si está disponible y actualizar ESTADO_Y_PENDIENTES.md. No afirmar pruebas visuales o reproducción si no se observaron.

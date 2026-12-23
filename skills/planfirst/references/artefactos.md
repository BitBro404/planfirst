# Artefactos

## Ubicación

Si el proyecto ya define una carpeta para planes y handoffs (por ejemplo `docs/` con un índice), úsala y actualiza el índice. Si no define ninguna, usa `.ai/`:

- `.ai/plan.md`
- `.ai/HANDOFF.md`
- `.ai/DEPENDENCY_MAP.md`
- `.ai/PROJECT_MEMORY.md`
- `.ai/PROJECT_MAP.md` y `.ai/project_map.json`: solo si se usó el sustituto de Graphify. Son regenerables.

No hagas commit de `.ai/` ni lo añadas a `.gitignore` sin preguntar.

**Workspace con varios repos:** si la raíz no es un repo git y contiene varios, trátala como workspace. Los artefactos compartidos van en la raíz del workspace y cada sección indica a qué repo se refiere. Antes de editar un repo, verifica la rama que indiquen las instrucciones locales.

## DEPENDENCY_MAP.md

- Dependencias directas, de desarrollo y opcionales de los manifiestos. Las transitivas, solo si aparecen en los lockfiles.
- Relaciones módulo→módulo, si se pueden inferir.
- Fuentes, fecha, alcance, exclusiones, incertidumbres y comandos usados.
- Con Graphify, un enlace a `graphify-out/GRAPH_REPORT.md`.

Una lista de paquetes no es análisis semántico: no la presentes como tal.

## HANDOFF.md

Objetivo, estado, decisiones, archivos, verificaciones, bloqueos, qué no se debe repetir y el próximo paso exacto.

## PROJECT_MEMORY.md

Conocimiento estable que evite redescubrir cosas: convenciones, rutas, comandos que funcionan y trampas. No dupliques el plan, el handoff ni el código. No borres memoria ni planes para "limpiar": compáctalos.

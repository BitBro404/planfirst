# Skills por fase

Carga solo la fila que corresponda a la tarea. Si la skill falta, sigue el paso equivalente de `SKILL.md`.

| Situación | Skill |
|---|---|
| Repo desconocido o búsqueda directa fallida | `caveman-explore` |
| Fallo con causa desconocida, intermitente o regresión | `investigate-first` |
| Bug con causa conocida o cambio pequeño | `surgical-patch` |
| Funcionalidad nueva | `lean-build` |
| Reestructurar sin cambiar comportamiento | `safe-refactor` |
| Migración de esquema, datos, API o dependencias | `migration`, además de la aprobación del paso 4 |
| Extensión de Chrome | `chrome-extensions` |
| Solo validar trabajo ya hecho | `verify-and-stop` |
| Revisión de un cambio con riesgo de seguridad, datos o contratos, o pedida por el usuario | `ponytail-review` (`caveman-review` si se pide una línea por hallazgo) |
| Auditoría del repo completo | `ponytail-audit` |
| Atajos pendientes | `ponytail-debt` |
| Mensaje de commit, solo si se pide commit | `caveman-commit` |

## Nunca cargar sin petición explícita del usuario

- `caveman-setup`, `caveman-discover`, `caveman-manage`, `caveman-optimize`, `caveman-evidence-review`, `caveman-learn`, `caveman-compress`: envían datos a servicios externos o reescriben archivos.
- `ultracave`, `megacave`, `cavecrew`: cambian el modo de respuesta o delegan en subagentes.

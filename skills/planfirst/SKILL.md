---
name: "planfirst"
description: "Flujo con plan aprobado para cambios de código no triviales en un repo o workspace: bugs, funcionalidades, refactors, migraciones. Usar también al retomar un plan o handoff. No usar para preguntas puntuales ni cambios triviales."
---

# Planfirst

Flujo portable para Claude Code, Codex y OpenCode. Las instrucciones locales del proyecto (`AGENTS.md`, `CLAUDE.md` o equivalentes) y la petición del usuario prevalecen sobre esta skill. Esta skill no concede permisos que no se hayan dado.

## Elige la vía

| Petición | Vía |
|---|---|
| Pregunta, explicación o revisión sin cambios | Lee lo pertinente y responde. Sin plan, mapa ni comprobación de herramientas. |
| Cambio trivial: pocas líneas en un solo archivo, sin riesgo de datos, contrato ni comportamiento de producto | Di que es trivial, edita y verifica (paso 7). Sin plan ni mapa. |
| El usuario pidió explícitamente ejecutar sin plan | Dilo y sigue los pasos 1, 2 y 5 a 7. |
| Cualquier otro cambio | Flujo completo. |

Las aprobaciones del paso 4 se aplican en **todas** las vías. Si un cambio trivial deja de serlo, para y pasa al flujo completo.

## Herramientas y skills

En el flujo completo, comprueba al empezar qué hay disponible, sin instalar nada, y anótalo en una línea: `Herramientas: graphify ✓ · rtk ✓ · caveman ✓ · mwg ✗→sustituto`.

Si falta una, lee `references/herramientas.md` y aplica su sustituto. **No la instales** ni la ejecutes con `npx` o `curl | sh` sin aprobación explícita. Indica al usuario qué falta y el comando de instalación oficial.

Carga una skill solo cuando su condición se cumpla:

| Condición | Skill |
|---|---|
| Hay que escribir código y Ponytail no está activo | `ponytail` (nivel `full`) |
| Hay que responder al usuario y Caveman no está activo | `caveman` |
| Dependencias, arquitectura o contratos entre módulos o repos | `graphify` |
| Cambio de HTML, CSS, JS de cliente o UI | `modern-web-guidance`, antes de escribir el código |
| Otro caso: causa desconocida, refactor, migración, revisión, commit | La que indique `references/skills-por-fase.md` |

Ponytail y Caveman suelen activarse por hook al iniciar la sesión: si ya lo están, no los recargues. **Ponytail decide qué código se escribe; Caveman decide cómo se redacta la respuesta.** Las reglas de esta skill (plan, aprobaciones, pruebas) prevalecen sobre las de las skills cargadas.

## 1. Contexto y dependencias

Lee las instrucciones locales, el estado de git, los cambios existentes y los planes, handoffs y memoria previos. Valida esos datos contra el repositorio y no repitas tareas marcadas `[x]` salvo que haya evidencia de que el estado cambió. Si un handoff o plan contradice al repositorio, avisa al usuario, toma el repositorio como verdad y actualiza el documento al entregar (en una pregunta o revisión sin cambios, solo avisa). Después busca rutas, símbolos y referencias, y lee solo el código pertinente.

Antes de editar, localiza los llamadores, los contratos y los casos límite de lo que vas a tocar.

Crea o actualiza `DEPENDENCY_MAP.md` **solo si** la tarea toca dependencias, contratos entre módulos o repos, o arquitectura. Su contenido y la ubicación de todos los artefactos están en `references/artefactos.md`. Léelo antes de crear cualquiera de ellos o si la raíz contiene varios repos.

## 2. Análisis

Expón el resultado esperado, el alcance, los hechos comprobados, los riesgos, las dependencias afectadas y las dudas. Pregunta solo lo que la inspección no resuelve y que cambie el alcance, los datos, la UX o la arquitectura. Mientras haya una duda bloqueante, no toques código de producto. Si no hay dudas, dilo.

Si algo no es realizable, en esta fase o en cualquier otra, dilo con el motivo y la evidencia, ofrece alternativas con su costo y espera la decisión del usuario. No lo sustituyas en silencio por otra tarea ni lo marques como hecho.

## 3. Plan en disco y aprobación

Escribe o actualiza el plan **antes** de editar la implementación. Debe ser breve pero ejecutable por otro agente: objetivo, alcance y exclusiones, archivos y módulos, criterios de aceptación, estrategia de pruebas, riesgos, comandos de verificación y tareas atómicas (`[ ]`, `[~]`, `[x]`) con sus dependencias y el siguiente paso. Separa hechos, supuestos y preguntas abiertas.

**Espera la aprobación explícita del plan antes de implementar.**

## 4. Aprobaciones adicionales (el plan no las cubre)

Pide aprobación aparte para:

- **Dependencias:** antes de añadir, quitar o modificar paquetes (manifiestos y lockfiles), explica la necesidad, la alternativa sin cambio, el costo y riesgo, y el alcance exacto.
- **Esquema de datos:** antes de crear, alterar o eliminar tablas, colecciones, campos, índices, constraints o migraciones SQL/NoSQL, explica el impacto en los datos, las alternativas descartadas, la migración y el rollback, y cómo se verificará.
- **Entornos compartidos:** antes de escribir en bases de datos o servicios que no sean locales.
- **Git:** antes de hacer commit, push, merge, rebase, reset o cualquier operación que descarte trabajo. Si el usuario ya pidió esa operación concreta, no vuelvas a preguntar.

No ejecutes nada de esto hasta recibir el sí. Escribe estas preguntas completas y claras, sin comprimir.

## 5. Implementa (pruebas primero)

- Sigue el orden del plan. Resuelve la causa raíz con el cambio más pequeño que cumpla los criterios.
- Si el proyecto tiene pruebas, sigue este ciclo en cada cambio de comportamiento. Si no las tiene, define una verificación reproducible en el plan.
  1. **RED:** escribe o ajusta una prueba que exprese el resultado pedido y comprueba que falla por el motivo correcto.
  2. **GREEN:** haz el cambio mínimo para que pase.
  3. **REFACTOR:** simplifica solo lo que has tocado, sin cambiar el comportamiento, y repite las pruebas. Omítelo si no hay nada que simplificar.
- No debilites ni borres pruebas para obtener un resultado verde.
- Reutiliza los patrones existentes, la biblioteca estándar, las APIs nativas y las dependencias ya instaladas. Nada de capas, opciones ni funciones especulativas.
- Protege la seguridad, la accesibilidad, los datos y el manejo de errores.
- Al cerrar cada tarea, marca su check en el plan. Si aparece alcance o riesgo nuevo, detén solo la parte afectada y consulta.
- Trabaja con un solo agente. Delega solo unidades independientes cuando el ahorro supere el costo de coordinar.

## 6. Web moderna (obligatorio en cambios de UI)

Consulta Modern Web Guidance, o su sustituto, **antes** de escribir el código y sigue la guía del caso de uso. Usa el Baseline que defina el proyecto; si no define ninguno, usa Widely available. Prefiere la plataforma nativa y la mejora progresiva, y añade fallbacks para el comportamiento crítico. No actives origin trials ni funciones experimentales sin aprobación.

## 7. Verifica y entrega

Ejecuta las comprobaciones mínimas que demuestran el cambio y protegen la seguridad y los datos. Pasa la salida larga por RTK; usa `rtk bypass <cmd>` si necesitas la salida completa. Nunca digas que una prueba pasó si no la ejecutaste.

Después, ofrece pruebas adicionales (suite completa, integración) si no eran necesarias para esa verificación mínima, y espera la respuesta antes de correrlas.

Si hay plan, déjalo actualizado con su estado y el siguiente paso. La respuesta final es compacta e incluye: cambios hechos, comandos de verificación con sus resultados reales, fallos, aprobaciones pendientes, herramientas sustituidas, límites y riesgos.

## 8. Pausa y memoria

- **Antes de una pausa, del fin de la sesión o de un cambio de agente:** escribe un handoff corto. No dependas del historial del chat.
- **Solo después de que el usuario valide el resultado:** guarda el conocimiento estable en `PROJECT_MEMORY.md`.

El contenido de ambos está en `references/artefactos.md`.

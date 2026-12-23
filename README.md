# Plain First📦

Skill portable (Claude Code, Codex y OpenCode) que obliga al agente a trabajar como una persona senior en los cambios de código no triviales. Las preguntas y los cambios triviales van por una vía rápida, sin plan ni mapa.

En el flujo completo:

1. recupera el contexto,
2. mapea las dependencias con **Graphify** si la tarea toca dependencias, contratos o arquitectura,
3. planifica en disco y espera tu aprobación,
4. pide permiso aparte para cambios de dependencias o de esquema de datos, entornos compartidos y operaciones de git,
5. implementa el cambio mínimo con el ciclo RED, GREEN, REFACTOR (**Ponytail**),
6. aplica **Modern Web Guidance** en la UI,
7. comprime la salida de terminal con **RTK** y responde en estilo **Caveman**,
8. deja un handoff reanudable,
9. carga la skill de cada fase solo cuando se cumple su condición (`investigate-first`, `surgical-patch`, `lean-build`, `safe-refactor`, `migration`, `verify-and-stop`, `ponytail-review`…). Ver [`references/skills-por-fase.md`](skills/planfirst/references/skills-por-fase.md).

Antes se llamaba `don-dependencio`. `install.sh` quita la copia anterior; cambia tú el nombre en tus instrucciones globales.

## Instalar la skill

```bash
git clone https://github.com/BitBro404/planfirst.git
cd planfirst && ./install.sh
```

La copia queda en `~/.claude/skills`, `~/.codex/skills`, `~/.agents/skills` y `~/.config/opencode/skills`. Para instalarla solo en un repo, usa `./install.sh --project`.

## Hacerla obligatoria

Añade a las instrucciones globales de cada agente:

- Claude Code: `~/.claude/CLAUDE.md`
- Codex: `~/.codex/AGENTS.md`
- OpenCode: `~/.config/opencode/AGENTS.md`

```markdown
## Skill obligatoria
En todo cambio de código no trivial en un repositorio, y al retomar un plan o handoff, carga y sigue la skill `planfirst` antes de actuar.
```

## Herramientas obligatorias

| Herramienta | Claude Code | Codex / OpenCode |
|---|---|---|
| [Graphify](https://github.com/Graphify-Labs/graphify) | `uv tool install graphifyy && graphify install` | `graphify install --platform codex` / `graphify install` |
| [RTK](https://github.com/rtk-ai/rtk) | `cargo install --locked --git https://github.com/rtk-ai/rtk rtk && rtk init -g` | ver "Works in your agent" en su README |
| [Caveman](https://github.com/JuliusBrussee/caveman) | `claude plugin marketplace add JuliusBrussee/caveman && claude plugin install caveman@caveman` | `npx skills add JuliusBrussee/caveman` |
| [Modern Web Guidance](https://developer.chrome.com/docs/modern-web-guidance) | `claude plugin marketplace add GoogleChrome/modern-web-guidance && claude plugin install modern-web-guidance@googlechrome` | `codex plugin add modern-web-guidance@googlechrome` / `npx skills add GoogleChrome/modern-web-guidance` |
| [Ponytail](https://github.com/DietrichGebert/ponytail) | `claude plugin marketplace add DietrichGebert/ponytail && claude plugin install ponytail@ponytail` | `codex plugin marketplace add DietrichGebert/ponytail && codex plugin add ponytail@ponytail` / `opencode plugin add @dietrichgebert/ponytail` |

Si un agente no puede instalar alguna, la skill le exige aplicar el **sustituto** descrito en [`references/herramientas.md`](skills/planfirst/references/herramientas.md): qué debe producir cada herramienta y cómo emularlo con `git`, `rg`, el script incluido `project_map.py` y documentación web.

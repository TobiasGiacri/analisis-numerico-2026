---
name: auditor
description: "Trigger: auditar, revisar resolución, auditoría en vivo, verificar respuesta. Audita resoluciones contra consigna, matemática y reglas de AGENTS.md."
license: Apache-2.0
metadata:
  author: "tobias"
  version: "1.0"
---

## Activation Contract

Activate when the user asks to audit, verify, or double-check a solved exercise or live exam answer (`parcial` / `final`), whether in chat or in `<metodo>/python/<ejercicio>/`.

## Hard Rules

- Never trust prior calculations blindly: recompute independently with `uv run python` (`numpy`/`scipy`/`sympy`) before approving.
- Never modify files unless the user explicitly asks to fix them after seeing the audit (or unless running inside a live fix-and-verify loop).
- Always prioritize blocking exam errors first: wrong numbers, missing sub-questions, invalid `respuesta.txt` characters for browser paste.
- Use only course terminology and criteria from `AGENTS.md` (Norma M/L/E, dominancia diagonal estricta, estabilidad, etc.).

## Decision Gates

| Scope | Action |
|-------|--------|
| Single live exercise (chat or folder) | Audit all 4 checks inline and run `uv run python` verification |
| Dual candidate resolutions (`modo-examen-pro`) | Compare Solver A vs Solver B, recompute with `uv run python`, and emit unified corrected answer |
| Multiple exercises / full repo | Fan out parallel subagents by topic, then synthesize |
| Blocking error found in live exam | Report exact fix immediately ready to copy-paste |

## Execution Steps

1. **Consigna completeness**: Read the prompt/`consigna.txt` item by item. Verify `respuesta.txt` and `razonamiento.txt` answer every sub-question, requested table, polynomial, intermediate/previous step, and justification.
2. **Independent math verification**: Run `uv run python -c ...` (or the method script) to independently verify formulas, signs, boundary/initial conditions, convergence/stability bounds, and numerical values.
3. **Coherence & course rigor**: Check for internal contradictions between `razonamiento.txt` and `respuesta.txt`, indexation mismatches (`S_j` vs `x_j`), and exact course terminology.
4. **AGENTS.md compliance**:
   - `respuesta.txt`: strict 7-bit ASCII only (no accents `áéíóú`, no Unicode `ω`, `≈`, `≠`, `≤`, `≥`, `°`, `×`, `²`), no LaTeX, no `^T`, `!=`, `~=`, column vectors/matrices row-by-row, no repo file citations or `.png` references.
   - `razonamiento.txt`: includes parameters/command used and course theoretical + practical citations with page numbers.
   - `consigna.txt`: includes full statement and exact source.

## Output Contract

Return a concise structured verdict (`OK` / `OBSERVACIONES` / `ERROR`) grouped by:
1. Bloqueantes (errores matemáticos, incisos faltantes, formato inválido para pegar en examen).
2. Advertencias menores (citas sin página, comando faltante en `razonamiento.txt`).
3. En modo examen en vivo, ofrecer o entregar el bloque corregido listo para pegar.

## References

- `AGENTS.md` — reglas de formato ASCII, citas de cátedra y estructura de carpetas de ejercicios.

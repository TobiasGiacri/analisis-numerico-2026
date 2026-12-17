---
name: modo-examen-pro
description: "Trigger: modo examen pro, modo-examen-pro, examen pro, resolver con auditor. Orquesta 2 subagentes en pro + 1 subagente auditor para entregar respuesta verificada."
license: Apache-2.0
metadata:
  author: "tobias"
  version: "1.0"
---

## Activation Contract

Activate when the user explicitly requests `modo-examen-pro` / `modo examen pro` / `examen pro` or wants dual-solver + independent auditor verification during a live exam (`parcial` / `final`).

## Hard Rules

- No hagas preguntas conceptuales ni pausas pedagógicas.
- El agente principal **no** resuelve el ejercicio directamente: orquesta 2 subagentes resolvedores + 1 subagente auditor y sintetiza la entrega final.
- Los 2 subagentes resolvedores corren en paralelo con `Model: "pro"` y el mismo prompt/consigna, sin tocar los archivos finales de la carpeta del ejercicio (devuelven su propuesta completa por mensaje).
- Solo material de cátedra y reglas estrictas de `AGENTS.md` (7-bit ASCII en `respuesta.txt`).
- **Reutilización y validación de código:** tanto los resolvedores como el auditor deben ejecutar o importar el script ya desarrollado en `<metodo>/python/*.py` con los mismos parámetros de entrada de la consigna, y validar que sus cuentas coincidan contra librerías estándar (`numpy`, `scipy`, `fractions.Fraction`, etc.) simulando exactamente esos mismos parámetros.
- **Código entregable:** si la consigna pide entregar código, tomar como base el script de `<metodo>/python/*.py`, adaptarlo al enunciado y guardarlo como archivo entregable dentro de la carpeta del ejercicio.

## Execution Steps

1. **Preparar consigna**: toma el enunciado exacto dado por el usuario (y si corresponde, identifica la carpeta/método del repo).
2. **Doble resolución en paralelo**: lanza **2 subagentes** (`invoke_subagent`, `TypeName: "self"`, `Model: "pro"`, roles `Solver A` y `Solver B`) con exactamente el mismo prompt:
   - Resolver la consigna completa usando material de cátedra y verificación numérica con `uv run python`.
   - Devolver: (a) desarrollo/razonamiento con citas de cátedra y comandos, y (b) borrador de `respuesta.txt` en ASCII 7-bit estricto sin citas ni símbolos prohibidos.
   - Indicar explícitamente que **no** escriban archivos en disco.
3. **Auditoría independiente**: cuando respondan ambos subagentes, lanza **1 subagente auditor** (`invoke_subagent`, `TypeName: "self"`, `Model: "pro"`, rol `Auditor`) indicándole leer `.agents/skills/auditor/SKILL.md` y pasándole la consigna + las 2 resoluciones para que:
   - Compare ambas soluciones y señale coincidencias o diferencias.
   - Recalcule independientemente con `uv run python`.
   - Verifique completitud de todos los incisos y cumplimiento estricto de `AGENTS.md`.
   - Devuelva un veredicto (`OK` / `OBSERVACIONES` / `ERROR`) y el bloque corregido.
4. **Síntesis y entrega final**: con el veredicto del auditor y ambas resoluciones, el agente principal consolida la respuesta definitiva, escribe `consigna.txt`, `razonamiento.txt` y `respuesta.txt` si corresponde, y entrega al usuario la **respuesta final lista para copiar/pegar** junto con un resumen mínimo de la auditoría.

## Output Contract

- Resumen breve de concordancia (`Solver A vs Solver B` + veredicto del `Auditor`).
- Bloque final listo para examen (ASCII 7-bit puro).
- Citas de cátedra (fuera del bloque de respuesta de examen).

## References

- `.agents/skills/auditor/SKILL.md` — protocolo de auditoría matemática, de consigna y de formato.
- `AGENTS.md` — reglas de fuentes de cátedra, citas y formato ASCII plano.

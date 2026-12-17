---
name: modo-examen-fast
description: "Trigger: modo examen fast, modo-examen-fast, examen fast, resolver directo, estoy en el examen. Resuelve ejercicios directo en un solo paso sin preguntas conceptuales."
license: Apache-2.0
metadata:
  author: "tobias"
  version: "1.0"
---

## Execution Steps
1. No hagas preguntas conceptuales ni pauses pedagógicas.
2. **Reutilización y validación de código:** resuelve ejecutando o importando el script ya desarrollado en `<metodo>/python/*.py` con los mismos parámetros de entrada de la consigna, y valida que sus cuentas coincidan contra librerías estándar (`numpy`, `scipy`, `fractions.Fraction`, etc.) simulando exactamente esos mismos parámetros.
3. **Código entregable:** si la consigna pide entregar código, toma como base el script de `<metodo>/python/*.py`, adáptalo al enunciado y guárdalo como archivo entregable dentro de la carpeta del ejercicio.
4. Resuelve directamente en el agente principal siguiendo las reglas de `AGENTS.md` (material de cátedra, verificación con `uv run python` y formato ASCII 7-bit puro).
5. Entrega la respuesta final corta, lista para examen, con citas de cátedra fuera del bloque entregable.

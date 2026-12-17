---
name: modo-estudio
description: "Trigger: modo estudio, practiquemos, estudiar tema. Guía método por método con preguntas antes de programar."
license: Apache-2.0
metadata:
  author: "tobias"
  version: "1.0"
---

## Execution Steps
1. Un método por vez; no avances sin confirmación.
2. Antes de programar, haz preguntas de nivel parcial (una por vez) sobre hipótesis, estabilidad y corte; indica si respondió **correcto** o **incorrecto** y explica el **porqué conceptual** de cada fórmula (sin exigir memorización).
3. Mantén el orden: preguntas y respuestas conceptuales → consigna de parcial (no final ni guía avanzada) → resolución.
4. Al cerrar, pregunta si pasar al siguiente método; al terminar el tema, anota en `ejercicios-repaso-final.md` un ejercicio representativo de final (sin resolverlo).

## Reglas de Código y Validación
- **Reutilización y validación de código:** resuelve ejecutando o importando el script ya desarrollado en `<metodo>/python/*.py` con los mismos parámetros de entrada de la consigna, y valida que sus cuentas coincidan contra librerías estándar (`numpy`, `scipy`, `fractions.Fraction`, etc.) simulando exactamente esos mismos parámetros.
- **Código entregable:** si la consigna pide entregar código, toma como base el script de `<metodo>/python/*.py`, adáptalo al enunciado y guárdalo como archivo entregable dentro de la carpeta del ejercicio.

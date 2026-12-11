# Análisis Numérico — Agent Instructions

This repository contains organized coursework for **Análisis Numérico** (`1er-parcial/`, `2do-parcial/`, `finales/`, `teoria/`, `resumenes/`, `tps-finales/`).

## Reading Documents (Prefer `.md` Siblings)

Most `.pdf`, `.docx`, `.pptx`, and `.odt` files have a pre-extracted plain-text Markdown sibling in the **same directory** (`<filename>.md`, or `<filename>.<ext>.md` if a name collision existed), with `<!-- Source: ... -->` at the top and page/slide markers inside.

1. **Always search and read the `.md` file first** using text search (`rg`/`grep`) or `read_file` instead of opening the binary `.pdf`, `.docx`, `.pptx`, or `.odt`.
2. **Only open the original binary/image file** (`.pdf`, `.docx`, `.pptx`, `.odt`, `.jpg`, `.png`, `.jpeg`) when:
   - No `.md` sibling exists (e.g., scanned PDFs or handwritten exam photos), or
   - You need to inspect visual diagrams, plots, tables, or equations that did not extract cleanly to text.

## Code & Program Folders

- Fortran programs (`.f90`, `.f`) are grouped in self-contained folders alongside their input/output `.dat`/`.txt` files and Gnuplot `.p` scripts, organized by exam (`1er-parcial/`, `2do-parcial/`), topic, and numerical method.

## Workflow de Estudio y Práctica con Python (`uv`)

- **Objetivo:** el foco está en **entender el método numérico** y resolver los ejercicios (especialmente los más avanzados de cada guía), no en la implementación desde cero.
- **Entorno único:** usar un único proyecto/entorno `uv` en la raíz del repositorio para reutilizarlo desde cualquier carpeta de método (`uv run ...`).
- **Estructura por método:** dentro de la carpeta de cada método numérico (junto a sus programas en Fortran), crear una subcarpeta `python/` para su alternativa en Python.
- **Modo de trabajo:** cuando el usuario indique un método (o grupo de métodos), usar librerías numéricas de Python (`numpy`, `scipy`, `matplotlib`, `sympy`, etc., y wrappers propios cuando una variante de cátedra no exista directa en la librería) exponiendo los **parámetros configurables equivalentes a los de Fortran** (por ejemplo: paso `h`, tolerancia, condiciones iniciales/frontera, factor de relajación `ω`, iteraciones máximas, etc.). Permitir al usuario especificar los valores de entrada, correr las pruebas/gráficos y analizar los resultados para responder las preguntas de la guía.
- **Validación multi-fuente:** al resolver un ejercicio, contrastar los resultados de Python no solo contra la referencia estándar (`numpy`/`scipy`), sino también contra las **resoluciones previas existentes en el repo** (tanto PDFs/MDs de ayudantes/cátedra como programas Fortran o `.dat` de alumnos en la carpeta del método), señalando coincidencias o diferencias y explicando el motivo.
- **Fuentes permitidas y citas teóricas:**
  - **Solo material de cátedra para resolver:** no resolver ejercicios usando bibliografía externa o libros (`teoria/libros/`). Si se consulta algún libro del repo, se debe **avisar explícitamente** y usarlo únicamente para comentarios u observaciones complementarias, nunca como base de la resolución.
  - **Lenguaje de la cátedra:** usar la terminología y notación propias de la teoría y de los ejercicios resueltos de la cátedra (por ejemplo, Norma M/L/E, dominancia diagonal estricta, etc.).
  - **Citar siempre el fundamento teórico:** indicar en qué diapositiva, apunte o PDF de la cátedra se fundamenta cómo se resuelve el ejercicio (ej. `teoria/ppts-y-clases/CLASE6_25.md`, `resumenes/Resumen Final.md`, indicando página/diapositiva).
- **Registro de consignas y resultados:** dentro de `<metodo>/python/` va el script parametrizado del método (ej. `jacobi.py`) y **una subcarpeta por cada ejercicio resuelto**, nombrada con origen y número (ej. `guia3-ej9/`, `final-ej4/`, `parcial1-ej2/`). Cada carpeta de ejercicio debe contener:
  - `consigna.txt`: enunciado completo y referencia exacta de dónde salió (archivo/guía/página).
  - `razonamiento.txt`: resultados numéricos, comandos/parámetros usados y conclusiones en texto natural; **actualizarlo cada vez que el usuario haga nuevas preguntas sobre la resolución**, anotando preguntas y respuestas.
  - `respuesta.txt`: respuesta final entregable, densa y corta, al estilo de resolución de examen.
- **Lista de repaso para el final:** registrar en [ejercicios-repaso-final.md](ejercicios-repaso-final.md) los ejercicios seleccionados (de parciales/finales/guías avanzadas) para repasar cada tema antes del final.

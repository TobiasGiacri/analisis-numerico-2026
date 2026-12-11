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

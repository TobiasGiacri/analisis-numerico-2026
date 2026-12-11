<!-- Source: Presentación Numérico.pdf -->

<!-- Page 1 -->

Análisis Numérico


     Belcic - Mateos - Vilchez

---

<!-- Page 2 -->

Propuesta

Agregar robustez al script de instalación de Porteus
para la materia de Análisis Numérico

---

<!-- Page 3 -->

Descripción


Errores y mejoras:

 1.   Errores que comenten en el campus virtual.
 2.   Si al momento de su ejecución, el usuario no está en /home/user, elimina el sistema
      de booteo actual.
 3.   Si al momento de su ejecución, el usuario no está en /home/user, el script termina
      sin fallar, pero sin cumplir su cometido.
 4.   Al utilizarlo en una PC con una conﬁguración de más de un HDD, el mismo tiende a
      fallar.
 5.   Si el usuario al ejecutar el instalador por algún motivo interrumpe el programa, el
      mismo al volver a ser ejecutado no funciona.
 6.   Eliminación de la herramienta dialog.

---

<!-- Page 4 -->

Item 1

Además del campus, consultamos con alumnos y profesores para
encontrar más errores y posibles mejoras. Todo lo recabado se
encuentra a continuación.

---

<!-- Page 5 -->

Error 2 - Error 4

●   Si al momento de su ejecución, el usuario no está en /home/user,
    elimina el sistema de booteo actual.
●   Al utilizarlo en una PC con una conﬁguración de más de un HDD,
    el mismo tiende a fallar.

Estos errores no pudieron ser reproducidos.

---

<!-- Page 6 -->

Error 3

Si al momento de su ejecución, el usuario no está en /home/user, el
script termina sin fallar, pero sin cumplir su cometido.

El programa no estaba cambiando de carpeta correctamente, por lo
que no permitía desmontar el dispositivo y por consiguiente,
eliminaba el contenido del mismo.

---

<!-- Page 7 -->

Error 3

---

<!-- Page 8 -->

Error 5

Si el usuario al ejecutar el instalador por algún motivo interrumpe el
programa, el mismo al volver a ser ejecutado no funciona.

Se agregó el desmontado y borrado de las carpetas antes de su
manipulación para evitar posibles problemas con ejecuciones
anteriores del script.

---

<!-- Page 9 -->

Mejora 6

Eliminación de la herramienta dialog.

Se reemplazó la herramienta Dialog por comandos de bash, de esta
manera el programa se vuelva independiente de un programa
externo que pueda generar fallas.

---

<!-- Page 10 -->

Posibles cambios futuros


1. Mejoramiento de la interfaz.
2. Creación de una contraparte en PowerShell
   para su ejecución sobre el entorno Windows.
3. Correcciones de errores futuros aportados por
   los alumnos a través de un foro especializado

---

<!-- Page 11 -->

Preguntas

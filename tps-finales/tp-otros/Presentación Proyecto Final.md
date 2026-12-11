<!-- Source: Presentación Proyecto Final.pdf -->

<!-- Page 1 -->

TP Análisis Numérico
Integrantes:
   •   Belcic, Martin (Ingeniería en Infomática)
   •   Mateos, Wenceslao (Ingeniería en Infomática)
   •   Vilchez, Sol (Ingeniería en Infomática)
Contacto del grupo:
   •   Wenceslao Mateos: wenceslaomateos@gmail.com


Propuesta: Agregar robustez y portabilidad al script de instalación de Porteus para la materia
analisis numerico.


Descripción: Para la realización, precisamos identificar los errores mas comunes para poder
subsanarlos. Los mismos se listan debajo:
   1. Si al momento de su ejecución, el usuario no esta en /home/user, elimina el sistema de boteo
      actual.
   2. Al utilizarlo en una PC con una configuración de mas de un HDD, el mismo tiende a fallar.
   3. Al ser un script de BASH, el mismo solo corre sobre Linux, por lo que se podria crear un
      equivalente en PowerShell para su portabilidad.
   4. Demás errores que comenten en el campus virtual.

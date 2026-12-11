<!-- Source: Módulos.pdf -->

<!-- Page 1 -->

Cómo utilizar MODULES en Fortran 90

¿Qué es un MODULE?
Los modules son una forma eficiente de intercambiar información entre diferentes programas
y subrutinas. También permiten agrupar funciones y subrutinas que operan sobre los mismos
datos en paquetes o “tool boxes” que pueden ser fácilmente utilizados por diferentes
programas.

Sintaxis
    MODULE nombre del módulo
    IMPLICIT NONE
    [parámetros, constantes]
    CONTAINS
    [funciones y subrutinas]
    END MODULE nombre del módulo

La sintaxis de un modulo es similar a la de los programas, pero en un module no puede haber
sentencias ejecutables fuera de las subrutinas o funciones, un module no puede existir por si
solo, necesita estar asociado a un programa para poder funcionar. Podemos utilizar modules
para intercambiar datos entre diferentes unidades de un mismo programa.

Ejemplos de modulo

MODULE EJEMPLO1                                MODULE EJEMPLO2

IMPLICIT NONE                                  IMPLICIT NONE

real(8),parameter::pi=3.141592 CONTAINS
65
real(8),parameter::e=2.7182818 function funcion1(x,y)
28                             real(8) funcion1,x,y
                               funcion1=(-20*y + 7*exp(-
CONTAINS                       0.5*x))
                               endfunction
END MODULE
                               function funcion2(x,y)
                               real(8) funcion2,x,y
                               funcion2=5*exp(-20*x)+(7*y)
                               endfunction

                                               END MODULE

Un módulo nos sirve para definir constantes y el otro para definir dos funciones que podemos
utilizar para una serie de métodos.

---

<!-- Page 2 -->

¿Cómo usar un MODULE?
Una vez que escribimos un MODULE, las variables que definamos en el y las subrutinas y
funciones que contenga pueden ser usadas por otros MODULES o por un programa. Para que
un programa u otro MODULE pueda utilizar el contenido de un MODULE utilizamos la
sentencia USE.

Sintaxis

USE nombre del modulo 1
USE nombre del modulo 2

Las variables, funciones y subrutinas contenidos en el/los modulo/s están disponibles para el
programa.


¿Cómo compilamos un programa que utiliza MODULES?
En general los MODULES se escriben en el proyecto correspondiente y en archivo aparte que
también llevan la extensión f90.
Supongamos que tenemos un MODULE escrito en el archivo EJEMPLO1.F90 y un programa
que lo utiliza en el programa PROGRAMA.F90, primero tenemos que compilar el MODULE
y luego el programa. Si queremos compilar un programa que usa varios MODULES, primero
debemos compilar todos los MODULES y finalmente el programa. Los fuentes del MODULE
y del programa pueden estar en el mismo proyecto.

Entonces:

    Compilamos MODULE
    Compilamos PROGRAMA
    Construimos el programa (incluyendo los módulos en los
    comandos de construcción: gfortran -Wall -o "%e" *.o "%f")
    Ejecutamos


¿Cuál es la ventaja de colocar las subrutinas de un programa
dentro de un MODULE?
La ventaja es que cuando colocamos una subrutina dentro de un MODULE al momento de la
compilación se realizarán chequeos que verifiquen que las subrutinas están siendo llamadas
con el número y tipo correcto de argumentos evitando de esta manera errores frecuentes.

Armar un MODULE con subrutinas y datos de uso frecuente puede ser además una manera
prolija y eficiente de intercambiar código entre diferentes programas. Los programas
“grandes”con modelos numéricos, etc. están armados con MODULES. Los diferentes
procesos en los que se divide el programa, están agrupados según el tipo de tareas que
cumplen. Así tenemos MODULES que se encargan de la lectura y escritura de datos,
MODULES que se encargan de las parametrizaciones, etc.

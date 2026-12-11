<!-- Source: CLASE2_16.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 2

---

<!-- Page 2 -->

Temas a tratar

             Arreglos (Arrays) en FORTRAN
             Operaciones con Arreglos (Arrays)
             Lectura y Grabación de Archivos
             Subrutinas y Funciones
             Programación Modular
             Utilización de Librerías
             Visualización de Datos con GNUPLOT

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   2

---

<!-- Page 3 -->

Arreglos
       Los arreglos (Arrays) se utilizan para
       almacenar un conjunto de variables del
       mismo tipo.

       El espacio de memoria para almacenar los
       arreglos ESTATICOS es fijo y se reserva en
       tiempo de compilación.

       FORTRAN permite la utilización de arreglos
       DINÁMICOS.     Esto    permite   optimizar
       recursos y reservar sólo la cantidad de
       memoria necesaria en cada momento.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   3

---

<!-- Page 4 -->

Arreglos Estáticos
       El número de dimensiones de un arreglo es
       denominado rango (rank) y el número total
       de elementos es el tamaño (size) del arreglo.


       La forma (shape) de un arreglo está
       determinada por su rango y la extensión de
       cada dimensión.

                    REAL matriz (10, 3, 2)
                    REAL arreglo (0:9, -1:1, 4:5)
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   4

---

<!-- Page 5 -->

Arreglos Dinámicos

REAL(8), ALLOCATABLE :: A(:,:), B(:)                        Los Arreglos Dinámicos
                                                            se especifican como
INTEGER i, j, n
                                                            ALLOCATABLE.
  READ (*,*), n
  ALLOCATE(A(n, n), B(n))                                   El espacio de memoria
DO i=1, n                                                   se reserva en tiempo de
                                                            ejecución por medio de
    B(i) = LOG(REAL(i))
                                                            la instrucción
    DO j=1, n                                               ALLOCATE.
      A(i,j) = SQRT(REAL(i+j))
    END DO
                                                            Dicho espacio se libera
                                                            por medio de la
END DO
                                                            instrucción
DEALLOCATE (A, B)                                           DEALLOCATE.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016                  5

---

<!-- Page 6 -->

Asignación de Valores
    Para referenciar a un arreglo se utiliza el
    nombre declarado en su definición.


    La asignación de un valor a dicho nombre
    significa que se asignará dicho valor a todos
    sus elementos.
                         REAL A( 1 0 ), B( 1 0 ), C( 1 0 )

                         A = 3.0
                         B = SQRT(A)
                         C=A+B
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   6

---

<!-- Page 7 -->

Referencias a un elemento
    Los elementos de un arreglo se referencian
    por medio de subíndices.

    Los valores de estos subíndices pueden ser
    constantes, variables ó expresiones.

                  REAL A ( 3,3 ), B( 3,3 ), C( 89 ), R

                  B(2, 2) = 4.5
                  R = 7.1
                  C( INT(R)*2 + 1 ) = 2.7
                  A(1, 2) = B( INT( C(15) ), INT(SQRT(R)))
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   7

---

<!-- Page 8 -->

Referencias a varios elementos
     FORTRAN permite referenciar conjuntos de
     elementos de un arreglo.
     Esta característica, denominada DO-IMPLICITO
     simplifica enormemente el código.

                         REAL A ( 10, 10 )
                         INTEGER i

                         DO i=1, 10
                           A(i, :) = A(i, :)/A(i,i)
                           A(i, 4:8) = A(i, 4:8)*2
                           A(i, :4) = A(i, :8:2)/3.0
                         END DO
                         A(3, :) = A(3, 10:1:-1) + 2
Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2016   8

---

<!-- Page 9 -->

Operaciones con Arreglos

      Es posible realizar ciertas operaciones
      sobre los elementos de un arreglo.
      Por ejemplo:
                  REAL A ( 3,3 ), B( 3,3 ), C( 3,3)

                  A =2.7
                  B = 4.2
                  C=A+B
                  C=A-B                       Tener en cuenta que estas
                                              operaciones se realizan
                  C=A*B                       sólo elemento a elemento.
                  C=A/B
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016      9

---

<!-- Page 10 -->

Archivos en FORTRAN
     Los archivos permiten almacenar datos para
     que puedan ser utilizados por otros programas
     ó simplemente para resguardarlos una vez
     finalizado el programa que los generó y
     posteriormente recuperarlos fácilmente.

     Los archivos de texto con formato, son muy
     sencillos de generar y recuperar, y muchos
     programas son capaces de importarlos con
     facilidad. Además de brindarnos la posibilidad
     de crearlos, examinarlos y modificarlos con un
     simple editor de textos.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   10

---

<!-- Page 11 -->

OPEN

   OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
   [, DELIM=delim] [, ERR=err] [, FILE=archivo]
   [, STATUS=estado] )


      La sentencia OPEN nos permite abrir un archivo y
      vincularlo con un nro. de unidad de entrada-salida,
      para poder referenciarlo posteriormente en las
      operaciones de lectura ó grabación.


      Esta sentencia permite además especificar otras
      características como el tipo de archivo, la forma de
      acceso, etc.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   11

---

<!-- Page 12 -->

UNIT (OPEN)

 OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
 [, DELIM=delim] [, ERR=err] [, FILE=archivo]
 [, STATUS=estado] )


 UNIT es el número de unidad que especifica el
 dispositivo lógico asociado (conectado) a un archivo
 externo físico (existente en un medio externo). Este
 especificador es un número entero no negativo.

 Utilizar un * en las operaciones de lectura y/o
 grabación significa que se harán sobre los dispositivos
 estándar de entrada-salida, es decir, el teclado ó la
 pantalla.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   12

---

<!-- Page 13 -->

ACCESS (OPEN)

 OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
 [, DELIM=delim] [, ERR=err] [, FILE=archivo]
 [, STATUS=estado] )


Es posible acceder a los archivos en forma
secuencial, directa ó en una modalidad que permite
agregar datos al final del mismo, esto se especifica
por medio del parámetro ACCESS y sus posibles
valores son:

SEQUENTIAL, DIRECT y APPEND, respectivamente.

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   13

---

<!-- Page 14 -->

ACTION (OPEN)

OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
[, DELIM=delim] [, ERR=err] [, FILE=archivo]
[, STATUS=estado] )



Un archivo puede utilizarse para lectura, grabación ó
para lectura-grabación, esto se especifica por medio
del parámetro ACTION, siendo sus posibles valores:

READ, WRITE ó READWRITE.


Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   14

---

<!-- Page 15 -->

STATUS (OPEN)

  OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
  [, DELIM=delim] [, ERR=err] [, FILE=archivo]
  [, STATUS=estado] )



 Si se utiliza STATUS=REPLACE, el archivo será
 creado si no existe y si existe se lo reemplazará por
 uno nuevo.

 Los archivos temporarios se especifican por medio del
 parámetro STATUS=SCRATCH, de esta forma, se
 borrarán una vez finalizado el programa.

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   15

---

<!-- Page 16 -->

Instrucciones de Entrada-Salida

       Las instrucciones de Entrada-Salida de
       FORTRAN permiten la interacción con
       diversos dispositivos. Esta interacción se
       realiza principalmente por medio de las
       instrucciones READ y WRITE.
       Si bien es posible utilizar la salida standard
       por medio de la instrucción PRINT, las
       instrucciones READ y WRITE, permiten una
       mayor flexibilidad, sobre todo en lo que se
       refiere al formato de los datos.

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   16

---

<!-- Page 17 -->

WRITE

         WRITE ( [UNIT=] unidad [, FMT=] fmt]
         [, ERR=err]) lista de salida


      La     instrucción   WRITE     permite     la
      especificación de formato para los datos.
      Esto permite generar archivos de datos con
      formatos standard para que puedan ser leídos
      por otros programas, como por ejemplo,
      GNUPLOT.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   17

---

<!-- Page 18 -->

Grabación de Archivos
               PROGRAM grabaCoord
                IMPLICIT NONE
               INTEGER n, i
               REAL(8) x, y, z

               !Abre un archivo, si no existe lo crea, si existe lo reemplaza
                 OPEN(UNIT=2, FILE='coordenadas',STATUS='REPLACE')
                 WRITE (*, '(A28)', ADVANCE='NO'),'Ingrese cantidad de puntos: '
                 READ *, n
                 DO i=1, n
                  WRITE (*, '(A2, I3, A4)', ADVANCE='NO') 'X(', i, ') = '
                  READ *, x
                  WRITE (*, '(A2, I3, A4)', ADVANCE='NO') 'Y(', i, ') = '
                  READ *, y
                  WRITE (*, '(A2, I3, A4)', ADVANCE='NO') 'Z(', i, ') = '
                  READ *, z
               ! Graba las coordenadas en el archivo
                  WRITE (2,'(3F15.5)') x, y, z
                 END DO
               ! Cierra el archivo
                 CLOSE (2, STATUS='KEEP')
               END PROGRAM
Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2016              18

---

<!-- Page 19 -->

READ

     READ ( [UNIT=] unidad [, FMT=] fmt]
     [, ERR=err][, END=endLabel]) lista de entrada



      Cuando se leen datos desde un archivo es
      necesario que el formato sea el adecuado.


      Una práctica común, es utilizar el mismo
      formato con el que fueron grabados.

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   19

---

<!-- Page 20 -->

Lectura de Archivos
               PROGRAM leeCoord

                IMPLICIT NONE

               INTEGER n, i
               REAL(8) x, y, z

               !Abre un archivo, si no existe lo crea, si existe lo reemplaza
                 OPEN(UNIT=2, FILE='coordenadas')
                 DO WHILE (.TRUE.)
                  ! Lee las coordenadas desde el archivo
                  READ (2,'(3F15.5)', END=99) x, y, z
                  ! Imprime las coordenadas en pantalla
                  WRITE (*,'(3F15.5)') x, y, z
                 END DO
               ! Esta sentencia se ejecuta cuando encuentra el final del archivo
               99 CONTINUE
               ! Cierra el archivo
                 CLOSE (2, STATUS='KEEP')

               END PROGRAM

Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2016             20

---

<!-- Page 21 -->

CLOSE

         CLOSE( [UNIT=]unidad [, STATUS =stat]
              [,ERR=errLabel][, IOSTAT=var] )


      Siempre es conveniente cerrar un archivo, al
      finalizar su uso, ya que esto libera recursos
      del sistema.


      Para conservar los datos del archivo se
      utiliza el especificador STATUS=”KEEP”.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   21

---

<!-- Page 22 -->

Especificación de Formato
Algunas de las especificaciones de formato más utilizadas
son:

A          - Texto.
D          - Números Reales de doble precisión, notación exponencial.
E          - Numeros Reales, notación exponencial.
ES         - Números Reales, notación ingenieril.
I          - Números Enteros.
X          - Espacio (space).
/          - Salto de Línea (newline).

  Ejemplo:
  WRITE(*, '(A, I5, ES10.4)' ADVANCE='NO'), ”EJEMPLO: ”, nro, valor

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   22

---

<!-- Page 23 -->

Especificación de Formato

 Ejemplo :

 INTEGER i
 REAL(8) x, y

 OPEN (2, FILE = ”entrada”, ACCESS = 'SEQUENTIAL')
 OPEN (3, FILE = ”salida”, ACCESS = 'SEQUENTIAL', STATUS = 'REPLACE')

 DO i=1, 10
   READ ( 2,'(2F10.4)' ) x, y
   WRITE (3,'(A6, F15.6, A2)' ) ”z = [ ”, sin(x)*cos(y), ” ]”
 END DO

 CLOSE(2)
 CLOSE(3)


Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   23

---

<!-- Page 24 -->

Procedimientos en FORTRAN
  Cuando en FORTRAN hablamos de procedimientos en
  forma genérica, nos estamos refiriendo tanto a subrutinas
  como a funciones. En este contexto, podemos diferenciar
  cuatro tipos de procedimientos:


                               EXTERNOS
                               INTERNOS
                               INTRÍNSECOS
                               MODULARES

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   26

---

<!-- Page 25 -->

Procedimientos Externos

Los procedimientos externos son funciones o subrutinas
que escribe el programador y que se encuentran fuera del
programa principal.

Los mismos pueden almacenarse en archivos fuente
separados o pueden incluirse dentro del mismo archivo del
programa principal, pero luego de la sentencia END.

Los procedimientos externos pueden contener a su vez
funciones y procedimientos internos, los que se situarán
luego de una sentencia CONTAINS y antes del final del
procedimiento.


Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   27

---

<!-- Page 26 -->

Procedimientos Internos
Los procedimientos internos son funciones o
subrutinas que se encuentran dentro del programa
principal, luego de la sentencia CONTAINS. Dichas
subrutinas o funciones sólo pueden ser invocadas por el
programa que las contiene.

Por otra parte los procedimientos internos son iguales a
los procedimientos externos excepto por:

    Los nombres de los procedimientos internos son
    locales. No globales.

    No se puede utilizar un procedimiento interno como
    argumento actual al invocar a otro procedimiento.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   28

---

<!-- Page 27 -->

Procedimientos Intrínsecos
   Los procedimientos intrínsecos son funciones o subrutinas
   predefinidas por el lenguaje FORTRAN y por lo tanto son
   automáticamente enlazados al programa.

   Entre otras cosas, los procedimientos intrínsecos realizan
   conversiones de datos y devuelven información sobre
   tipos de datos, ejecutan operaciones sobre datos
   numéricos y caracteres, controlan el final de los archivos,
   ejecutan operaciones de bit, etc.

                               HUGE(n)
                               BIT_SIZE(i)
                               ALLOCATED(A)
                               CALL RANDOM_SEED

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   29

---

<!-- Page 28 -->

Procedimientos Modulares

     Un procedimiento modular es un procedimiento
     declarado y definido dentro de un módulo.


     El código se situará luego de la sentencia MODULE y
     dentro de sentencias CONTAINS y END.


     Cualquier programa que desee acceder a los
     procedimientos públicos definidos en el módulo
     deberá incluir la sentencia USE con el nombre del
     módulo correspondiente.

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   30

---

<!-- Page 29 -->

Subrutinas
      SUBROUTINE nombresub [( [ lista de argumentos] )]
        [sentencias de declaración]
        [sentencias ejecutables]
      END [SUBROUTINE [nombresub]]

     Para invocar a una subrutina se utiliza la sentencia
     CALL.

     Una subrutina no devuelve directamente un valor.

     Cuando es invocada, una subrutina ejecuta el
     conjunto de acciones definido por sus sentencias
     ejecutables.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   31

---

<!-- Page 30 -->

Subrutinas
       Ejemplo:

                 SUBROUTINE Intercambio(a,b)
                 ! Declaracion de argumentos
                 REAL a,b

                 ! Declaracion de variables auxiliares
                 REAL auxi

                 ! Cuerpo de la subrutina
                   auxi=a
                   a=b
                   b=auxi

                 END SUBROUTINE Intercambio

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   32

---

<!-- Page 31 -->

Subrutinas
       Ejemplo de Invocación:

                PROGRAM MUESTRA
                INTEGER, PARAMETER:: n=3

                  CALL sub_A(n)         ! llamada a la subrutina
                  PRINT *, n

                CONTAINS

                SUBROUTINE sub_A(a)
                INTEGER a
                   ...
                END SUBROUTINE

                END PROGRAM

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   33

---

<!-- Page 32 -->

Funciones

      FUNCTION nombreFunc [( [ lista de argumentos] )]
        [sentencias de declaración]
        [sentencias ejecutables]
      END [FUNCTION [nombreFunc]]

        Una función se invoca directamente por su nombre
        y lista de argumentos.

        Una función devuelve directamente un valor.

        El valor de retorno de una función puede
        combinarse como parte de expresiones más
        complejas.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   34

---

<!-- Page 33 -->

Funciones
       Declaración:

                     FUNCTION factorial(n)
                     INTEGER factorial, n, aux

                     aux = 1

                       DO i=2, n
                         aux = i*aux
                       END DO

                       factorial = aux

                     END FUNCTION


Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2016   35

---

<!-- Page 34 -->

Funciones
       Retorno de arreglos:

                    FUNCTION hilbert(n)
                    INTEGER i,j,n
                    REAL, DIMENSION(n,n) :: hilbert

                    DO i=1, n
                     DO j=1, n
                      hilbert(i, j)=1.0/(i+j+1)
                     ENDDO
                    ENDDO

                    END FUNCTION


Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   36

---

<!-- Page 35 -->

INTENT

     INTENT especifica el uso intencional de los
     parámetros      formales   dentro      de un
     procedimiento.
     El uso del atributo INTENT protege de
     acciones no deseadas.
     Si el argumento es INTENT(IN), puede
     suministrarse una expresión o constante del
     tipo requerido en el parámetro actual.
     Si este es INTENT(OUT) o INTENT(INOUT),
     se debe suministrar una variable en el
     parámetro actual.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   37

---

<!-- Page 36 -->

INTENT
      Ejemplo de declaración:

                           SUBROUTINE intercambio (a, b)
                           INTENT (INOUT) :: a, b
                           .......


      Otro ejemplo:
             SUBROUTINE inversa(A,singular)
             REAL, DIMENSION(:,:), INTENT (INOUT) :: A
             LOGICAL;INTENT(OUT) :: singular
             ........
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   38

---

<!-- Page 37 -->

Módulos
Los módulos son archivos que contienen el código de
funciones y subrutinas ya compiladas, las cuáles
pueden ser invocadas desde el programa principal.
           PROGRAM myProg                                              MODULE myMOD

             USE myMOD                                                 CONTAINS

             CALL sub_A                                                SUBROUTINE sub_A
                                                                        ….
             CALL sub_B                                                END SUBROUTINE

             CALL sub_C                                                END MODULE
           CONTAINS
             SUBROUTINE sub_B
              …..
             END SUBROUTINE                                            SUBROUTINE sub_C
                                                                         ….
           END PROGRAM                                                 END SUBROUTINE
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016                      39

---

<!-- Page 38 -->

Módulos (I)
               MODULE matrixFunctions
                  IMPLICIT NONE
                  CONTAINS
               SUBROUTINE creaMatrizIdentidad(orden, matriz)
               !Crea una matriz identidad
               REAL(8), ALLOCATABLE :: matriz(:,:)
               INTEGER :: i, orden
               IF (ALLOCATED(matriz)) THEN
                  DEALLOCATE(matriz)
               ENDIF
               ! Crea la matriz
               ALLOCATE(matriz(orden,orden))
               !Inicializa la matriz
               matriz = 0
               DO i=1, orden
                  matriz(i,i) = 1                       Sique en la
               ENDDO                                  próxima página
               END SUBROUTINE creaMatrizIdentidad
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   40

---

<!-- Page 39 -->

Módulos (II)
           SUBROUTINE imprimeMatriz(a)
           !Imprime la Matriz
           REAL(8) a(:,:)
           INTEGER i,j,cantFilas, cantCols

           cantFilas = SIZE(a,DIM=1)
           cantCols = SIZE(a,DIM=2)
           DO i=1,cantFilas
            DO j=1,cantCols
             WRITE (*,'(F12.4)', ADVANCE='NO') a(i,j)
            ENDDO
            WRITE (*,*)
           ENDDO
           END SUBROUTINE imprimeMatriz
           END MODULE

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   41

---

<!-- Page 40 -->

Módulos (III)
  Declaración de módulos en Programa Principal:


           PROGRAM matrices

           !Modulos utilizados
           USE matrixFunctions

           IMPLICIT NONE

           ! Codigo del Programa principal
           ...
           END PROGRAM



Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   42

---

<!-- Page 41 -->

Bibliotecas de código (Libraries)
     Una forma muy difundida de reutilización de código,
     es la utilización de bibliotecas de funciones y sub-
     rutinas específicas.

     FORTRAN, es tal vez, uno de los lenguajes que
     posee la mayor cantidad de bibliotecas de
     funciones y sub-rutinas para la resolución de
     problemas relacionados con múltiples áreas de la
     matemática, la ciencia y la ingeniería.

     Más información sobre las librerías LAPACK y BLAS
     en http://www.netlib.org/lapack/explore-html/
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   43

---

<!-- Page 42 -->

Biblioteca LAPACK
       Linear Algebra PACKage




Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   44

---

<!-- Page 43 -->

Subrutina DGTSV                                 ( LAPACK )
  La subrutina DGTSV resuelve un sistema de
  Ecuaciones Lineales Tri-Diagonal




Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   45

---

<!-- Page 44 -->

Utilización de Librerías
              PROGRAM triDiag
              ! Resuelve un sistema tri-diagonal

               IMPLICIT NONE
              INTEGER, PARAMETER :: n=3
              REAL(8), DIMENSION(n) :: lD, dD, uD, x
              INTEGER INFO

                CALL ingVec(lD, "Diagonal Inferior ")
                CALL ingVec(dD, "Diagonal Principal ")
                CALL ingVec(uD, "Diagonal Superior ")
                CALL ingVec(x, "Terminos Independientes")

                CALL DGTSV( n, 1, lD, dD, uD, x, n, INFO )

                PRINT *, "La solucion es: ", x
                                                                         Sique en la
                CONTAINS                                               próxima página
              ! Sigue en la próxima transparencia

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016                    46

---

<!-- Page 45 -->

Utilización de Librerías

            SUBROUTINE ingVec(vec, title)
            ! Ingresa vector
            REAL(8) vec(:)
            INTEGER i,n
            CHARACTER*22 title

              CALL SYSTEM("clear")
              PRINT *, "Ingrese ", title

             n=SIZE(vec)
             DO i=1, n
              WRITE(*,'(A10, I2, A4)', ADVANCE='NO') "Elemento (", i, " ): "
              READ (*,*) vec(i)
             ENDDO
            END SUBROUTINE

            END PROGRAM

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016           47

---

<!-- Page 46 -->

Invocación a programas externos

  Para invocar a un programa externo, se utiliza
  la subrutina intrínseca SYSTEM.
  Por ejemplo:


  CALL SYSTEM ("clear")


  Invoca al programa ”clear” del Sistema
  Operativo para borrar la pantalla.

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   48

---

<!-- Page 47 -->

Gráficos con GNUPLOT

     GNUPlot es un programa de visualización de
     datos, el cuál puede utilizarse de forma
     interactiva desde una terminal ó desde un
     programa invocando a un script.

     Un script es un archivo con un conjunto de
     instrucciones que son interpretadas por el
     GNUPlot para realizar un gráfico determinado.

     Los scripts permiten generar visualizaciones
     de datos de gran calidad, en forma muy sencilla.

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   49

---

<!-- Page 48 -->

Ejemplo de Script (I)


set autoscale                               # escala los ejes automaticamente
unset log                                   # quita la escala logaritmica
unset label                                 # quita los titulos anteriores
set xtic auto                               # establece las divisiones del eje x
set ytic auto                               # establece las divisiones del eje y

set title "Valores de la Función"
set xlabel "x"
set ylabel "f(x)"

plot "misDatos.dat" using 1:2 title 'Seno(x)' with lines



Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016               50

---

<!-- Page 49 -->

Invocar GNUPLOT desde FORTRAN
 PROGRAM gnuplotTest

    IMPLICIT NONE

 REAL, PARAMETER:: pi=3.1415926537
 REAL(8) x
 INTEGER i

    OPEN (2, FILE = 'misDatos.dat', ACCESS = 'SEQUENTIAL', STATUS = 'REPLACE')

    DO i=0, 99
      x=i*pi/100.0
      WRITE(2, '(3F10.6)') x, sin(x), cos(x)
    END DO

    CLOSE (2, STATUS='KEEP')

   CALL SYSTEM(" gnuplot -persist 'prueba.p' ")
   READ(*,*)
 END

Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016        51

---

<!-- Page 50 -->

Ejemplo prueba.p

set autoscale                               # escala los ejes automaticamente
unset log                                   # quita la escala logaritmica
unset label                                 # quita los titulos anteriores
set xtic auto                               # establece las divisiones del eje x
set ytic auto                               # establece las divisiones del eje y

set title "Grafico de dos Funciones"
set xlabel "x"
set ylabel "f(x)"

plot "prueba.dat" using 1:2 title 'Seno(x)' with lines,\
     "prueba.dat" using 1:3 title 'Coseno(x)' with lines



Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016               52

---

<!-- Page 51 -->

Gráfico obtenido




Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   53

---

<!-- Page 52 -->

Ejemplo de Script (II)
# Ejemplo de script Gnuplot, para graficar los datos
# que se encuentran en varios archivos"
# Este archivo se llama spline.p
set autoscale                # escala los ejes automaticamente
unset log                    # quita la escala logaritmica (si la hubiera)
unset label                  # quita los titulos anteriores
set xtic auto                # establece automaticamente las divisiones del eje x
set ytic auto                # establece automaticamente las divisiones del eje y
set grid
set title "Aproximación por Splines cúbicos"
set xlabel "valores de x"
set ylabel "valores de y"

plot "curva1.dat" using 1:2 title 'trazador_1' with lines lw 2,\
   "puntos1.dat" using 1:2 title '' with points ls 2 lw 3 pt 7,\
   "curva2.dat" using 1:2 title 'trazador_2' with lines lw 2, \
   "puntos2.dat" using 1:2 title '' with points ls 2 lw 3 pt 7, \
   "curva3.dat" using 1:2 title 'trazador_3' with lines ls 4 lw 2, \
   "puntos3.dat" using 1:2 title 'datos' with points ls 2 lw 3 pt 7

 Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016         54

---

<!-- Page 53 -->

Gráfico combinando diferentes archivos
          plot "curva1.dat" using 1:2 title 'trazador_1' with lines lw 2,\
             "puntos1.dat" using 1:2 title '' with points ls 2 lw 3 pt 7,\
             "curva2.dat" using 1:2 title 'trazador_2' with lines lw 2, \
             "puntos2.dat" using 1:2 title '' with points ls 2 lw 3 pt 7, \
             "curva3.dat" using 1:2 title 'trazador_3' with lines ls 4 lw 2, \
             "puntos3.dat" using 1:2 title 'datos' with points ls 2 lw 3 pt 7




Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016             55

---

<!-- Page 54 -->

Grafico de Errores con Gnuplot




Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   56

---

<!-- Page 55 -->

Graficos 3D con Gnuplot




Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   57

---

<!-- Page 56 -->

Resumen del Tema
      La utilización de funciones y subrutinas permite abordar
  problemas complejos y subdividirlos en problemas más
  sencillos.
      Facilita la detección de errores en el código y por ende el
  mantenimiento de los programas.
     Mejora la legibilidad del código, lo que facilita su intercambio
  y el trabajo en equipo.
      Reduce la cantidad de código, eliminando redundancias y
  favoreciendo su reutilización.
     La utilización de bibliotecas ampliamente probadas facilita la
  creación de software de mayor calidad.
Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016    58

---

<!-- Page 57 -->

PREGUNTAS ...




Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2016   59

<!-- Source: CLASE2_23.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería


        Clase Nro. 2




                                                          “The best way to predict
                                                          the future is to invent it.”

                                                                          Alan Kay




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                  1

---

<!-- Page 2 -->

Temas a tratar en esta clase:

       Estructuras de Control
       Declaración de Arreglos (Arrays)
       Operaciones con Arreglos (Arrays)
       Lectura y Grabación de Archivos
       Subrutinas y Funciones
       Visualización de Datos
       Temas Avanzados de Programación                                    (opcional)


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                2

---

<!-- Page 3 -->

Cómo crear un programa desde cero
             1. - Crear un nuevo PROYECTO
             2. - Darle un nombre (preferentemente el mismo nombre del programa)
             3. - Aceptar la creación de una nueva carpeta donde se almacenarán
            todos los archivos del proyecto. (se creará una carpeta por cada programa)
             4. - Escribir el código del programa.
             5. - Grabarlo con el nombre del programa y extensión .f90 .
             6. - Compilar el programa.
             7. - Construir el programa ejecutable.
             8. - Si hay errores sintácticos, editar el programa, corregirlos y volver al
            paso 6.
              9. - Si no hay errores, ejecutar el programa.
            10. - Si hay errores semánticos editar el programa, corregirlos y volver
            al paso 6.
Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023             3

---

<!-- Page 4 -->

Estructura básica de un Programa
         [ PROGRAM nombre del programa ]

         [ declaración de módulos con funciones y subrutinas
         externas ]

         [ IMPLICIT NONE ]

         [ declaración de variables globales ]

         [ sección ejecutable]                                  Los paréntesis simbolizan
                                                                  que esas secciones o
                                                               instrucciones son optativas.
         [ CONTAINS
          sección de funciones y subrutinas internas ]

         END [PROGRAM [ nombre de programa ] ]

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                       4

---

<!-- Page 5 -->

IF                                           (Estructura de control de decisión)




    Ejemplo:


                                  IF (a < b ) THEN
                                   aux = a
                                   a=b
                                   b = aux
                                  END IF
Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023      5

---

<!-- Page 6 -->

IF THEN                                        (Estructura de control de decisión)




       Ejemplo:



                             IF (leftCornerX < 0) THEN
                              leftCornerX = 0
                             ELSE
                              aux = leftCornerX
                              leftCornerX = rightCornerX
                              rightCornerX = aux
                             END IF
Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023      6

---

<!-- Page 7 -->

IF ELSE IF                                (Estructura de control de decisión)



Ejemplo:
                                               IF (kWatts < 50) THEN
                                                costo = 30
                                               ELSE IF (kWatts < 100) THEN
                                                costo = 20+ 0.5*kWatts
                                               ELSE IF (kWatts < 150) THEN
                                                costo = 15+ 0.3*kWatts
                                               ELSE IF (kWatts < 200) THEN
                                                costo = 5+ 0.2*kWatts
                                               ELSE
                                                costo = 0.15*kWatts
                                               END IF


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023      7

---

<!-- Page 8 -->

SELECT CASE                               (Estructura de control de decisión)


 Ejemplo:
                                                     SELECT CASE (kWatts)
                                                       CASE (:49)
                                                        costo = 30
                                                       CASE (50:99)
                                                        costo = 20 + 0.5*kWatts
                                                       CASE (100:149)
                                                        costo = 15 + 0.3*kWatts
                                                       CASE (150:199)
                                                        costo = 5 + 0.2*kWatts
                                                       CASE DEFAULT
                                                         costo = 0.15*kWatts
                                                     END SELECT


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       8

---

<!-- Page 9 -->

DO                                      (Estructura de control de repetición)




Ejemplo:



  DO fila=1, maxFilas, 2
    DO col=1, maxCols, 3
      matriz(fila, col) = fila+2*col
    END DO
  END DO

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023      9

---

<!-- Page 10 -->

DO WHILE                                 (Estructura de control de repetición)




Ejemplo:



           DO WHILE (sigue /= 'n')
             WRITE (*, 'Desea continuar ?')
             READ(*,''), sigue
           END DO


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023     10

---

<!-- Page 11 -->

Sugerencias de Programación
          Comenzar creando un proyecto para cada programa.
          Así cada programa poseerá su propia carpeta.
          Incluir en la misma carpeta los archivos de datos y los scripts
          para graficar con el Gnuplot.
          Para ganar tiempo mientras prueban un programa o en un
          parcial, escriban el conjunto de datos (si no son muchos)
          dentro del mismo programa.
          Si los datos son muchos, generen un archivo de texto y léanlos
          desde el archivo. Las rutinas de ingreso de datos y validación
          son muy lindas pero pueden hacer perder mucho tiempo, si el
          conjunto de datos debe reingresarse muchas veces.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023     11

---

<!-- Page 12 -->

Al programar apliquen
                                  LA METODOLOGÍA




Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   12

---

<!-- Page 13 -->

Metodología                     KISS

                             Keep
                             It
                             Simple &
                             Short
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   13

---

<!-- Page 14 -->

Arreglos (Arrays)
         Los arreglos (Arrays) se utilizan para almacenar
         un conjunto de variables del mismo tipo.

         El espacio de memoria para almacenar los
         arreglos ESTATICOS es fijo y se reserva en
         tiempo de compilación.

         FORTRAN permite la utilización de arreglos
         DINÁMICOS. Esto permite optimizar recursos y
         reservar sólo la cantidad de memoria necesaria en
         cada momento.
Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023   15

---

<!-- Page 15 -->

Arreglos estáticos
       El número de dimensiones de un arreglo es
       denominado rango (rank) y el número total de
       elementos es el tamaño (size) del arreglo.

       La forma (shape) de un arreglo está determinada
       por su rango y la extensión de cada dimensión.
                                                                           Ejemplos de Tensores
                                                                          de tipo REAL, de rango 3
     REAL matriz (10, 3, 2)                                                    y de tamaño 60.

     REAL arreglo (0:9, -1:1, 4:5)
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023                  16

---

<!-- Page 16 -->

Arreglos dinámicos
                                                          Los Arreglos Dinámicos
   REAL(8), ALLOCATABLE :: A(:,:), B(:)
                                                          se especifican como
   INTEGER i, j, n                                        ALLOCATABLE.
     READ (*,*), n
     ALLOCATE(A(n, n), B(n))                              El espacio de memoria
                                                          se reserva en tiempo de
   DO i=1, n
                                                          ejecución por medio de
       B(i) = LOG(REAL(i))                                la instrucción
       DO j=1, n                                          ALLOCATE.
         A(i,j) = SQRT(REAL(i+j))
                                                          Dicho espacio se libera
       END DO
                                                          por medio de la
   END DO                                                 instrucción
   DEALLOCATE (A, B)                                      DEALLOCATE.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023        17

---

<!-- Page 17 -->

Asignar de valores a Arreglos
       Para referenciar a un arreglo se utiliza el nombre
       declarado en su definición.
       La asignación de un valor a dicho nombre significa
       que se asignará dicho valor a todos sus elementos.

                            REAL A( 1 0 ), B( 1 0 ), C( 1 0 )

                            A = 3.0
                            B = SQRT(A)
                            C=A+B

Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023   18

---

<!-- Page 18 -->

Operaciones con Arreglos
        Es posible realizar ciertas operaciones sobre los
        elementos de un arreglo.
        Por ejemplo:

                    REAL A ( 3,3 ), B( 3,3 ), C( 3,3)

                    A =2.7
                    B = 4.2
                    C=A+B
                    C=A-B                   Tener en cuenta que estas
                    C=A*B                   operaciones se realizan
                    C=A/B                   sólo elemento a elemento.


Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023   19

---

<!-- Page 19 -->

Referenciar a un elemento
            Los elementos de un arreglo se referencian por
            medio de subíndices.

            Los valores de estos subíndices pueden ser
            constantes, variables ó expresiones.

                       REAL A ( 3,3 ), B( 3,3 ), C( 89 ), R

                       B(2, 2) = 4.5
                       R = 7.1
                       C( INT(R)*2 + 1 ) = 2.7
                       A(1, 2) = B( INT( C(15) ), INT(SQRT(R)))

Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   20

---

<!-- Page 20 -->

Cómo referenciar a varios elementos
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


Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2023   21

---

<!-- Page 21 -->

Archivos en FORTRAN
        Los archivos permiten almacenar datos para que
        puedan ser utilizados por otros programas ó
        simplemente para resguardarlos una vez finalizado
        el programa que los generó y posteriormente
        recuperarlos fácilmente.

        Los archivos de texto con formato, son muy
        sencillos de generar y recuperar, y muchos
        programas son capaces de importarlos con
        facilidad. Además de brindarnos la posibilidad de
        crearlos, examinarlos y modificarlos con un simple
        editor de textos.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   22

---

<!-- Page 22 -->

OPEN                                                                      (Abrir un archivo)

     OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
     [, DELIM=delim] [, ERR=err] [, FILE=archivo]
     [, STATUS=estado] )


         La sentencia OPEN nos permite abrir un archivo y
         vincularlo con un nro. de unidad de entrada-salida, para
         poder referenciarlo posteriormente en las operaciones de
         lectura ó grabación.


         Esta sentencia permite además especificar otras
         características como el tipo de archivo, la forma de
         acceso, etc.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                   23

---

<!-- Page 23 -->

UNIT                                                         (Argumentos del OPEN)

  OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
  [, DELIM=delim] [, ERR=err] [, FILE=archivo]
  [, STATUS=estado] )



   UNIT es el número de unidad que especifica el dispositivo
   lógico asociado (conectado) a un archivo externo físico
   (existente en un medio externo). Este especificador es un
   número entre 1 y 99 (aunque hay algunos valores reservados).

   Utilizar un * en las operaciones de lectura y/o grabación
   significa que se harán sobre los dispositivos estándar de
   entrada-salida, es decir, el teclado ó la pantalla.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023         24

---

<!-- Page 24 -->

ACCESS                                                      (Argumentos del OPEN)


   OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
   [, DELIM=delim] [, ERR=err] [, FILE=archivo]
   [, STATUS=estado] )



Es posible acceder a los archivos en forma secuencial,
directa ó en una modalidad que permite agregar datos
al final del mismo, esto se especifica por medio del
parámetro ACCESS y sus posibles valores son :

SEQUENTIAL, DIRECT y APPEND.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023         25

---

<!-- Page 25 -->

ACTION                                                       (Argumentos del OPEN)


 OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
 [, DELIM=delim] [, ERR=err] [, FILE=archivo]
 [, STATUS=estado] )




 Un archivo puede utilizarse para lectura, grabación ó
 para lectura-grabación, esto se especifica por medio
 del parámetro ACTION, siendo sus posibles valores:

 READ, WRITE ó READWRITE.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023         26

---

<!-- Page 26 -->

STATUS                                                       (Argumentos del OPEN)


    OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
    [, DELIM=delim] [, ERR=err] [, FILE=archivo]
    [, STATUS=estado] )



    Si se utiliza STATUS=REPLACE, el archivo será
    creado si no existe y si existe se lo reemplazará por
    uno nuevo.

    Los archivos temporarios se especifican por medio del
    parámetro STATUS=SCRATCH, de esta forma, se
    borrarán una vez finalizado el programa.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023         27

---

<!-- Page 27 -->

Instrucciones de Entrada - Salida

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   28

---

<!-- Page 28 -->

WRITE                            (Imprimir en pantalla o grabar en un archivo)



          WRITE ( [UNIT=] unidad [, FMT=] fmt]
          [, ERR=err]) lista de salida


      La instrucción WRITE permite imprimir o grabar
      datos con cierto formato. Esto permite generar
      archivos de datos con formatos standard para
      que puedan ser leídos por otros programas,
      como por ejemplo, GnuPlot, planillas de
      cálculo, etc.

Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   29

---

<!-- Page 29 -->

Grabación de Archivos
        PROGRAM grabaCoord
         IMPLICIT NONE
        INTEGER n, i
        REAL(8) x, y, z

        !Abre un archivo, si no existe lo crea, si existe lo reemplaza
          OPEN(UNIT=2, FILE='coordenadas')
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
          CLOSE (2)
        END PROGRAM
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   30

---

<!-- Page 30 -->

READ                              (Leer desde el teclado o desde un archivo)



       READ ( [UNIT=] unidad [, FMT=] fmt]
       [, ERR=err][, END=endLabel]) lista de entrada


       Cuando se leen datos desde un archivo es necesario que el
       formato sea el adecuado.
       Una práctica común, es utilizar el mismo formato con el que
       fueron grabados.
       O utilizar un formato standard ampliamente difundido, como
       CSV (Comma Separated Values)

Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   31

---

<!-- Page 31 -->

Lectura de Archivos
        PROGRAM leeCoord
         IMPLICIT NONE

        INTEGER n, i, ioError
        REAL(8) x, y, z
        !Abre un archivo, si no existe lo crea, si existe reemplaza el anterior
          OPEN(UNIT=2, FILE='coordenadas')
          DO WHILE (.TRUE.)
           ! Lee las coordenadas desde el archivo
           READ (2,'(3F15.5)', IOSTAT=ioError) x, y, z
             IF (ioError == 0) THEN
               ! Imprime las coordenadas en pantalla
               WRITE (*,'(3F15.5)') x, y, z
             ELSE
               EXIT        ! Sale fuera del ciclo DO
           ENDIF
          END DO
        ! Cierra el archivo
          CLOSE (2)
        END PROGRAM

Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023      32

---

<!-- Page 32 -->

CLOSE                                                                (Cerrar un archivo)



     CLOSE( [UNIT=]unidad [, STATUS =stat]
          [,ERR=errLabel][, IOSTAT=var] )


      Siempre es conveniente cerrar un archivo, al finalizar su uso,
      ya que esto libera recursos del sistema. Por ejemplo, antes de
      llamar al GNUPlot para graficar debe cerrar el archivo de
      datos grabados, ya que de lo contrario, el GNUPlot no podrá
      leer los datos para graficarlos.
      Para conservar los datos del archivo se utiliza el especificador
      STATUS=”KEEP”, aunque ésta es la opción por defecto.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023               33

---

<!-- Page 33 -->

Especificaciones de Formato
Algunas de las especificaciones de formato más utilizadas
son:

A           - Texto.
D           - Números Reales de doble precisión, notación exponencial.
E           - Numeros Reales, notación exponencial.
ES          - Números Reales, notación ingenieril.
I           - Números Enteros.
X           - Espacio (space).
/           - Salto de Línea (newline).
      Ejemplo:
      WRITE(*, '(A, I5, ES10.4)' ADVANCE='NO'), ”EJEMPLO: ”, nro, valor
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   34

---

<!-- Page 34 -->

Especificaciones de Formato

     Ejemplo :
   INTEGER i
   REAL(8) x, y

   OPEN (2, FILE = ”entrada”)
   OPEN (3, FILE = ”salida”)

   DO i=1, 10
     READ ( 2,'(2F10.4)' ) x, y
     WRITE (3,'(A6, F15.6, A2)' ) ”z = [ ”, sin(x)*cos(y), ” ]”
   END DO

   CLOSE(2)
   CLOSE(3)


Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   35

---

<!-- Page 35 -->

Procedimientos en Fortran
  Cuando en FORTRAN hablamos de procedimientos en
  forma genérica, nos estamos refiriendo tanto a subrutinas
  como a funciones. En este contexto, podemos diferenciar
  cuatro tipos de procedimientos:



                                  EXTERNOS
                                  INTERNOS
                                  INTRÍNSECOS
                                  MÓDULOS
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   36

---

<!-- Page 36 -->

Procedimientos externos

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

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   37

---

<!-- Page 37 -->

Procedimientos internos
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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   38

---

<!-- Page 38 -->

Procedimientos intrínsecos
    Los procedimientos intrínsecos son funciones o
    subrutinas predefinidas por el lenguaje FORTRAN y por lo
    tanto son automáticamente enlazados al programa.
    Entre otras cosas, los procedimientos intrínsecos
    realizan conversiones de datos y devuelven información
    sobre tipos de datos, ejecutan operaciones sobre datos
    numéricos y caracteres, controlan el final de los archivos,
    ejecutan operaciones de bit, etc.


                                  SUM(vec)
                                  MAT_MUL(A, b)
                                  ALLOCATED(A)
                                  MAX_VAL(vec)
                                  DOT_PRODUCT(x, y)

Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   39

---

<!-- Page 39 -->

SUBRUTINAS
       SUBROUTINE nombresub [( [ lista de argumentos] )]
         [sentencias de declaración]
         [sentencias ejecutables]
       END [SUBROUTINE [nombresub]]


       Para invocar a una subrutina se utiliza la sentencia
       CALL.

       Una subrutina no devuelve directamente un valor.

       Cuando es invocada, una subrutina ejecuta el conjunto
       de acciones definido por sus sentencias ejecutables.
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023   40

---

<!-- Page 40 -->

SUBRUTINAS
        Ejemplo:
            SUBROUTINE Intercambio(a, b)
            ! Declaración de argumentos
            REAL a, b
            ! Declaración de variables auxiliares
            REAL aux
            ! Cuerpo de la subrutina
              aux=a
              a=b
              b=aux
            END SUBROUTINE Intercambio
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023   41

---

<!-- Page 41 -->

SUBRUTINAS
   Ejemplo de Invocación:
        PROGRAM matrices
        REAL, DIMENSION(10,10) :: matriz
          ...

           CALL imprimeMatriz(matriz)                  ! llamada a la subrutina
           READ(*,*)

        CONTAINS

        SUBROUTINE imprimeMatriz(matriz)
        REAL, DIMENSION(:,:) :: matriz
          ...
        END SUBROUTINE

        END PROGRAM
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023         42

---

<!-- Page 42 -->

FUNCIONES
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
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   43

---

<!-- Page 43 -->

FUNCIONES
      Declaración:
        FUNCTION factorial(n)
        INTEGER factorial, n, aux
             aux = 1
                DO i=2, n
                  aux = i*aux
                END DO
                factorial = aux
             END FUNCTION
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   44

---

<!-- Page 44 -->

FUNCIONES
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
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   45

---

<!-- Page 45 -->

INTENT

         INTENT especifica el uso intencional de los
         parámetros formales dentro de un procedimiento.
         El uso del atributo INTENT protege de acciones
         no deseadas.
         Si el argumento es INTENT(IN), puede
         suministrarse una expresión o constante del tipo
         requerido en el parámetro actual.
         Si este es INTENT(OUT) o INTENT(INOUT),
         se debe suministrar una variable en el parámetro
         actual.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   46

---

<!-- Page 46 -->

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
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   47

---

<!-- Page 47 -->

Invocar a programas externos

     Para invocar a un programa externo, se utiliza
     la subrutina intrínseca SYSTEM.
     Por ejemplo:
     CALL SYSTEM ("clear")

     Invoca al programa ”clear” del Sistema
     Operativo para borrar la pantalla. Utilizaremos
     esta subrutina para invocar desde nuestro
     programa a otros programas como el GnuPlot.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   48

---

<!-- Page 48 -->

Gráficos con Gnuplot

        Gnuplot es un programa de visualización de datos,
        el cuál puede utilizarse de forma interactiva desde
        una terminal ó desde un programa invocando a un
        script.
        Un script es un archivo con un conjunto de
        instrucciones que son interpretadas por el Gnuplot
        para realizar un gráfico determinado.
        Los scripts permiten generar visualizaciones de
        datos de gran calidad, en forma muy sencilla.
        Más información sobre Gnuplot en www.gnuplot.info

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   49

---

<!-- Page 49 -->

Gráfico de Errores con GNUPlot




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   50

---

<!-- Page 50 -->

Gráficos 3D con GNUPlot




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   51

---

<!-- Page 51 -->

Scripts para graficar con Gnuplot
 Ejemplo de script: ‘prueba.p’

set autoscale                           # escala los ejes automaticamente
unset log                               # quita la escala logaritmica
unset label                             # quita los titulos anteriores
set xtic auto                           # establece las divisiones del eje x
set ytic auto                           # establece las divisiones del eje y

set title "Valores de la Función"
set xlabel "x"
set ylabel "f(x)"

plot "misDatos.dat" using 1:2 title 'Seno(x)' with lines


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   52

---

<!-- Page 52 -->

Invocar a Gnuplot desde FORTRAN
   PROGRAM gnuplotTest

        IMPLICIT NONE
   REAL, PARAMETER:: pi=3.1415926537
   REAL(8) x
   INTEGER i
        OPEN (2, FILE = 'misDatos.dat')
        DO i=0, 99
          x=i*pi/100.0
          WRITE(2, '(3F10.6)') x, sin(x), cos(x)
        END DO

        CLOSE (2)
     CALL SYSTEM(" gnuplot -persist 'prueba.p' ")
     READ(*,*)                                                        En WindowsTM, escriban el
   END                                                                nombre sin comillas simples

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                   53

---

<!-- Page 53 -->

Gráficos con GNUPlot
 Otro ejemplo de Script:
set autoscale                           # escala los ejes automaticamente
unset log                               # quita la escala logaritmica
unset label                             # quita los titulos anteriores
set xtic auto                           # establece las divisiones del eje x
set ytic auto                           # establece las divisiones del eje y

set title "Grafico de dos Funciones"
set xlabel "x"
set ylabel "f(x)"

plot "prueba.dat" using 1:2 title 'Seno(x)' with lines,\
     "prueba.dat" using 1:3 title 'Coseno(x)' with lines


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   54

---

<!-- Page 54 -->

Gráfico obtenido con GNUPlot




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   55

---

<!-- Page 55 -->

Gráficos con GNUPlot
 Otro ejemplo más :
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
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023      56

---

<!-- Page 56 -->

Gráfico combinando varios archivos
       plot "curva1.dat" using 1:2 title 'trazador_1' with lines lw 2,\
          "puntos1.dat" using 1:2 title '' with points ls 2 lw 3 pt 7,\
          "curva2.dat" using 1:2 title 'trazador_2' with lines lw 2, \
          "puntos2.dat" using 1:2 title '' with points ls 2 lw 3 pt 7, \
          "curva3.dat" using 1:2 title 'trazador_3' with lines ls 4 lw 2, \
          "puntos3.dat" using 1:2 title 'datos' with points ls 2 lw 3 pt 7




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   57

---

<!-- Page 57 -->

CUESTIONES PARA INVESTIGAR . . .

     ¿ Puede una función FORTRAN retornar más de un valor ?
      ¿ De qué forma ?

     ¿ Puede pasarse el nombre de un procedimiento como un
     parámetro de otro procedimiento ?

     ¿ Qué función GNUPLOT realiza un gráfico 3D a partir de
     un conjunto de puntos almacenados en un archivo ?

     ¿ Cómo deben estar grabados los datos en dicho archivo
     para que GNUPLOT pueda graficarlo adecuadamente ?


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   58

---

<!-- Page 58 -->

Programación Avanzada

     Aquí encontrarán algunos temas de programación
     más avanzada.
     Si bien es posible programar todos los algoritmos
     correspondientes a los métodos que analizamos en
     la asignatura sin la necesidad de utilizar las técnicas
     que se muestran a continuación, las mismas
     representan un conocimiento más avanzado de la
     programación.
     Por lo tanto, es una sección opcional sólo para
     espíritus inquietos, curiosos y valientes.
     Vamos, adelante !!!

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   59

---

<!-- Page 59 -->

Especificación de formato variable
      Ejemplo :

       PROGRAM grabaVector

       REAL(8), ALLOCATABLE :: v(:)
       CHARACTER*15 formato, filename
       INTEGER n=6

       WRITE (*, '(A30)', ADVANCE = 'NO') ”Ingrese el nombre del archivo: ”
       READ filename
       WRITE (*, '(A30)', ADVANCE = 'NO') ”Ingrese el orden del vector: ”
       READ n

       ! Reserva espacio para v
       ALLOCATE(v(n)
                                                                            Sique en la
       v=0                                                                próxima página

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                    60

---

<!-- Page 60 -->

Especificación de formato variable
   (Continuación)

   ! Especifica el formato de grabación en una variable
   WRITE (formato,'(A4,I2,A2,I2,A1,I1,A1)' ) "(I5,", n+1, "F", 15, ".", 6, ")"

   ! Abre el archivo
   OPEN (2, FILE = filename)

   DO i=1, 10
     v(:n-1) =v(2:n)+SQRT(i)
     WRITE (2, formato) i, v
   END DO

   CLOSE (2)
   DEALLOCATE(v)

   END PROGRAM



Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023       61

---

<!-- Page 61 -->

MÓDULOS                                       (Ver en Programación Avanzada)


          Las Subrutinas y Funciones relacionadas pueden
          agruparse definiéndolas dentro de un módulo.


          El código se situará luego de la sentencia MODULE y
          dentro de sentencias CONTAINS y END.


          Cualquier programa que desee acceder a los
          procedimientos públicos definidos en el módulo deberá
          incluir la sentencia USE con el nombre del módulo
          correspondiente.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   63

---

<!-- Page 62 -->

MÓDULOS (I)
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
       matriz(i,i) = 1                                                        Sique en la
    ENDDO                                                                   próxima página
    END SUBROUTINE creaMatrizIdentidad
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023                    64

---

<!-- Page 63 -->

MÓDULOS (II)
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

Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023   65

---

<!-- Page 64 -->

MÓDULOS (III)
Declaración de Módulos en el Programa Principal
             PROGRAM matrices

             ! Declaración de Módulos con funciones y
             subrutinas externas
             USE matrixFunctions
             IMPLICIT NONE
             ! Codigo del Programa principal
             ...
             END PROGRAM

 Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   66

---

<!-- Page 65 -->

Bibliotecas de código                                              (Libraries)
      Una forma muy difundida de reutilización de
      código, es la utilización de bibliotecas de funciones y
      sub-rutinas específicas.

      FORTRAN, es tal vez, uno de los lenguajes que
      posee la mayor cantidad de bibliotecas de
      funciones y sub-rutinas para la resolución de
      problemas relacionados con múltiples áreas de la
      matemática, la ciencia y la ingeniería.

      Más información sobre las librerías LAPACK y BLAS
      en http://www.netlib.org/lapack/explore-html/
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       67

---

<!-- Page 66 -->

Biblioteca LAPACK
  Linear Algebra PACKage




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   68

---

<!-- Page 67 -->

Utilización de la Biblioteca LAPACK
  Linear Algebra PACKage




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   69

---

<!-- Page 68 -->

Subrutina DGTSV                                                 (LAPACK)
   La subrutina DGTSV resuelve un sistema de
   Ecuaciones Lineales Tri-Diagonal




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       70

---

<!-- Page 69 -->

Utilización de Bibliotecas de código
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

               CONTAINS                                                      Sique en la
             ! Sigue en la próxima transparencia                           próxima página
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023                    71

---

<!-- Page 70 -->

Utilización de Bibliotecas de código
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

Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   72

---

<!-- Page 71 -->

Resumiendo...
      La utilización de funciones y subrutinas permite abordar problemas
    complejos y subdividirlos en problemas más simples.
        Facilita la detección de errores en el código y por ende el
    mantenimiento de los programas.
      Mejora la legibilidad del código, lo que facilita su intercambio y el
    trabajo en equipo.
        Reduce la cantidad de código, eliminando redundancias y
    favoreciendo su reutilización.
        La utilización de bibliotecas ampliamente probadas facilita la
    creación de software de mayor calidad.

Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023    73

---

<!-- Page 72 -->

Preguntas . . .




Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   74

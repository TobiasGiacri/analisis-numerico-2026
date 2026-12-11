<!-- Source: Clases 1-4.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería

Clase Nro. 1




                    “Siempre que enseñes,
                     enseña a dudar de lo
                     que enseñes.”

                    José Ortega y Gasset

---

<!-- Page 2 -->

Integrantes de la Cátedra
               Francisco Lizarralde                - Prof. Asociado

               Francisco Álvarez                  - Prof. Adjunto

               Carla Mana                          - J.T.P.

               Ezequiel Ayarzábal                  - Ayte. Graduado

               Lucas Sánchez Fellay                - Ayte. Graduado

               Ignacio Jozami                      - Ayte. Alumno

               Joaquín Cruces                       - Ayte. Alumno

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 3 -->

Evaluación y Régimen de Promoción

     Se tomarán 2 (dos) exámenes parciales.
     Los exámenes parciales serán teórico-prácticos.
     En la parte práctica se evaluará la habilidad para
     resolver problemas concretos en computadora.
     Se deberá presentar un Trabajo Final Integrador por
     grupo, preferentemente de 3 integrantes.
     El trabajo final, al igual que los parciales, sólo serán
     válidos durante la correspondiente cursada.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   3

---

<!-- Page 4 -->

Campus Virtual




  Utilizaremos el Campus Virtual de la Facultad de Ingeniería campus.fi.mdp.edu.ar
  como plataforma principal de trabajo para la asignatura. Allí encontrarán todos los
  contenidos necesarios, los cuales estarán disponibles a medida que avance la
  cursada. Las comunicaciones se realizarán únicamente por medio de los Foros
  internos del Campus.
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020              4

---

<!-- Page 5 -->

Software y Bibliotecas de Funciones

          Compilador
          FORTRAN
                                             GFORTRAN
                                                    GNU FORTRAN



                                                 LAPACK
           Bibliotecas de                       Linear Algebra Package
           Funciones
           Especializadas

                                                    BLAS
                                         Basic Linear Algebra Subprograms
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020     5

---

<!-- Page 6 -->

GEANY                      Entorno Integrado de Desarrollo (IDE)




Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   6

---

<!-- Page 7 -->

GNUPLOT Visualización de Resultados




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   7

---

<!-- Page 8 -->

Distribución PORTEUS personalizada para
ANÁLISIS NUMÉRICO PARA INGENIERÍA
PORTEUS es un Sistema
Operativo Libre, derivado de
Slackware.

Se trata de una versión LIVE por
lo que no se requiere instalarla
en la computadora, simplemente
se arranca desde un USB.

Esta versión fue creada a partir
de PORTEUS por alumnos de
Análisis     Numérico        para
Ingeniería y contiene todos los
programas necesarios para el
estudio de nuestra asignatura.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   8

---

<!-- Page 9 -->

Otras opciones . . .
Existe una amplia variedad de Sistemas Operativos Libres
GNU/Linux. (Se denominan Distribuciones)
Ubuntu es una excelente opción, si desean una instalación sencilla.
Una vez instalado, pueden cargar los programas que usamos en la
asignatura, Geany, GFortran, GnuPlot, etc.
Las computadoras del Programa Conectar Igualdad, tienen una
antigua           versión         de   Ubuntu     incorporada.             Simplemente   con
conectarse a los repositorios de dicha versión es posible cargar el
software necesario.


Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020           9

---

<!-- Page 10 -->

Temas a tratar en esta clase :

      Introducción al Análisis Numérico

      Errores Numéricos

      Representación de Números en Computadora

      Errores en las Operaciones

      Introducción a FORTRAN

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   10

---

<!-- Page 11 -->

¿Cuál es el objetivo del Análisis Numérico ?


 El Análisis Numérico nos permite abordar
 aquellos problemas que son extremadamente
 complicados, cuando no imposibles de resolver
 en forma analítica.

 El principal objeto de estudio consiste en
 analizar diferentes métodos de resolución, para
 elegir el más adecuado para resolver cada
 problema en particular, y así lograr una solución
 con la exactitud requerida.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   11

---

<!-- Page 12 -->

¿Qué se estudia en Análisis Numérico ?

  En el Análisis Numérico es muy importante el
  estudio de los errores, ya sean estos, de
  modelado, de representación ó inherentes a los
  métodos aplicados.


  La elección del        algoritmo y del   modelo
  matemático tienen gran influencia en el proceso
  de     cálculo y en el modo en que debemos
  interpretar los resultados obtenidos.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   12

---

<!-- Page 13 -->

Tipos de Error

     Error de formulación del Modelo Matemático.

     Error inherente al algoritmo. (Error sistemático)

     Error de redondeo o truncamiento.

     Error de representación numérica.

     Error en las operaciones. (Error de propagación)

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   13

---

<!-- Page 14 -->

Error de Modelado
 Plataforma petrolífera Sleipner A




                                                       Modelado de Elementos Finitos
                                                        de los tanques de flotación
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020            14

---

<!-- Page 15 -->

Error de Modelado en la Sleipner A
El 23 de agosto de 1991, la plataforma petrolífera Sleipner A propiedad de la empresa noruega
Statoil, que se encontraba situada en el mar del Norte a 82 metros de profundidad, se hundió.

La causa del error fue un modelado numérico de elementos finitos incorrecto de la plataforma. Esto
produjo una fuga de agua en una de las paredes de uno de los 24 tanques de aire de 12 metros de
diámetro que permitía la flotación de la plataforma de 57000 toneladas de peso, que además,
soportaba a más de 200 personas y el equipamiento de extracción con un peso adicional de unas
40000 toneladas. Las bombas de extracción de agua no fueron capaces de evacuar toda el agua.

La falla representó un costo total de 700 millones de euros.

Para el modelado de los tanques de la plataforma se utilizó el programa de elementos finitos
NASTRAN y una aproximación mediante un modelo elástico lineal. Esta aproximación no era
correcta, lo que produjo una subestimación de un 47% de los esfuerzos que debían soportar las
paredes de los tanques. Por esta razón, ciertas paredes fueron diseñadas con un grosor insuficiente.

Un análisis posterior al accidente, utilizando un modelado numérico correcto, demostró que el
diseño de la plataforma provocaría fugas en algunos de los tanques cuando ésta estuviese sobre
agua, a 62 metros de profundidad.

La fuga real se produjo cuando la plataforma estaba sobre agua, a 65 metros de profundidad, lo
cual explica perfectamente la causa de la falla.

Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020                 15

---

<!-- Page 16 -->

Inauguración del Millenium Bridge




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   16

---

<!-- Page 17 -->

Modelado Numérico del Millenium Bridge
El 12 de junio de 2000 se cerró el paso de personas por el famoso Millenium Bridge) en
Londres, sólo dos días después de su inauguración. El Millenium Bridge es un puente de
acero de 325 m. construido para permitir el paso de peatones sobre el río Támesis.
La causa de la clausura: Una vibración lateral mucho mayor que la esperada debido a un
fenómeno denominado excitación lateral síncrona.




Luego de realizar un modelado numérico y experimentar con diversos escenarios, se
ensayaron diferentes soluciones hasta determinar la más adecuada para corregir el problema.
  Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020          17

---

<!-- Page 18 -->

Error de Truncamiento

 Truncar un número decimal x en el               dígito
 correspondiente a 10(-d) de su representación decimal
 consiste en reemplazar todos los dígitos a la derecha
 de ese dígito, por ceros.

                        π=3,14159265358979323846...
         Valor truncado en el 7mo. decimal

                                   T7 =3,1415926
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020   18

---

<!-- Page 19 -->

Consecuencias del Error de Truncamiento




Entre 1981 y 1983, el valor del índice de la Bolsa de Valores de Vancouver que fue establecido
inicialmente en un valor de 1000,000 se recalculaba con cada transacción. Sin embargo el resultado era
truncado (no redondeado) con una exactitud de tres cifras decimales. Este cálculo se repetía con cada
una de las casi 3000 transacciones que ocurrían diariamente.

Como resultado de ese truncamiento reiterado el índice disminuía alrededor de 1 punto por día y
alrededor de 20 puntos por mes.

Cuando se percataron del problema tomaron la decisión de recalcular el índice y corregirlo durante el
fin de semana del 26 de Noviembre de 1983. El valor de este índice al cierre de las operaciones del
viernes 25 de Noviembre era de 524,811, mientras que el valor recalculado era de 1098,892.

Para corregir el error acumulado en el valor del índice durante 22 meses de operaciones se debió
incrementar el mismo en 574,081 durante un fin de semana en el que por cierto no hubo operaciones.
  Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020                19

---

<!-- Page 20 -->

Error de Redondeo
Redondear un número x>0 en el dígito 10(-d)
consiste en truncar el valor ( x + 0.5 10(-d) ).
Si x<0 al redondear quedará como -|x|
redondeado.

                         π=3,14159265358979323846. . .
          Valor redondeado en el 7mo. decimal

                                   R7 =3,1415927
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   20

---

<!-- Page 21 -->

Error de Representación

       No siempre es posible almacenar en una
       computadora los valores exactos.

       La representación aproximada de los valores
       exactos se suele denominar números de máquina.

       La diferencia entre el valor exacto y su
       representación se denomina error inherente a la
       representación, ó simplemente error de
       representación.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   21

---

<!-- Page 22 -->

Representación de Números en Computadora
             Representación de los Números Reales



-∞                                              0                                               +∞



           Representación Numérica en Computadora

                                  Mínimo                 Mínimo
                                  Negativo               Positivo




                                                    0

       Máximo                             Valores                                    Máximo
       Negativo                        Representados                                 Positivo

Mg.Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2020                   22

---

<!-- Page 23 -->

Representación de Números en Computadora

    Por ejemplo, una variable de tipo REAL de 4
    bytes (32 bits), posee los siguientes rangos:

     Máximo Positivo: 3.4028235E+38
     Máximo Negativo: -3.4028235E+38

     Mínimo Positivo:                       1.1754944E-38
     Mínimo Negativo:                      -1.1754944E-38
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   23

---

<!-- Page 24 -->

Conversión de decimal a binario
       Conversión de un número decimal con |x| > 1 al
       sistema binario. Ejemplo: x = 23

                                  23 2
                                   1 11 2
                                      1 5 2
                                        1 2 2
                                          0 1
   (10111)2 = 1x24 + 0x23 + 1x22 + 1x21 + 1x20 =
            = 16 + 0 + 4 + 2 + 1 = (23)10
Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   24

---

<!-- Page 25 -->

Conversión de decimal a binario
Conversión de un número decimal con |x| < 1
al sistema binario. Ejemplo: x = 0.125
                                   0.125
                                   x2
                                   0.25
                                   x2
                                   0.5
                                   x2
                                   1.0
                (0.001)2 = 0x2-1 + 0x2-2 + 1x2-3 =
                       = 0 + 0 + 0.125 = (0.125)10
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   25

---

<!-- Page 26 -->

Error de Representación Numérica
 El 25 de febrero de 1991, durante la guerra del Golfo, una batería de misiles Patriot
 norteamericanos en Dharan (Arabia Saudita) no logró interceptar un misil Scud iraquí.
 Como consecuencia murieron 28 soldados norteamericanos.
 La causa: La acumulación de errores numéricos representación numérica en el tiempo
 transcurrido.




  Como la batería de misiles llevaba más de 100 horas en actividad, este error
  acumulado produjo una diferencia de 0.34seg, en la determinación del tiempo, lo que a
  la velocidad de 6000 km/h que viaja el misil representa una diferencia de medio
  kilómetro con respecto a la posición del objetivo.
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020           26

---

<!-- Page 27 -->

Número Binario Periódico
No siempre un nro. decimal exacto puede convertirse en
un nro. binario exacto. Ejemplo: x = 0.1
                      0.1                                                      Continúo con la
                       x2                   Continúo con la
                                                                               parte fraccionaria

                      0.2                   parte fraccionaria                      0.2
                       x2                         0.6                                x2
                      0.4                          x2                               0.4
                       x2                         1.2                                x2
                      0.8                                                           0.8
                       X2                                                            x2
                      1.6                                                           1.6
                (0.1)10 = (0.000110011001100......)2          Número Binario Periódico
Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020                    27

---

<!-- Page 28 -->

Representación Numérica en Computadora
       Los números reales se almacenan en la
       computadora en forma binaria, como números de
       punto flotante. ( Signo, Mantisa y Exponente )

       Actualmente la mayoría de las computadoras
       representa los valores numéricos de acuerdo a la
       definición del IEEE-754 Floating Point Numbers
       Standard.

       Un número real de simple precisión ocupa 32
       bits, mientras que uno de doble precisión ocupa
       64 bits de memoria.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   28

---

<!-- Page 29 -->

Representación Numérica en Computadora

        Un número de máquina consta de 3 partes:

              SIGNO
              EXPONENTE
              MANTISA



       SIGNO EXPONENTE                    MANTISA




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   29

---

<!-- Page 30 -->

Representación Normalizada IEEE-754
Representación del valor 0.15625, según el IEEE-754 Floating Point Numbers Standard

                         SIGNO                             ( EXPONENTE−127)
                (−1)              ∗(1.MANTISA)2∗2

                        0              124−127
               −1 ∗1.012∗2

                                       −3     1.25
                   1∗1.2510∗2             =      =0.15625
                                                  8

       SIGNO EXPONENTE                             MANTISA




Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020   30

---

<!-- Page 31 -->

Representación Normalizada IEEE-754
  Representación del valor -118.625, según el IEEE-754 Floating Point Numbers Standard

              SIGNO                          EXPONENTE−127 
    −1              ∗1.MANTISA 2∗2

               1                       133−127
      −1 ∗1.1101101012∗2

                                      6
     −1∗1.85351562510∗2 =1.853515625∗64=−118,625

     SIGNO EXPONENTE                        MANTISA




Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020         31

---

<!-- Page 32 -->

Representación de ±∞ y NaN
Ciertas operaciones pueden producir resultados
particulares:

      Un valor ±∞ se representa con el máximo exponente
      y todos los bits de la mantisa iguales a cero.

      Un valor NaN (Not a Number) se representa con el
      máximo exponente y al menos un bit de la mantisa
      distinto de cero.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 33 -->

NAN - Not a Number
  Existen tres casos de operaciones que generan NaN


        Operaciones en las que al menos un operando es
        un NaN.

        Indeterminaciones

        Operaciones con números reales que dan como
        resultado un valor complejo.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   33

---

<!-- Page 34 -->

NAN - Indeterminaciones
       Las divisiones 0/0 y ±∞/±∞
       Las multiplicaciones 0×±∞ y ±∞×0
       Las sumas ∞ + (−∞), (−∞) + ∞ y las restas
       equivalentes.
       El standard, posee además funciones alternativas
       para el cálculo de potencias:
       La función pow standard y el exponente entero
       pown definen 00, 1∞, and ∞0 as 1.
       La función powr define a las tres formas
       indeterminadas anteriores como operaciones
       inválidas y por lo tanto retorna NaN.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   34

---

<!-- Page 35 -->

NAN - Operaciones con Reales
Operaciones con Reales que dan como resultado un


        La raíz cuadrada de un número negativo.

        El logaritmo de un número negativo.

        La inversa del seno ó coseno de un número que es
        menor que −1 ó mayor que +1.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   35

---

<!-- Page 36 -->

Cifras Significativas
   El dígito más significativo de un número real x no
   nulo, es el dígito no nulo más a la izquierda de su
   expansión decimal.

   Todos los dígitos, incluyendo los ceros a la derecha
   del dígito más significativo, son significativos y el
   último desplegado se llama dígito menos
   significativo.

   Los ceros a la izquierda del dígito más significativo,
   no son significativos.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   36

---

<!-- Page 37 -->

Ejemplo de Cifras Significativas

                                                   Dígito menos significativo

  Dígito más significativo



                                  0,00724100

  Cifras no significativas
                                                     Cifras significativas
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020   37

---

<!-- Page 38 -->

Error Absoluto

  Dado un número exacto x y un número
  aproximado X, el cual difiere ligeramente
  de x, llamamos error absoluto Δ(X)) a:

                                                                   Cota
                                                                   Cotade
                                                                        deError
                                                                          ErrorAbsoluto
                                                                                Absoluto



                                    X =∣x− X∣≤ X

Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020               38

---

<!-- Page 39 -->

Cifras Exactas y Error Absoluto
 Definición: Si X es un valor aproximado de un valor
 exacto x, se dice que X aproxima a x hasta el k-ésimo
 dígito significativo, si:

                                                                −k
                          Δ( X )=|X−x| ≤ 0.5⋅10 =Δ X

 Por lo tanto, se dice que X posee k cifras exactas. El
 error absoluto máximo de un número determina la
 cantidad k de cifras exactas y viceversa.
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020   39

---

<!-- Page 40 -->

Error Relativo
  El error relativo de un número aproximado X,
  es la relación entre el error absoluto Δ(X)) del
  número y el valor absoluto del número
  “exacto” x , para x ≠ 0.
  El error relativo permite independizar el error,
  de la magnitud de los valores.
                                                                    Cota
                                                                    Cotade
                                                                         deError
                                                                           ErrorRelativo
                                                                                 Relativo


                                          ∣x− X∣
                                  δ ( X )=       ≤δ X
                                            ∣x∣
Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020             40

---

<!-- Page 41 -->

Cifras Exactas y Error Relativo
  Supongamos que el número x = mantisa*10exp tiene
  k cifras exactas.
  Como la mantisa de x tiene k-1 cifras decimales
  exactas, entonces
                                                         −(k−1)
                                  Δ(m) ≤ 0.5⋅10

     Por lo tanto el error absoluto de x es:

                                                   −(k−1)            exp
                          Δ( X ) ≤ 0.5⋅10                    ⋅10
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   41

---

<!-- Page 42 -->

Cifras Exactas y Error Relativo
Por lo tanto, la cantidad k de cifras exactas puede ser
expresada en función de su error relativo como:

                                                     −(k−1)            exp
                |X −x|   0.5⋅10     ⋅10
        δ( X )=        =          exp
                                                                              =δ X
                  |x|        m⋅10
O escrito de otra forma:

                                                         −k
                                  Δ( x) ≤ 5⋅10 ⋅|m|

Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020          42

---

<!-- Page 43 -->

Errores en las Operaciones
Los errores en los valores se propagan a través de ciertas

        Adición insignificante

        Sustracción catastrófica

        Producto por un valor grande

        Cociente con denominador pequeño

        Funciones mal condicionadas
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   43

---

<!-- Page 44 -->

Errores en Adiciones y Sustracciones
Para sumar (o restar) números de máquina, se igualan los
exponentes, se suman (o restan) las mantisas, y finalmente, se
normaliza el resultado (y se representa nuevamente como número
como número de máquina).

Si se suman dos números de máquina, cuyas magnitudes son muy
diferentes, el menor de ellos, prácticamente no es tenido en
cuenta.

Si se restan dos números de máquina, cuyas magnitudes son muy
similares, la representación del resultado es prácticamente cero.

 Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   44

---

<!-- Page 45 -->

Error en la Sustracción
    Si calculamos las raíces de la ecuación de segundo
    grado: ax2 + bx + c = 0    con a=1, b= -105 y c=1.

   Cuyas raíces exactas redondeadas a 11 decimales
   son :
                    X1 = 99999.999990
                    X2 = 0.000010000000001

   Sucede que al ser b2 >> 2*a*c, los valores que se
   obtienen con una calculadora operando con 11
   decimales son:
                  X1 = 100000.0
                  X2 = 0
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   45

---

<!-- Page 46 -->

Como evitar el Error en la Sustracción
  Sin embargo si calculamos la raíz X2 a partir del valor obtenido
  para X1

  Con la expresión obtenida al despejar X2 de la ecuación original :

                                                c
                                       x 2=
                                              a . x1

   Obtenemos estos valores que son mucho más exactos :

                                  X1 = 100000.00
                                  X2 = 0.00001000000

Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   46

---

<!-- Page 47 -->

Errores en el Producto y el Cociente
Para multiplicar (o dividir) números de máquina, se
multiplican (o dividen) las mantisas, se suman (o restan )los
exponentes, y finalmente, se normaliza el resultado (se
representa nuevamente como número de máquina).

La multiplicación de un número por otro de gran magnitud
produce una amplificación del error existente en el primero.

El cociente de un número por otro muy pequeño también
produce una amplificación del error. En ambos casos el error
de representación aumenta considerablemente.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   47

---

<!-- Page 48 -->

Error al evaluar una Función

Condicionamiento de una Función
      Se dice que el cálculo del valor de una función f(x) está
      bien condicionado (o es numéricamente estable), si la
      exactitud hallada en el valor calculado f(x) es
      aproximadamente igual a la de x.


      En caso contrario, se dice que el cálculo del valor de una
      función está mal condicionado, o bien que f(x) está mal
      condicionada.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   48

---

<!-- Page 49 -->

Número de Condición de una Función
El error relativo de una función es proporcional al error
relativo de la variable:

                                  ∣δ f ( X )∣≈C∗∣δ X∣

A este factor de proporcionalidad se le llama
Número de Condición C :

                                     ∣X∗f '  X ∣
                                  C=
                                       ∣f  X ∣
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   49

---

<!-- Page 50 -->

Introducción a FORTRAN

       FORTRAN es un lenguaje de programación de alto
       nivel de propósito general, procedural e imperativo,
       que está especialmente adaptado para el cálculo
       numérico y la computación científica.

       Su nombre hace referencia al Mathematical Formula
       Translating System, desarrollado originalmente por
       IBM en 1957 para el equipo IBM 704. Siendo
       ampliamente utilizado desde entonces, en aplicaciones
       científicas y de Ingeniería.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   50

---

<!-- Page 51 -->

¿ Por qué usar FORTRAN ?
 A diferencia de una aplicación como MATLAB™, MATHCAD™,
MATHEMATICA™, etc., un lenguaje de programación como
FORTRAN no depende de un único fabricante, sino que existen
muchas versiones disponibles.

 Posee una sintaxis muy similar a otros lenguajes conocidos como
PASCAL o C, pero está especialmente diseñado para realizar
cálculos numéricos intensivos con gran precisión.

  Existe una amplia variedad de bibliotecas de funciones que
resuelven diversas problemáticas de Ingeniería.

 Está disponible en diversas plataformas (Sistemas Operativos), y se
puede usar tanto en computadoras de escritorio como en mainframes
con procesamiento paralelo.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   51

---

<!-- Page 52 -->

Otras ventajas . . .
  Maneja en forma transparente los datos complejos. Es decir, todas
las operaciones y funciones con números complejos son manejadas
por el lenguaje sin necesidad de utilizar bibliotecas externas de
funciones.

  Posee una forma muy eficiente para almacenar vectores, matrices y
tensores, así como una sintaxis muy sencilla para operar con este
tipo de datos.

 Puede utilizarse un formato de alta precisión para números reales
con longitudes de palabra de hasta 128 bytes. Lo que permite operar
con valores extremadamente grandes o extremadamente pequeños.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   52

---

<!-- Page 53 -->

Tipos intrínsecos de datos en FORTRAN

                 INTEGER
                 REAL
                 COMPLEX
                 LOGICAL
                 CHARACTER
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   53

---

<!-- Page 54 -->

Operadores Intrínsecos
     Los operadores intrínsecos se utilizan para operar
     sobre los tipos de datos intrínsecos.


     ARITMETICOS:

          +                  -    *                      /                **
      SUMA RESTA PRODUCTO DIVISIÓN POTENCIA

     RELACIONALES:
                    .EQ. .NE. .GT. .GE. .LT. .LE.
                     ==   /=    >    >= < <=
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020        54

---

<!-- Page 55 -->

Tipo de dato COMPLEX

  El tipo de datos COMPLEX se utiliza para almacenar
  números complejos.
  El mismo consiste en un par ordenado de números
  reales.
  FORTRAN está preparado para realizar operaciones
  complejas con este tipo de datos en forma totalmente
  transparente para el programador.                      (Veamos un Ejemplo)

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020        55

---

<!-- Page 56 -->

Operaciones con COMPLEX
          "PARTE REAL DE (a) = "                   REAL(a)
          "CONJUGADO DE (a) = "                    CONJG(a)
          "a + b = "              a+b
          "a - b = "              a-b
          "a / b = "              a/b
          "a^b = "                a**b
          "SENO DE (b) = "               SIN(b)
          "RAIZ CUADRADA DE (b) = "                      SQRT(b)
          "SENO HIPERBOLICO DE (a) = "                        SINH(a)
          "ARCO TANGENTE HIPERBOLICA DE (a) = " ATANH(a)
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   56

---

<!-- Page 57 -->

Preguntas . . .




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   57

---

<!-- Page 58 -->

Análisis Numérico para Ingeniería

        Clase Nro. 2




                                                       “The best way to predict
                                                       the future is to invent it.”

                                                                          Alan Kay



Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020               1

---

<!-- Page 59 -->

Temas a tratar en esta clase :

              Estructuras de Control en FORTRAN
              Arreglos (Arrays) en FORTRAN
              Operaciones con Arreglos (Arrays)
              Lectura y Grabación de Archivos
              Subrutinas y Funciones
              Utilización de Librerías
              Visualización de Datos con GNUPLOT

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 60 -->

Estructura básica de un programa

         [ PROGRAM nombre del programa ]

         [ sección de especificación]

         [ sección ejecutable]

         [ sección de sub-programas internos]

         END [PROGRAM [ nombre de programa ] ]

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   3

---

<!-- Page 61 -->

IF
       Ejemplo:




                                  IF (a < b ) THEN
                                   aux = a
                                   a=b
                                   b = aux
                                  END IF
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   4

---

<!-- Page 62 -->

IF THEN
       Ejemplo:




                                  IF (leftCornerX < 0) THEN
                                   leftCornerX = 0
                                  ELSE
                                   aux = leftCornerX
                                   leftCornerX = rightCornerX
                                   rightCornerX = aux
                                  END IF
Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020   5

---

<!-- Page 63 -->

IF ELSE IF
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

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   6

---

<!-- Page 64 -->

SELECT CASE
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

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   7

---

<!-- Page 65 -->

DO

Ejemplo:




  DO fila=1, maxFilas, 2
    DO col=1, maxCols, 3
       matriz(fila, col) = fila+2*col
    END DO
  END DO

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   8

---

<!-- Page 66 -->

DO WHILE

Ejemplo:




           DO WHILE (sigue /= 'n')
             WRITE (*, 'Desea continuar ?')
             READ(*,''), sigue
           END DO


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   9

---

<!-- Page 67 -->

Sugerencias de Programación
          Comenzar creando un proyecto para cada programa.
          Así cada programa poseerá su propia carpeta.
          Colocar los módulos relacionados con el programa en dicha carpeta.
          Incluir en la misma carpeta los archivos de datos y los scripts para
          graficar con el GNUPLOT.
          Para ganar tiempo mientras prueban un programa o en un parcial,
          escriban el conjunto de datos (si no son muchos) dentro del mismo
          programa.
          Si los datos son muchos, grábenlos en un archivo de texto y leanlos
          desde allí. Las rutinas de ingreso de datos y validación son muy
          lindas pero no hacer perder mucho tiempo, si el conjunto de datos
          debe reingresarse muchas veces.
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020       10

---

<!-- Page 68 -->

Al programar apliquen
                                  LA METODOLOGÍA




Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   11

---

<!-- Page 69 -->

KISS
                                  Keep
                                  It
                                  Simple &
                                  Short
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   12

---

<!-- Page 70 -->

Arreglos
         Los arreglos (Arrays) se utilizan para almacenar
         un conjunto de variables del mismo tipo.

         El espacio de memoria para almacenar los
         arreglos ESTATICOS es fijo y se reserva en
         tiempo de compilación.

         FORTRAN permite la utilización de arreglos
         DINÁMICOS. Esto permite optimizar recursos y
         reservar sólo la cantidad de memoria necesaria en
         cada momento.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   14

---

<!-- Page 71 -->

Arreglos Estáticos
       El número de dimensiones de un arreglo es
       denominado rango (rank) y el número total de
       elementos es el tamaño (size) del arreglo.

       La forma (shape) de un arreglo está determinada
       por su rango y la extensión de cada dimensión.


                        REAL matriz (10, 3, 2)
                        REAL arreglo (0:9, -1:1, 4:5)
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   15

---

<!-- Page 72 -->

Arreglos Dinámicos
   REAL(8), ALLOCATABLE :: A(:,:), B(:)                 Los Arreglos Dinámicos
   INTEGER i, j, n
                                                        se especifican como
                                                        ALLOCATABLE.
     READ (*,*), n
     ALLOCATE(A(n, n), B(n))                            El espacio de memoria
   DO i=1, n                                            se reserva en tiempo de
       B(i) = LOG(REAL(i))
                                                        ejecución por medio de
                                                        la instrucción
       DO j=1, n
                                                        ALLOCATE.
         A(i,j) = SQRT(REAL(i+j))
       END DO                                           Dicho espacio se libera
   END DO
                                                        por medio de la
                                                        instrucción
   DEALLOCATE (A, B)
                                                        DEALLOCATE.
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020    16

---

<!-- Page 73 -->

Asignación de Valores
      Para referenciar a un arreglo se utiliza el nombre
      declarado en su definición.
      La asignación de un valor a dicho nombre significa
      que se asignará dicho valor a todos sus elementos.


                            REAL A( 1 0 ), B( 1 0 ), C( 1 0 )

                            A = 3.0
                            B = SQRT(A)
                            C=A+B

Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   17

---

<!-- Page 74 -->

Operaciones con Arreglos
  Es posible realizar ciertas operaciones sobre los
  elementos de un arreglo.
  Por ejemplo:

                    REAL A ( 3,3 ), B( 3,3 ), C( 3,3)

                    A =2.7
                    B = 4.2
                    C=A+B
                    C=A-B                Tener en cuenta que estas
                                         operaciones se realizan
                    C=A*B                sólo elemento a elemento.
                    C=A/B
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   18

---

<!-- Page 75 -->

Referencias a un elemento
      Los elementos de un arreglo se referencian por
      medio de subíndices.

      Los valores de estos subíndices pueden ser
      constantes, variables ó expresiones.

                       REAL A ( 3,3 ), B( 3,3 ), C( 89 ), R

                       B(2, 2) = 4.5
                       R = 7.1
                       C( INT(R)*2 + 1 ) = 2.7
                       A(1, 2) = B( INT( C(15) ), INT(SQRT(R)))
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020   19

---

<!-- Page 76 -->

Como referenciar varios elementos
       FORTRAN permite referenciar                                     conjuntos   de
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
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020       20

---

<!-- Page 77 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   21

---

<!-- Page 78 -->

OPEN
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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   22

---

<!-- Page 79 -->

UNIT (OPEN)
  OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
  [, DELIM=delim] [, ERR=err] [, FILE=archivo]
  [, STATUS=estado] )


   UNIT es el número de unidad que especifica el dispositivo
   lógico asociado (conectado) a un archivo externo físico
   (existente en un medio externo). Este especificador es un
   número entero no negativo.

   Utilizar un * en las operaciones de lectura y/o grabación
   significa que se harán sobre los dispositivos estándar de
   entrada-salida, es decir, el teclado ó la pantalla.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   23

---

<!-- Page 80 -->

ACCESS (OPEN)
   OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
   [, DELIM=delim] [, ERR=err] [, FILE=archivo]
   [, STATUS=estado] )



Es posible acceder a los archivos en forma secuencial,
directa ó en una modalidad que permite agregar datos
al final del mismo, esto se especifica por medio del
parámetro ACCESS y sus posibles valores son :

SEQUENTIAL, DIRECT y APPEND.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   24

---

<!-- Page 81 -->

ACTION (OPEN)

 OPEN ( [UNIT=] unidad [, ACCESS=acceso] [, ACTION=accion]
 [, DELIM=delim] [, ERR=err] [, FILE=archivo]
 [, STATUS=estado] )




 Un archivo puede utilizarse para lectura, grabación ó
 para lectura-grabación, esto se especifica por medio
 del parámetro ACTION, siendo sus posibles valores:

 READ, WRITE ó READWRITE.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   25

---

<!-- Page 82 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   26

---

<!-- Page 83 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   27

---

<!-- Page 84 -->

WRITE

          WRITE ( [UNIT=] unidad [, FMT=] fmt]
          [, ERR=err]) lista de salida


      La     instrucción    WRITE      permite     la
      especificación de formato para los datos. Esto
      permite generar archivos de datos con formatos
      standard para que puedan ser leídos por otros
      programas, como por ejemplo, GNUPLOT.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   28

---

<!-- Page 85 -->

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
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   29

---

<!-- Page 86 -->

READ

       READ ( [UNIT=] unidad [, FMT=] fmt]
       [, ERR=err][, END=endLabel]) lista de entrada


        Cuando se leen datos desde un archivo es necesario
        que el formato sea el adecuado.


        Una práctica común, es utilizar el mismo formato
        con el que fueron grabados.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   30

---

<!-- Page 87 -->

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
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   31

---

<!-- Page 88 -->

CLOSE

          CLOSE( [UNIT=]unidad [, STATUS =stat]
               [,ERR=errLabel][, IOSTAT=var] )

       Siempre es conveniente cerrar un archivo, al
       finalizar su uso, ya que esto libera recursos del
       sistema.


       Para conservar los datos del archivo se utiliza el
       especificador STATUS=”KEEP”.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 89 -->

Especificación de Formato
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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   33

---

<!-- Page 90 -->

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


Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020   34

---

<!-- Page 91 -->

Procedimientos en FORTRAN
  Cuando en FORTRAN hablamos de procedimientos en
  forma genérica, nos estamos refiriendo tanto a subrutinas
  como a funciones. En este contexto, podemos diferenciar
  cuatro tipos de procedimientos:


                                  EXTERNOS
                                  INTERNOS
                                  INTRÍNSECOS
                                  MÓDULOS

Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020   37

---

<!-- Page 92 -->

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

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   38

---

<!-- Page 93 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   39

---

<!-- Page 94 -->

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

Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   40

---

<!-- Page 95 -->

Módulos

       Es posible agrupar Subrutinas y Funciones relacionadas,
       definiéndolas dentro de un módulo.


       El código se situará luego de la sentencia MODULE y
       dentro de sentencias CONTAINS y END.


       Cualquier programa que desee acceder a los
       procedimientos públicos definidos en el módulo deberá
       incluir la sentencia USE con el nombre del módulo
       correspondiente.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   41

---

<!-- Page 96 -->

Subrutinas
       SUBROUTINE nombresub [( [ lista de argumentos] )]
         [sentencias de declaración]
         [sentencias ejecutables]
       END [SUBROUTINE [nombresub]]

       Para invocar a una subrutina se utiliza la sentencia
       CALL.

       Una subrutina no devuelve directamente un valor.

       Cuando es invocada, una subrutina ejecuta el conjunto
       de acciones definido por sus sentencias ejecutables.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   42

---

<!-- Page 97 -->

Subrutinas
        Ejemplo:
            SUBROUTINE Intercambio(a,b)
            ! Declaracion de argumentos
            REAL a,b

            ! Declaracion de variables auxiliares
            REAL aux

            ! Cuerpo de la subrutina
              aux=a
              a=b
              b=aux

            END SUBROUTINE Intercambio
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   43

---

<!-- Page 98 -->

Subrutinas
      Ejemplo de Invocación:
            PROGRAM MUESTRA
            INTEGER, PARAMETER:: n=3

              CALL sub_A(n)       ! llamada a la subrutina
              PRINT *, n

            CONTAINS

            SUBROUTINE sub_A(a)
            INTEGER a
               ...
            END SUBROUTINE

            END PROGRAM
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   44

---

<!-- Page 99 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   45

---

<!-- Page 100 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   46

---

<!-- Page 101 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   47

---

<!-- Page 102 -->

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

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   48

---

<!-- Page 103 -->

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
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   49

---

<!-- Page 104 -->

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
       matriz(i,i) = 1                                                 Sique en la
    ENDDO                                                            próxima página
    END SUBROUTINE creaMatrizIdentidad
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020               51

---

<!-- Page 105 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   52

---

<!-- Page 106 -->

Módulos (III)
      Declaración de módulos en Programa Principal:

            PROGRAM matrices

            !Modulos utilizados
            USE matrixFunctions

            IMPLICIT NONE

            ! Codigo del Programa principal
            ...
            END PROGRAM

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   53

---

<!-- Page 107 -->

Bibliotecas de código (Libraries)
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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   54

---

<!-- Page 108 -->

Biblioteca LAPACK
  Linear Algebra PACKage




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   55

---

<!-- Page 109 -->

Biblioteca LAPACK
  Linear Algebra PACKage




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   56

---

<!-- Page 110 -->

Subrutina DGTSV ( LAPACK )
    La subrutina DGTSV resuelve un sistema de
    Ecuaciones Lineales Tri-Diagonal




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   57

---

<!-- Page 111 -->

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

               CONTAINS                                                      Sique en la
             ! Sigue en la próxima transparencia                           próxima página
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020               58

---

<!-- Page 112 -->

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

Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   59

---

<!-- Page 113 -->

Invocación a programas externos

    Para invocar a un programa externo, se utiliza
    la subrutina intrínseca SYSTEM.
    Por ejemplo:


    CALL SYSTEM ("clear")


    Invoca al programa ”clear” del Sistema
    Operativo para borrar la pantalla.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   60

---

<!-- Page 114 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   61

---

<!-- Page 115 -->

Ejemplo de Script (I)

 set autoscale                     # escala los ejes automaticamente
 unset log                         # quita la escala logaritmica
 unset label                       # quita los titulos anteriores
 set xtic auto                     # establece las divisiones del eje x
 set ytic auto                     # establece las divisiones del eje y

 set title "Valores de la Función"
 set xlabel "x"
 set ylabel "f(x)"

 plot "misDatos.dat" using 1:2 title 'Seno(x)' with lines



Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   62

---

<!-- Page 116 -->

Invocar GNUPLOT desde FORTRAN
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

       CLOSE (2, STATUS='KEEP')

      CALL SYSTEM(" gnuplot -persist 'prueba.p' ")
      READ(*,*)
    END
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020   63

---

<!-- Page 117 -->

Ejemplo prueba.p

   set autoscale                     # escala los ejes automaticamente
   unset log                         # quita la escala logaritmica
   unset label                       # quita los titulos anteriores
   set xtic auto                     # establece las divisiones del eje x
   set ytic auto                     # establece las divisiones del eje y

   set title "Grafico de dos Funciones"
   set xlabel "x"
   set ylabel "f(x)"

   plot "prueba.dat" using 1:2 title 'Seno(x)' with lines,\
        "prueba.dat" using 1:3 title 'Coseno(x)' with lines


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020     64

---

<!-- Page 118 -->

Gráfico obtenido




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   65

---

<!-- Page 119 -->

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


Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020        66

---

<!-- Page 120 -->

Gráfico combinando diferentes archivos
       plot "curva1.dat" using 1:2 title 'trazador_1' with lines lw 2,\
          "puntos1.dat" using 1:2 title '' with points ls 2 lw 3 pt 7,\
          "curva2.dat" using 1:2 title 'trazador_2' with lines lw 2, \
          "puntos2.dat" using 1:2 title '' with points ls 2 lw 3 pt 7, \
          "curva3.dat" using 1:2 title 'trazador_3' with lines ls 4 lw 2, \
          "puntos3.dat" using 1:2 title 'datos' with points ls 2 lw 3 pt 7




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   67

---

<!-- Page 121 -->

Grafico de Errores con Gnuplot




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   68

---

<!-- Page 122 -->

Graficos 3D con Gnuplot




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   69

---

<!-- Page 123 -->

CUESTIONES PARA INVESTIGAR . . .

       ¿ Puede una función FORTRAN retornar más de un
       valor ? ¿ De qué forma ?

       ¿ Puede pasarse el nombre de un procedimiento como
       un parámetro de otro procedimiento ?

       ¿ Qué función GNUPLOT realiza un gráfico 3D a partir
       de un conjunto de puntos almacenados en un archivo ?

       ¿ Cómo deben estar grabados los datos en dicho
       archivo para que GNUPLOT pueda graficarlo
       adecuadamente ?

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   71

---

<!-- Page 124 -->

Preguntas . . .




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   72

---

<!-- Page 125 -->

Análisis Numérico para Ingeniería

        Clase Nro. 3




                                                       “No llega antes el que va
                                                       más rápido, sino el que
                                                       sabe a donde va.”

                                                                          Séneca


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020            1

---

<!-- Page 126 -->

Temas a tratar en esta clase :

              Introducción
              Problemas de Valores Iniciales
              Método de la Serie de Taylor
              Método de Euler Simple
              Método de Euler Modificado
              Método de Runge-Kutta 4to.Orden
              Métodos de Runge-Kutta de Orden superior

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 127 -->

Cuál es el problema a resolver ?
Hallar los valores de una determinada función y(x)
desconocida.

 Datos:
    Se sabe que la derivada de
    una función desconocida                    y                          y(x) = ?
    está representada por una                           P(x,y)

    determinada expresión.
                                                   1
    Sólo se conoce el valor de
    dicha función desconocida
    y(x), en un punto                                                                x
    determinado.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020                  3

---

<!-- Page 128 -->

Ejemplo:

 Datos del Problema:
      Ecuación Diferencial
                                  1
         dy ( x)                  3                                           y(x) = ?
                 =x∗ y                              y
          dx
                                                            P(x,y)



           Valores Iniciales                            1



         x 0=1
         y 0= y (x 0 )=1                                                                 x




Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020               4

---

<!-- Page 129 -->

Ecuación Diferencial Ordinaria
     Una ecuación diferencial ordinaria, es una ecuación que contiene
     derivadas con respecto a una sola variable independiente.

     Muchos problemas de Ingeniería se modelan con Ecuaciones
     Diferenciales Ordinarias (EDO), por lo que es de gran importancia
     hallar su solución.

     Solución Analítica: Algunos de los métodos generales de resolución
     de ecuaciones diferenciales ordinarias lineales que permiten encontrar
     soluciones analíticas utilizan separación de variables, Series de
     Taylor, etc.

     Solución Numérica: Algunos de los métodos para resolver
     numéricamente ecuaciones diferenciales, son los métodos de Runge-
     Kutta, los métodos multipaso y los métodos de extrapolación.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   5

---

<!-- Page 130 -->

Ecuaciones Diferenciales Ordinarias
   Las EDOs son ecuaciones diferenciales en las cuales, todas
 las variables dependientes son funciones de una sola variable
 independiente.


  Una EDO de orden n explícita, donde n es el orden de la
 máxima derivada, con variable independiente x es:

                                   n                                 n−1
                                  d y              dy  d y
                                     n
                                       =f  x , y , ,, n−1 
                                  dx               dx  dx

  Una EDO de orden n puede transformarse en un sistema de
 ecuaciones de primer orden.
Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   6

---

<!-- Page 131 -->

Solución Numérica de EDOs
       La solución numérica se utiliza cuando no es posible
       o es extremadamente difícil obtener la integral de
       f(x,y).


       Encontrar la solución numérica de una ecuación
       diferencial implica encontrar un conjunto de
       valores funcionales.


       Cuando se halla la solución numérica, NO se obtiene
        una expresión funcional de la forma y = f(x), sino
       un conjunto de valores numéricos.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   7

---

<!-- Page 132 -->

Gráfico de una Solución Numérica




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   8

---

<!-- Page 133 -->

Método de la Serie de Taylor
  Si bien no puede considerarse estrictamente como un método
  numérico, constituye la base del desarrollo de muchos métodos
  numéricos de resolución de EDO PVI, como los denominados
  métodos de RUNGE-KUTTA.

                                                  y ' ' ( x 0 )( x−x 0 )2 y ' ' ' ( x 0 )( x−x 0 )3
        y ( x )= y ( x 0 )+ y ' ( x 0 )( x−x 0 )+                        +                          +⋯
                                                              2!                       3!



   Y si definimos h = (x – x0), nos queda:

                                                  y ' ' x 0 h2 y ' ' '  x 0 h 3
                 y x = y  x 0  y '  x 0 h                                  ⋯
                                                        2!              3!

Mg.Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2020                     9

---

<!-- Page 134 -->

Método de la Serie de Taylor
                                                  y ' ' ( x 0 )( x−x 0 )2 y ' ' ' ( x 0 )( x−x 0 )3
        y ( x )= y ( x 0 )+ y ' ( x 0 )( x−x 0 )+                        +                          +⋯
                                                              2!                       3!


  Ejemplo:
                                               y ' =x y             ⇒ y '  x 0 =01=1
       y '=x + y                               y ' ' =1 y '         ⇒ y ' '  x 0 =11=2
       y (0)=1 ⇒ x 0 =0                        y ' ' '=0 y ' '      ⇒ y ' ' '  x 0 =02=2
                                                      ⋯              ⋯               ⋯


                  2( x−0)2 2(x−0)3 2(x−0)4                2 x
                                                              3
                                                                x
                                                                  4
y ( x)=1+1( x−0)+         +       +        + ERROR=1+ x +x + + + ERROR
                      2!      3!      4!                    3 12

Mg.Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2020                     10

---

<!-- Page 135 -->

Gráfico de la Solución obtenida




                                                 2 x 3 x 4 x5
                                  y ( x)=1+ x + x + + +
                                                   3 12 60

                                                                                  2   x3
                                                                    y ( x)=1+ x + x +
                                                                                      3


                                                        y (x)=1+ x




Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020                  11

---

<!-- Page 136 -->

Error en la Serie de Taylor
   Tomando como base el desarrollo de Taylor:

                                                    y ' ' ( x 0 )( x−x 0 )2 y ' ' ' ( x 0 )( x−x 0 )3
         y ( x )= y ( x 0 )+ y ' ( x 0 )( x− x 0 )+                        +                          +⋯
                                                                2!                       3!


    Si en el caso del ejemplo anterior, tomamos sólo 5 términos:
                                                           3      4
                                                h h 2
                                  y x =1hh   ERROR
                                                3 12

    Por lo tanto, podemos expresar el error como:

                      yV   x−x 0 5 y V  h5
               ERROR=                    =                                  para 0h
                              5!               5!
Mg.Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2020                       12

---

<!-- Page 137 -->

Error de la Serie de Taylor
 En forma general, tomando hasta el término de hn de la serie:

                               n1              n1
                          y             x−x 0          y n1 hn1
        ERROR=                                            =                             para 0h
                                        n1!                     n1!


     El error disminuye al reducir el h.
     Sin embargo, no es posible calcular y(n+1)(ξ) pues se desconoce el
     valor de ξ y no siempre es posible acotar la derivada en el intervalo
     [0,h], pues sólo se conoce su valor en x0.
     La serie de Taylor puede truncarse cuando los términos restantes no
     poseen cifras significativas con respecto a la precisión establecida,
     pues no contribuyen al valor final.
Mg.Ing. Francisco A. Lizarralde                       Facultad de Ingeniería - UNMDP - 2020          13

---

<!-- Page 138 -->

Ejemplo de la Serie de Taylor
    Ecuación Diferencial                                              Solución Exacta
                        1
           y ' =x⋅y     3
                                                                               x 2 2 32
                                                                           y=       
           y (1)=1 ⇒ x 0 =1                                                       3

                        x         Taylor (5 T)   Exacto                    Error
                       1,00                  1            1             0,0000000000
                       1,10           1,10682 1,1068166063             -0,0000033937
                       1,20        1,22787394 1,2278795936              0,0000056536
                       1,50           1,68618 1,6861706012             -0,0000093988
                       2,00           2,82846 2,8284271247             -0,0000328753
                       2,50           4,56042 4,5603590867             -0,0000609133
                       3,00           7,02123 7,0211321235             -0,0000978765
                       4,00           14,6971 14,6969384567            -0,0001615433
                       5,00          27,00022            27            -0,0002200000
Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020          14

---

<!-- Page 139 -->

Métodos Numéricos para resolver EDO

       Métodos Unipaso:
             Euler Simple y Modificado
             Métodos de Runge-Kutta


       Métodos Multipaso:                  (no los analizaremos en este curso)

             Métodos explícitos (Adams-Bashfort)
             Métodos implícitos (Adams-Moulton)


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020      15

---

<!-- Page 140 -->

Método de Euler Simple
   Se obtiene a partir de los dos primeros términos de la Serie de Taylor


                                                     y ' ' h2
                 y x 0 h= y  x 0  y ' x 0 h                      x 0  x 0h
                                                          2!


       Es un método sencillo.                                            ERROR LOCAL

       Es necesario utilizar un valor pequeño de h para
       lograr cierta exactitud. Error local O(h2).

       El error global aumenta a medida que nos
       alejamos del valor inicial.
Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020          16

---

<!-- Page 141 -->

Leonhard Paul Euler
           Nació el 15 de abril de 1707
           en Basilea, Suiza.
           Realizó importantes
           descubrimientos en áreas
           tan diversas como el cálculo
           o la teoría de grafos.
           Falleció el 18 de septiembre
           de 1783 en San Petesburgo,
           Rusia.
           En 2002 nombraron a un
           asteroide con su nombre,
           en su honor.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   17

---

<!-- Page 142 -->

Representación gráfica
                                                         x n+1=x n +h
   Esquema Iterativo                                     y n+1= y n +h∗ y ' ( x n , y n )

   Se utiliza la
   pendiente que                    y1
   pasa por el                                                                      ERROR
   extremo                                                                          LOCAL
   izquierdo del                  y(x1)

   intervalo:                       y0
   y'n=f(xn,yn)
   para
   determinar el
   incremento de                                x0            h            x1
   la función.
Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020             18

---

<!-- Page 143 -->

Implementación con vectores (I)
  La implementación con vectores nos permite trabajar en
  una forma más compacta, simplificando su programación.

       x n1 =x n h
       y n1= y nh∗ y '  x n , y n                                          v n1=v nh⋅v ' v n 




                       v=          x       y                   Vector de variables
                                  v(0)    v(1)


                      vp =         1       y'                  Vector de derivadas
                                  vp(0)   vp(1)


Mg.Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2020                 19

---

<!-- Page 144 -->

Implementación con vectores (II)

                v n+ 1=v n +h⋅v ' (v n )                                   v=vh⋅vp


                  Vector de variables                                       Vector de derivadas



    v=           x          y                                  vp =        1            y'
                v(0)       v(1)                                           vp(0)     vp(1)




    v=           x          y     +         h         h*y'       =       x+h y+h*y'
                v(0)       v(1)            vp(0)      vp(1)               v(0)      v(1)



Mg.Ing. Francisco A. Lizarralde                 Facultad de Ingeniería - UNMDP - 2020         20

---

<!-- Page 145 -->

Definición de la Función Derivada
     MODULE derivada

     ! Cantidad de Ecuaciones
     INTEGER, PARAMETER :: cant_ec = 1
                                                                      Ejemplo de
     CONTAINS                                                       implementación
     FUNCTION v_prima(v)                                             con la función:
     ! Definición de la Ecuacion Diferencial
     REAL(8), DIMENSION(0:cant_ec) :: v, v_prima
                                                                                           1
       v_prima(0) = 1.0                                                                    3
       v_prima(1) = v(0)*v(1)**(1/3.)                                  v '  x , y =x⋅y
     END FUNCTION v_prima

     END MODULE
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020              21

---

<!-- Page 146 -->

Euler Simple (Implementación)
                SUBROUTINE EulerSimple(vi, cant_ec, max_iter, h)
                !Metodo de Euler Simple
                INTEGER, INTENT(IN) :: cant_ec, max_iter
                REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
                REAL(8), INTENT(IN) :: h
                INTEGER iter
                REAL(8), DIMENSION(0:cant_ec) :: v

                  WRITE (*, '(I5, 2F10.6)') 0, vi

                  v = vi
                  DO iter = 1, max_iter
                     v = v + h*v_prima(v)
                     WRITE (*, '(I5, 2F10.6)') iter, v
                  END DO

                END SUBROUTINE EulerSimple

Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   22

---

<!-- Page 147 -->

Influencia del valor de h
     La exactitud de la solución numérica
     aumenta a medida que el paso h disminuye.
                       x          h=0,1 h=0,05 h=0,01 S.Exacta
                       1           1,00  1,00   1,00     1,00
                       2           2,72  2,78   2,82     2,83
                       3           6,71  6,87   6,99     7,02
                       4          14,08 14,39 14,63     14,70
                       5          25,96 26,48 26,89     27,00

      Los métodos basados en la fórmula de Taylor usan una técnica
      que consiste en dividir por 2 el paso h (h = h/2) y comparar ambas
      soluciones obtenidas.

Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   23

---

<!-- Page 148 -->

Solución obtenida por Euler con h= 0.1



                                                                               E = 1.04




                                                                            ERROR
                                                                          ACUMULADO




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020               24

---

<!-- Page 149 -->

Solución obtenida por Euler con h= 0.05



                                                                               E = 0.52




                                                                            ERROR
                                                                          ACUMULADO




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020               25

---

<!-- Page 150 -->

Método de Euler Modificado
       Se obtiene a partir de los tres primeros términos de la
       Serie de Taylor.

                                  yn' '
                                  2       3 y n ' ' ' 
           y n1= y nh⋅y ' nh ⋅       h ⋅                            x n  x nh
                                   2!            3!


                                                                         ERROR LOCAL
        Sustituimos la derivada segunda por
        su aproximación en diferencias.

                                               y ' n1− y ' n
                                      y n ' '≈
                                                     h

Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020       26

---

<!-- Page 151 -->

Error Local para Euler Modificado
   Por lo tanto, nos queda la expresión:

                                        h2  y ' n1 − y ' n 
                   y n1= y nh∗ y ' n  ∗                     Oh 3 
                                        2!         h

   Simplificando:
                                           y ' n1 − y ' n 
                  y n1= y nh∗ y ' n h∗                     Oh 3 
                                                  2

                                                                              ERROR LOCAL
   Finalmente obtenemos:
                                         y ' n1 y ' n                      El error local es
                          y n1= y nh∗                    O h3             del orden de h3
                                                2
Mg.Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2020                 27

---

<!-- Page 152 -->

Método de Euler Modificado                                                    (Heun)
    Se obtiene una mejora en la exactitud con respecto de Euler
    Simple, considerando en el cálculo, el promedio de dos
    derivadas, en lugar de considerar una sola.


                 ̃y n+1= y n +h⋅y ' ( x n , y n )

                               ( y ' ( x n , y n)+ y ' ( x n+1 , ̃y n+1 ))
                 y n+1= y n +h⋅
                                                   2

     La derivada en el extremo derecho del intervalo se calcula en
     función del valor estimado de yn+1. Este valor se estima por
     medio del método de Euler Simple.
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020        28

---

<!-- Page 153 -->

Representación gráfica
                                          y n1= y nh⋅y '  x n , y n 
  Esquema Iterativo                                      y '  x n , y n  y '  x n1 , y n1 
                                          y n1= y nh⋅
                                                                             2


  Se utiliza el
  promedio de las
                                    y1
  pendientes que                                                                          ERROR
                                  y(x1)                                                   LOCAL
  pasan por ambos
  extremos del                      y0
  intervalo para
  determinar el
  incremento de la                                                         x1
  función.                                        x0            h

Mg.Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2020                     29

---

<!-- Page 154 -->

Solución obtenida por Euler Modificado con h = 0.1




                                                                               E = 0.0077




                                                                            ERROR
                                                                          ACUMULADO




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020                30

---

<!-- Page 155 -->

Euler Modificado (Implementación)
               SUBROUTINE EulerModificado(vi, cant_ec, max_iter, h)
               !Metodo de Euler Modificado
               INTEGER, INTENT(IN) :: cant_ec, max_iter
               REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
               REAL(8), INTENT(IN) :: h
               INTEGER iter
               REAL(8), DIMENSION(0:cant_ec) :: v, vp

                 WRITE (*, '(I5, 2F10.6)') 0, vi
                 v = vi
                 DO iter = 1, max_iter
                    vp = v_prima(v)
                    v = v + h*(vp + v_prima(v + h*vp))/2.0
                    WRITE (*, '(I5, 2F10.6)') iter, v
                 END DO

               END SUBROUTINE EulerModificado
Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   31

---

<!-- Page 156 -->

Error Local y Global

      Error Local
            Es el error que se produce en cada paso. Por lo
            tanto se considera que el valor previo es un valor
            exacto.


      Error Global
            Es el error acumulado en n pasos. En este caso
            se trata de la diferencia entre el valor calculado
            luego de n pasos y el valor exacto.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 157 -->

Orden de un Método Numérico
       Tomemos como ejemplo al Método de Euler Simple

                                                                                 2
                                                            y ' ' h
                    y x n h = y x n   y '  x n ⋅h 
                                                                 2!

                     y(xn+1)               yn+1                         Error de
                                                                     truncamiento
                                                                      en un paso
       Si un método tiene un error de truncamiento por paso de la forma
       en+1(h) = C . h(n+1) . y(n+1)(ξi) se puede demostrar que su error de
       truncamiento acumulado En(h) = y(xn) – yn es igual a:
                                   En(h) = C . hn . y(n+1)(ξi).


       Por lo tanto, diremos que un método numérico es de orden n si su
       error de truncamiento acumulado En(h) es O(hn).
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020       33

---

<!-- Page 158 -->

Métodos más eficientes

       Runge y Kutta desarrollaron un conjunto de
       métodos de resolución de ecuaciones diferenciales
       ordinarias, que mejoran notablemente su eficiencia.


       Uno de los más utilizados es el método de Runge-
       Kutta de 4to. Orden.


       Posteriormente se desarrollaron métodos de mayor
       orden, que incluyen la estimación del error
       producido en cada paso.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   34

---

<!-- Page 159 -->

Carl David Tolmé Runge
        Nació el 30 de agosto de
        1856 en Bremen, Alemania.
        En 1901 desarrolló, en
        colaboración con Martin
        Wilhelm Kutta, un método
        para resolver ecuaciones
        diferenciales ordinarias.
        Falleció el 3 de enero de
        1927      en    Göttingem,
        Alemania.
        Un cráter en la luna lleva su
        nombre.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   35

---

<!-- Page 160 -->

Martin Wilhelm Kutta
        Nació el 3 de noviembre de
        1867 en Pitschen, Alemania.
        En 1901 desarrolló, en
        colaboración con Karl Runge,
        un método para resolver
        ecuaciones diferenciales
        ordinarias.
        Falleció el 25 de diciembre de
        1944 en Fürstenfeldbruck,
        Alemania.
        Fue profesor de la universidad
        de Stuttgart desde 1911 hasta
        su retiro en 1935.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   36

---

<!-- Page 161 -->

Métodos de Runge-Kutta (2do. Orden)
     Escribimos el incremento de y como un promedio ponderado de dos
     estimaciones de Δy, a las que denominamos K1 y K2.


                                  y n+1= y n +a⋅K 1 +b⋅K 2                          [1]


      Siendo:

                              K 1=h⋅f ( x n , y n )
                                                                                    [2]
                              K 2=h⋅f (x n +α⋅h , y n +β⋅K 1 )

     El problema consiste en encontrar un esquema para determinar los
     valores de a, b, α y y y β.
Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020         37

---

<!-- Page 162 -->

Métodos de Runge-Kutta (2do. Orden)
                                                  h2∗f '  x n , y n 
                     y n1= y nh∗f x n , y n                       ⋯             [3]
                                                        2!


     Sabiendo que:

                                    df            dy
                          f' =         ≈ f x+ f y    = f x+ f y f
                                    dx            dx



                                                    h2
                                  y n1= y nh∗f n  f x f y f n                   [4]
                                                    2

Mg.Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020         38

---

<!-- Page 163 -->

Métodos de Runge-Kutta (2do. Orden)
  Si sustituimos las definiciones de K1 y K2 obtenemos:

      y n+1= y n +a⋅h⋅f ( x n , y n )+b⋅h⋅f (x n +α⋅h ; y n +h⋅β⋅f ( x n , y n ))   [5]

  Expandiendo el último término en Serie de Taylor y conservando sólo
  los términos de la 1ra. derivada, nos queda:

             f  x n⋅h ; y n h⋅⋅f  x n , y n ≈f ⋅h⋅f x ⋅h⋅f y⋅f n      [6]


  Por último sustituyendo y agrupando convenientemente:

                    y n1= y na⋅h⋅f nb⋅h⋅f ⋅h⋅f x ⋅h⋅f y f n
                    y n1= y nab⋅h⋅f n h 2⋅⋅b⋅f x ⋅b⋅f y f n
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020       39

---

<!-- Page 164 -->

Métodos de Runge-Kutta (2do. Orden)

                                                       SISTEMA DE ECUACIONES
   Igualando la expresión
   anterior con la [4],                                             ab=1
                                                                         1
   obtenemos el siguiente                                           ∗b=
                                                                         2
   sistema de ecuaciones:                                                1
                                                                    ∗b=
                                                                         2


   Y como tenemos 3 ecuaciones y cuatro incógnitas,
   podemos elegir arbitrariamente uno de los valores y
   calcular los restantes.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020        40

---

<!-- Page 165 -->

Karl L. W. Heun

        Nació el 3 de abril de 1859
        en Wiesbaden, Alemania.

        En 1889 desarrolló, el
        método de resolución de
        ecuaciones diferenciales
        que lleva su nombre.

        Falleció el 10 de enero de
        1929 en Karlsruhe,
        Alemania.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   41

---

<!-- Page 166 -->

Método de Heun                                      (Euler Modificado)
  Por ejemplo, si elegimos a=1/2 obtenemos: b=1/2 y α=β=1.


   Estos valores conducen a la fórmula del método de Euler
   Modificado ó Método de Heun:


                             ̃y n+1= y n +h⋅f ( x n , y n )
                                            ( f ( x n , y n )+f ( x n+1 , ỹ n+1 ))
                              y n+1= y n +h⋅
                                                              2


 (*) Cómo la derivada en xn+1 es desconocida, se utiliza una aproximación
     en su lugar.
Mg.Ing. Francisco A. Lizarralde                  Facultad de Ingeniería - UNMDP - 2020   42

---

<!-- Page 167 -->

Euler Mejorado
  Otra variante se logra si elegimos el valor b=1 y obtenemos:
  a=0 y α=β=1/2.

  Estos valores conducen a la fórmula del método de
  Euler Mejorado:
                                                 h
                                  y   1 = y n    ∗f  x n , y n 
                                    n
                                       2
                                                 2
                                                              h
                                  y n1= y nh∗f x n  , y 1 
                                                              2     n
                                                                       2




(*) Cómo la derivada en xn+1/2 es desconocida, se utiliza una aproximación
    en su lugar.
Mg.Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020   43

---

<!-- Page 168 -->

Métodos de Runge-Kutta (4to. Orden)
     A medida que el orden del método aumenta, también
  aumenta la complejidad matemática de la deducción del
  mismo ya que deben considerarse más términos de la Serie de
  Taylor.

     Por ejemplo, si consideramos los términos hasta (h4)
  obtendremos un sistema de 11 ecuaciones y 13 incógnitas.

    De la misma forma que en el caso de 2do. Orden, si se tienen
  menos ecuaciones que incógnitas, es necesario elegir
  arbitrariamente dos valores, para poder determinar los
  valores de los coeficientes.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   44

---

<!-- Page 169 -->

Métodos de Runge-Kutta (4to. Orden)
     Por los motivos anteriormente expuestos, simplemente
     presentaremos la fórmula final de cálculo de los
     coeficientes y del próximo valor.

                                  k 1=h⋅f  x n , y n 
                                                   h       k1
                                  k 2 =h⋅f  x n  , y n  
                                                   2       2
                                                   h       k2
                                  k 3 =h⋅f  x n  , y n 
                                                   2       2
                                  k 4 =h⋅f  x n h , y n k 3 
                                                 1
                                  y n1= y n ⋅k 12⋅k 22⋅k 3 k 4 
                                                 6

Mg.Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020   45

---

<!-- Page 170 -->

Métodos de Runge-Kutta (4to. Orden)
   Orden de los Errores


       Este método tiene un Error Local del orden de (h5) y
   un Error Global del orden de (h4). Si comparamos con
   los métodos de 2do. Orden, se observa una importante
   mejora.


      De la misma forma que en el caso de 2do. Orden,
   como se tienen menos ecuaciones que incógnitas, es
   necesario elegir arbitrariamente dos valores, para poder
   determinar los valores de los coeficientes.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   46

---

<!-- Page 171 -->

Métodos de Runge-Kutta (4to. Orden)
                SUBROUTINE RungeKutta(vi, cant_ec, max_iter, h)
                !Metodo de Runge-Kutta (de 4to. Orden)
                REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
                REAL(8), INTENT(IN) :: h
                INTEGER, INTENT(IN) :: cant_ec, max_iter
                INTEGER iter
                REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4

                 WRITE (*, '(I5, 2F10.6)') 0, vi
                 v = vi
                 DO iter = 1, max_iter
                  k1 = h*v_prima(v)
                  k2 = h*v_prima(v+k1/2.0)
                  k3 = h*v_prima(v+k2/2.0)
                  k4 = h*v_prima(v+k3)
                  v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
                  WRITE (*, '(I5, 2F10.6)') iter, v
                 END DO
                END SUBROUTINE RungeKutta
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   47

---

<!-- Page 172 -->

Mejoras a los Métodos de Runge-Kutta
     La idea básica consiste en calcular dos estimaciones de
   Runge-Kutta de diferente orden para calcular el nuevo
   valor de la función.

     La diferencia entre las dos estimaciones puede
   utilizarse para estimar el error en el método de orden
   menor.

       Por ejemplo, en Runge-Kutta-Merson se calcula la
   diferencia entre una estimación de 5to.orden y una de 4to.

     En cambio en Runge-Kutta-Fehlberg, se realizan 6
   evaluaciones funcionales por iteración y se calcula una
   estimación del error.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   48

---

<!-- Page 173 -->

Métodos de Runge-Kutta-Fehlberg
 El método de Runge-Kutta de orden 6to. También conocido como
 método de Runge-Kutta-Fehlberg, incorpora una fórmula para la
 estimación del error en cada paso.
                   k 1=h⋅f  x n , y n 
                                    h          k
                   k 2=h⋅f  x n  , y n  1 
                                    4          4
                                    3h           3k 1    9k 2
                   k 3=h⋅f  x n  , y n                    
                                    8            32      32
                                    12h          1932k 1 7200k 2 7296k 3
                   k 4=h⋅f  x n         , y n         −                  
                                    13           2197        2197     2197
                                             439k 1           3680k 3 845k 4
                   k 5=h⋅f  x n h , y n            −8k 2         −       
                                             216              513      4104
                                    h         8k            3544k 3 1859k 4 11k 5
                   k 6=h⋅f  x n  , y n − 1 2k 2 −               −        −     
                                    2         27            2565     4104      40
                                 25k 1 1408k 3 2197k 4 k 5
                   y n1 = y n                             −
                                 216 2565             4104      5
                       k       128k 3 2197k 4 k 5 2k 6
                   E= 1 −                −          
                       360 4275 75240 50 55
Mg.Ing. Francisco A. Lizarralde                 Facultad de Ingeniería - UNMDP - 2020   49

---

<!-- Page 174 -->

Métodos de Runge-Kutta-Fehlberg
    SUBROUTINE RungeKuttaFehlberg(vi, cant_ec, max_iter, h)
    !Metodo de Runge-Kutta-Fehlberg (de 6to. orden)
    REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
    REAL(8), INTENT(IN) :: h
    INTEGER, INTENT(IN) :: cant_ec, max_iter
    INTEGER iter
    REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4, k5, k6, e

     WRITE (*, '(I5, 3F10.6)') 0, vi, 0
     v = vi
     DO iter = 1, max_iter
      k1 = h*v_prima(v)
      k2 = h*v_prima(v + k1/4.0)
      k3 = h*v_prima(v + (3.0*k1 + 9.0*k2)/32.0)
      k4 = h*v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
      k5 = h*v_prima(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 – 845.0*k4/4104.0)
      k6 = h*v_prima(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 – 11.0*k5/40.0)
      v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
      e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
      WRITE (*, '(I5, 3F10.6)') iter, v, e
     END DO
    END SUBROUTINE RungeKuttaFehlberg

Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020                50

---

<!-- Page 175 -->

Preguntas . . .




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   52

---

<!-- Page 176 -->

Análisis Numérico para Ingeniería

        Clase Nro. 4




                                                       “No llega antes el que va
                                                       más rápido, sino el que
                                                       sabe a donde va.”

                                                                          Séneca


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020            1

---

<!-- Page 177 -->

Temas a tratar en esta clase :

             Sistemas de EDOs de 1er. Orden.

             Transformación de EDOs de orden n.

             Resolución de Sistemas de 1er. Orden.

             Estabilidad del método de Runge-Kutta (4to.)

             Estrategias de ajuste del paso h.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 178 -->

Sistemas de EDOs de 1er. orden

      Infinidad de problemas de diversas áreas del conocimiento
      como la física, la química, la biología, la economía, la
      ingeniería, etc. se expresan a menudo en términos de
      ecuaciones diferenciales ordinarias.
      Estas ecuaciones pueden estar relacionadas entre sí, por lo
      que conforman sistemas de ecuaciones diferenciales.
      Las ecuaciones diferenciales de orden n, pueden
      transformarse en sistemas de ecuaciones de primer orden,
      para su resolución.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   3

---

<!-- Page 179 -->

Ejemplo de Sistemas de EDOs
 El modelo SIR, desarrollado por el químico escocés William
 Ogilvy Kernack y el matemático A.G. McKendrick , modela
 la evolución de una enfermedad infecto-contagiosa.


 El modelo divide                                                  MODELO SIR
 a la población en                SUCEPTIBLE
 individuos                                                   dS
 suceptibles de                                                  =−β⋅S (t )⋅I (t)
                                                              dt
 ser infectados,                  INFECTADO                   dI
 individuos                                                      =β⋅S(t)⋅I (t)− γ⋅I (t )
 infectados e                                                 dt
 individuos                                                   dR
                                                                 = γ⋅I (t )
 recuperados de                   RECUPERADO                  dt
 la enfermedad.
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020           4

---

<!-- Page 180 -->

Ejemplo de Sistemas de EDOs
En el año 1978 en la revista científica British Medical Journal
se publicaron los datos de un brote de gripe en un internado
del norte de Inglaterra que se extendio del 22 de enero al 4
de febrero, infectando a 512 de las 763 personas que allí
estudiaban.

Debido a que en este caso concreto se cuenta con datos
reales y la cantidad de individuos permanece constante, es
un escenario ideal para corroborar la exactitud del modelo
SIR para predecir la evolución de la infección.

  Precisamente para este caso en particular se han
  determinado los siguientes valores: γ = 0.4477 y β = 0.0022.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   5

---

<!-- Page 181 -->

Ejemplo de Sistemas de EDOs
   En este caso los valores iniciales son:
   Individuos Suceptibles: S0 = 762,
   Individuos Infectados:  I0 = 1,
   Individuos Recuperados: R0 = 0




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   6

---

<!-- Page 182 -->

Modelo SEIR
 El modelo SEIR, es una adaptación del modelo SIR explicado
 anteriormente

 El modelo divide
                                  SUCEPTIBLE                    MODELO SEIR
 a la población en
 individuos                                               dS
                                                             =−β⋅S (t )⋅I (t)/ N
 suceptibles de                   EXPUESTO                dt
 ser infectados,                                          dE
 individuos                                                  =β⋅S (t)⋅I (t )/ N − σ⋅E(t)
                                                          dt
 expuestos,                                               dI
 individuos                       INFECTADO               dt
                                                             = σ⋅E(t )− γ⋅I (t )
 infectados e
 individuos                                               dR
                                                             = γ⋅I (t )
 recuperados de                                           dt
 la enfermedad.                   RECUPERADO
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020         7

---

<!-- Page 183 -->

Modelo SEIR para el COVID-19
   https://institucional.us.es/blogimus/2020/03/covid-19-analisis-por-medio-de-un-
   modelo-seir/




         Para los que
         deseen saber
         más sobre el
         tema y quieran
         experimentar
         con estos
         modelos, les
         dejo el enlace
         a este Blog.




Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020           8

---

<!-- Page 184 -->

EDOs de orden n
   Una EDO de orden n puede transformarse en un sistema de n
   ecuaciones de primer orden.
                          n                                   2               n−1
                       d y              dy d y  d   y
                            =f  x , y , , 2, , n−1 
                       dx n
                                        dx dx   dx
                     y∣x= x = y0
                              0


                     dy
                         ∣
                     dx x= x
                             = y '0
                                  0


                    d(2) y                                            CONDICIONES
                       2
                    dx x = x
                    ………………
                              ∣
                             = y ' '0
                                          0
                                                                       INICIALES

                    d(n−1) y
                    dx n−1 x= x
                                = y 0
                                      ∣
                                    (n−1)

                                              0


Mg.Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2020   9

---

<!-- Page 185 -->

Algoritmo de transformación
  Las EDOs de orden n se transforman en sistemas de n ecuaciones
  de primer orden para poder resolverlas con los métodos ya vistos.

      dn y             dy d 2 y d n−1 y
           =f  x , y , , 2, , n−1 =f  x , y , p , q , , w 
      dx n
                       dx dx      dx

                dy
                     = y '= p
                dx
                  2
                d y                                          Sustituimos cada
                    2
                        = y ' '= p '= q                      derivada por una
                dx
                
                                                              nueva variable.
                d n−1 y
                    n−1
                          =z '= w
                dx

Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020   10

---

<!-- Page 186 -->

Ejemplo (I)
  Ecuación diferencial de orden 3
         y ' ' 'x⋅y ' '−x⋅y '−2⋅y=x
         x 0=0 ; y x = y ' ' x =0 ; y ' x =1
                                  0   0                   0




  Sistema de 3 ecuaciones diferenciales de 1er. orden

        y '= p                                                        Sustituimos cada
                                                                      derivada por una
        p '= q                                                         nueva variable.
        q '= x− x⋅q x⋅p2⋅y

Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020          11

---

<!-- Page 187 -->

Resolución completa de un problema
                 Sistema Masa – Resorte - Amortiguador




  Sistema de 2 ecuaciones diferenciales de orden 2

        M 1⋅y ' ' 1 +B 1⋅y ' 1 +k 1⋅y 1−B 1⋅y ' 2−k 2⋅y 2=F 1 (t)
        −B 1⋅y ' 1−k 1⋅y 1 + M 2⋅y ' ' 2 +B 1⋅y ' 2 +(k 1 +k 2 )⋅y 2=0
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   15

---

<!-- Page 188 -->

Transformación del Ejemplo (II)
 Sistema de 2 ecuaciones diferenciales de orden 2
          M 1⋅y ' ' 1B1⋅y ' 1k 1⋅y 1−B 1⋅y ' 2−k 2⋅y 2=F 1 t 
          −B 1⋅y ' 1−k 1⋅y 1M 2⋅y ' ' 2B 1⋅y ' 2k 1k 2 ⋅y 2=0

  Sistema de 4 ecuaciones diferenciales de 1er. orden
                       y 1 '= v 1
                              F1  t − B1⋅v 1  B1⋅v 2 − k 1⋅y 1  k 2⋅y 2
                       v 1 '=
                                                  M1
                       y 2 '= v 2
                              B1⋅v 1  k 1⋅y 1− B1⋅v 2 − k1  k 2 ⋅y 2
                       v 2 '=
                                                 M2

Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020   16

---

<!-- Page 189 -->

Implementación con vectores

  La utilización de vectores simplifica notablemente la
  implementación de los métodos para resolver sistemas
  de ecuaciones diferenciales.




        v=         t          y1     v1      y2       v2                Vector de variables
                  v(0)       v(1)   v(2)    v(3)     v(4)


      vp =         1         y'1    v'1     y'2       v'2               Vector de derivadas
                 vp(0)      vp(1)   vp(2)   vp(3)    vp(4)




Mg.Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2020            17

---

<!-- Page 190 -->

Implementación con vectores (II)
             y 1 '= v 1
                    F1  t − B1⋅v 1  B1⋅v 2 − k 1⋅y 1  k 2⋅y 2
             v 1 '=
                                        M1
             y 2 '= v 2
                    B1⋅v 1  k 1⋅y 1− B1⋅v 2 − k 1  k 2 ⋅y 2
             v 2 '=
                                       M2



       v=         t          y1     v1      y2       v2               Vector de variables
                 v(0)       v(1)   v(2)    v(3)     v(4)


     vp =         1         y'1    v'1     y'2       v'2              Vector de derivadas
                vp(0)      vp(1)   vp(2)   vp(3)    vp(4)


Mg.Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2020          18

---

<!-- Page 191 -->

Implementación con vectores (III)
      vp(1)= v (2)
             F1 ( v ( 0))− B1⋅v ( 2)+ B1⋅v ( 4)− k 1⋅v ( 1)+ k 2⋅v ( 3)
      vp(2)=
                                       M1
      vp(3)= v (4)
             B1⋅v (2)+ k 1⋅v (1)− B1⋅v ( 4)−( k 1 + k 2 )⋅v ( 3)
      vp(4)=
                                     M2



          v=         t            y1     v1      y2       v2
                   v(0)       v(1)      v(2)    v(3)      v(4)
                                                                           Vector de variables

        vp =        1             y'1   v'1     y'2       v'2
                  vp(0)       vp(1)     vp(2)   vp(3)    vp(4)             Vector de derivadas


Mg.Ing. Francisco A. Lizarralde                 Facultad de Ingeniería - UNMDP - 2020            19

---

<!-- Page 192 -->

Definición de la Función Derivada
            MODULE sistema_MRA
            ! Cantidad de Ecuaciones del Sistema
            INTEGER, PARAMETER :: cant_ec = 4

            CONTAINS

            FUNCTION v_prima(v)
            ! Definición del Sistema de Ecuaciones Diferenciales
            REAL(8), PARAMETER :: m1=1.0, m2=0.05, k1=5.0, k2=5.0, b1=1.0
            REAL(8), DIMENSION(0:cant_ec) :: v, v_prima

             v_prima(0) = 1.0
             v_prima(1) = v(2)
             v_prima(2) = (-b1*v(2)+b1*v(4)-k1*v(1)+k2*v(3))/m1
             v_prima(3) = v(4)
             v_prima(4) = (-b1*v(4)+b1*v(2)-k1*v(3)+k1*v(1)-k2*v(3))/m2

            END FUNCTION v_prima

            END MODULE
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   20

---

<!-- Page 193 -->

Euler Simple (Implementación)
             SUBROUTINE EulerSimple(vi, cant_ec, max_iter, h, formato)
             !Metodo de Euler Simple
             INTEGER, INTENT(IN) :: cant_ec, max_iter
             REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
             REAL(8), INTENT(IN) :: h
             CHAR*15, INTENT(IN) :: formato
             INTEGER iter
             REAL(8), DIMENSION(0:cant_ec) :: v

               WRITE (*, formato) 0, vi
               v = vi
               DO iter = 1, max_iter
                  v = v + h*v_prima(v)
                  WRITE (*, formato) iter, v
               END DO

             END SUBROUTINE EulerSimple

Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   21

---

<!-- Page 194 -->

Solución Euler Simple (h=0.1)




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   22

---

<!-- Page 195 -->

Euler Modificado (Implementación)
           SUBROUTINE EulerModificado(vi, cant_ec, max_iter, h, formato)
           !Metodo de Euler Modificado
           INTEGER, INTENT(IN) :: cant_ec, max_iter
           REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
           REAL(8), INTENT(IN) :: h
           CHAR*15, INTENT(IN) :: formato
           INTEGER iter
           REAL(8), DIMENSION(0:cant_ec) :: v
            WRITE (*, formato) 0, vi
            v = vi
            DO iter = 1, max_iter
               vp = v_prima(v)
               v = v + h*(vp + v_prima(v + h*vp))/2.0
               WRITE (*, '(I5, formato) iter, v
            END DO

           END SUBROUTINE EulerModificado

Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   23

---

<!-- Page 196 -->

Solución Euler Modificado (h=0.1)




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   24

---

<!-- Page 197 -->

Runge-Kutta                          (4to. Orden)
          SUBROUTINE RungeKutta(vi, cant_ec, max_iter, h, formato)
          !Metodo de Runge-Kutta (de 4to. orden)
          REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
          REAL(8), INTENT(IN) :: h
          INTEGER, INTENT(IN) :: cant_ec, max_iter
          CHAR*15, INTENT(IN) :: formato
          INTEGER iter
          REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4
           WRITE (*, formato) 0, vi
           v = vi
           DO iter = 1, max_iter
            k1 = h*v_prima(v)
            k2 = h*v_prima(v+k1/2.0)
            k3 = h*v_prima(v+k2/2.0)
            k4 = h*v_prima(v+k3)
            v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
            WRITE (*, formato) iter, v
           END DO
          END SUBROUTINE RungeKutta
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020   25

---

<!-- Page 198 -->

Solución Runge-Kutta 4to. Orden (h=0.1)




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   26

---

<!-- Page 199 -->

Runge-Kutta-Fehlberg
   SUBROUTINE RungeKuttaFehlberg(vi, cant_ec, max_iter, h, formato)
   !Metodo de Runge-Kutta-Fehlberg (de 6to. orden)
   REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
   REAL(8), INTENT(IN) :: h
   INTEGER, INTENT(IN) :: cant_ec, max_iter
   CHAR*15, INTENT(IN) :: formato
   INTEGER iter
   REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4, k5, k6, e

    WRITE (*, formato) 0, vi, 0
    v = vi
    DO iter = 1, max_iter
     k1 = h*v_prima(v)
     k2 = h*v_prima(v + k1/4.0)
     k3 = h*v_prima(v + (3.0*k1 + 9.0*k2)/32.0)
     k4 = h*v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
     k5 = h*v_prima(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
     k6 = h*v_prima(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 - 11.0*k5/40.0)
     v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
     e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
     WRITE (*, formato) iter, v, e
    END DO
   END SUBROUTINE RungeKuttaFehlberg

Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020                 27

---

<!-- Page 200 -->

Runge-Kutta-Fehlberg                                        (h=0.1)




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   28

---

<!-- Page 201 -->

Estabilidad en Runge Kutta (4to.Orden)
 Para analizar la estabilidad del método de Runge-Kutta de
 4to. orden, consideremos por ejemplo, la siguiente ecuación
 diferencial:
                                                 y '=α⋅y                     [1]


  Donde α < 0
                                                                    ⋅t 
  Cuya solución analítica es:                     y t = y 0⋅e

                                                                    ⋅h
  Siendo el valor exacto de yn+1:                 y n1= y n⋅e               [2]


  Por lo tanto el valor de | yn+1| decrece a medida que aumenta n.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020            29

---

<!-- Page 202 -->

Estabilidad en Runge Kutta (4to.Orden)
                                                y '=α⋅y
La solución numérica de la ecuación diferencial          , obtenida
por medio del método de Runge-Kutta de 4to. Orden se puede expresar
como:

       k 1=α⋅h⋅y n
                       k1             α⋅h
       k 2=α⋅h⋅( y n + ) =α⋅h⋅(1+         )⋅y n
                       2               2
                       k2             α⋅h       α⋅h
       k 3 =α⋅h⋅( y n + ) =α⋅h⋅(1+        ⋅(1+      ))⋅y n                  [3]
                       2               2         2
                                      α⋅h       α⋅h       α⋅h
       k 4 =α⋅h⋅( y n +k 3 ) =α⋅h⋅(1+    ⋅(1+      ⋅(1+       )))⋅y n
                                       2         2         2
                          1        1          1
       y n+1=[1+α⋅h+ ⋅(α⋅h)2 + ⋅(α⋅h)3 + ⋅(α⋅h)4 ]⋅y n
                          2        6          24

Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   30

---

<!-- Page 203 -->

Estabilidad en Runge Kutta (4to.Orden)
La ecuación [3], expresada en la página anterior es igual a los
primeros términos del desarrollo de Taylor para el lado derecho
de la ecuación [2].

Así podemos considerar que el factor:


                            1      2 1      3 1      4
                   δ=[1+α⋅h+ ⋅(α⋅h) + ⋅(α⋅h) + ⋅(α⋅h) ]                     [4]
                            2        6        24



                            eα⋅h
aproxima a               de la ecuación [2], por lo que en esta
aproximación se originan tanto el error de truncamiento, como
la inestabilidad de la ecuación [3].
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020         31

---

<!-- Page 204 -->

Runge Kutta                     (h=0.05)




Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 205 -->

Runge-Kutta (h=0.1)




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   33

---

<!-- Page 206 -->

Runge-Kutta (h=0.15)




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   34

---

<!-- Page 207 -->

Runge-Kutta (h=0.2)




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   35

---

<!-- Page 208 -->

Runge-Kutta (h=0.2)                                     Intervalo [0, 1]




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   36

---

<!-- Page 209 -->

Estrategias de ajuste del paso h

       La exactitud de los métodos numéricos de
       resolución de ecuaciones diferenciales
       depende fuertemente del paso h elegido.


       Existen diferentes estrategias para ajustar
       automáticamente el paso h y de esta forma
       mantener el error de la solución por debajo de
       una cierta tolerancia establecida.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   44

---

<!-- Page 210 -->

Estimación del Error
 En aquellos métodos que no tienen una fórmula específica para la
 estimación del error, es posible estimarlo por medio de la diferencia
 del valor calculados con un paso de avance h y del obtenido al
 avanzar dos pasos h/2.

                                                           Valor calculado en un
                                                               solo paso h.
                        yn+1
                                                                                    ERROR
                                                                                   ESTIMADO
                       y*n+1                 Valor calculado en dos
                                                   pasos h/2.




                          yn

                                       h/2              h/2



                                  xn             h                    X n+1


Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020                45

---

<!-- Page 211 -->

Estrategia de ajuste 1
   Se calcula el valor yn+1 utilizando un paso de avance h.


   Se calcula el valor y*n+1 utilizando dos pasos de avance h/2.


  Si el valor absoluto de la diferencia entre ambos valores es
mayor a la tolerancia establecida, entonces se establece h/2
como nuevo valor de h y se vuelve al paso 1.


   Si el valor absoluto de la diferencia entre ambos valores es
menor a la mitad de la tolerancia establecida, entonces se
establece 2*h como nuevo valor de h y se vuelve al paso 1.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   46

---

<!-- Page 212 -->

Diagrama de Flujo de la estrategia 1

                                          CALCULAR YN+1
                                          CON UN PASO h


                                         CALCULAR Y*N+1
           HACER h=h/2                 CON DOS PASOS h/2




                                  SI
                                          |YN+1 – Y*N+1| > tol               HACER h=2*h

                                                     NO

                                                                    SI
                                       |YN+1 – Y*N+1| < (tol / 2)

                                                     NO


Mg.Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2020         47

---

<!-- Page 213 -->

Variación del error con la Estrategia 1
  El paso se reduce de ser necesario, pero nunca se aumenta.




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   49

---

<!-- Page 214 -->

Variación del paso h con la Estrategia 1
   El paso se reduce de ser necesario, pero nunca se aumenta.




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   50

---

<!-- Page 215 -->

Variación del error con la Estrategia 1
  El paso se reduce o se aumenta para lograr la cota de error deseada.




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   51

---

<!-- Page 216 -->

Variación del paso h con la Estrategia 1
  El paso se reduce o se aumenta para lograr la cota de error deseada.




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   52

---

<!-- Page 217 -->

Estrategia de ajuste 2

      A partir de una estimación del error obtenida por medio
      de un método como por ejemplo Runge-Kutta-Fehlberg,
      podemos ajustar el valor de h, en cada paso.


                                                                        
                                                    tol problema
                                  hnuevo =h actual⋅ ∣  RKF            ∣
      El valor de α se ajusta en base a la relación entre el valor
      estimado del error y la tolerancia establecida.
Mg.Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020   53

---

<!-- Page 218 -->

Diagrama de la estrategia 2

                                                                SI
                                     tol >= errorRKF

                                                NO
                                                                  HACER α=0.2
                                     HACER α=0.22



                                                           
                                           tol
                                  h=h∗∣           ∣
                                        error RKF

Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   54

---

<!-- Page 219 -->

Variación del error con la Estrategia 2
  El paso se ajusta de acuerdo al valor de error calculado.




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   55

---

<!-- Page 220 -->

Variación del paso h con la Estrategia 2
   El paso se ajusta de acuerdo al valor de error calculado.




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   56

---

<!-- Page 221 -->

Comparación de ambas estrategias




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   57

---

<!-- Page 222 -->

Resumen de la Estrategia de ajuste 1

       Ventajas
             No se necesita de un método que calcule
             explícitamente el error en cada paso.
             Los valores de h obtenidos                           son siempre
             múltiplos del h original.


       Desventajas
             La implementación es un poco más complicada
             que la de la estrategia (II).

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020     58

---

<!-- Page 223 -->

Estrategia de ajuste 2

           Ventajas
                 Su implementación es muy sencilla.



           Desventajas
                 El valor de h que se obtiene generalmente no
                 es un múltiplo del h original.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   59

---

<!-- Page 224 -->

Preguntas . . .




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   60

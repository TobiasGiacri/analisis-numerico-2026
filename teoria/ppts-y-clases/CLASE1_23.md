<!-- Source: CLASE1_23.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería


     Clase Nro. 1




                                                         “Siempre que enseñes,
                                                          enseña a dudar de lo
                                                          que enseñes.”

                                                          José Ortega y Gasset


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023          1

---

<!-- Page 2 -->

Integrantes de la Cátedra

       Francisco Lizarralde                 - Prof. Asociado

       Francisco Álvarez                    - Prof. Adjunto

       Carla Di Monno                       - J.T.P.

       Lucas Sánchez Fellay                 - Ayte. Graduado

       Marcos Torres Rasmussen - Ayte. Graduado

       María Victoria Morales               - Ayte. Estudiante

       Ariel Rodriguez                      - Ayte. Estudiante

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   2

---

<!-- Page 3 -->

Evaluación y Régimen de Promoción

     Se tomarán 2 (dos) exámenes parciales.
     Los exámenes parciales serán teórico-prácticos.
     En la parte práctica se evaluará la habilidad para
     resolver problemas concretos en computadora.
     Se deberá presentar un Trabajo Final Integrador por
     grupo.
     El trabajo final, al igual que los parciales, sólo serán
     válidos durante la correspondiente cursada.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   3

---

<!-- Page 4 -->

Campus Virtual




  Utilizaremos el Campus Virtual de la Facultad de Ingeniería campus.fi.mdp.edu.ar
  como plataforma principal de trabajo para la asignatura. Allí encontrarán todos los
  contenidos necesarios, los cuales estarán disponibles a medida que avance la
  cursada. Las comunicaciones se realizarán únicamente por medio de los Foros
  internos del Campus.

Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023              4

---

<!-- Page 5 -->

Herramientas de Software que utilizaremos
FORTRAN/08
Lenguaje de programación
imperativo, procedural,
especialmente diseñado y
optimizado para cálculo numérico.

GEANY
Entorno Integrado de Desarrollo
(IDE), permite crear, editar y
compilar programas en diferentes
lenguajes.

GNUPLOT
Programa para graficar y visualizar
resultados .



Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   5

---

<!-- Page 6 -->

Software y Bibliotecas de Funciones

            Compilador
            FORTRAN                               GFORTRAN
                                                         GNU FORTRAN




OPCIONAL
                                                       LAPACK
             Bibliotecas de                          Linear Algebra Package
             Funciones
             Especializadas

                                                         BLAS
                                              Basic Linear Algebra Subprograms
 Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023         6

---

<!-- Page 7 -->

GEANY                          Entorno Integrado de Desarrollo (IDE)




Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2023   7

---

<!-- Page 8 -->

GNUPLOT Visualización de Resultados




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   8

---

<!-- Page 9 -->

Alternativas de Instalación
El software que utilizamos en Análisis Numérico para Ingeniería es
multiplataforma, por lo que pueden elegir la que les resulte más
conveniente.

WINDOWS
En el Campus Virtual encontrarán las instrucciones necesarias para instalar las
herramientas en Windows.

GNU/LINUX
En el Campus Virtual encontrarán las instrucciones necesarias para instalar las
herramientas en la mayoría de las distribuciones GNU/LINUX.

PORTEUS (Versión Análisis Numérico para Ingeniería)
Es una distribución LIVE adaptada, que ya posee instalado un Sistema
Operativo mínimo y todo el software necesario para la asignatura. Permite
bootear desde un pendrive.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       9

---

<!-- Page 10 -->

Otras opciones . . .
Existe una amplia variedad de Sistemas Operativos Libres
GNU/Linux. (Se denominan Distribuciones)
Ubuntu es una excelente opción, si desean una instalación sencilla.
Una vez instalado, pueden cargar los programas que usamos en la
asignatura, Geany, GFortran, GnuPlot, etc.
Las computadoras del Programa Conectar Igualdad, tienen una
antigua versión de Ubuntu incorporada. En el Campus encontrarán
la información necesaria para conectarse a los repositorios de dicha
versión e instalar el software necesario.


Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023   10

---

<!-- Page 11 -->

Temas a tratar en esta clase


      Introducción al Análisis Numérico

       Errores Numéricos

       Representación de Números en Computadora

       Errores en las Operaciones

       Introducción a FORTRAN


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   11

---

<!-- Page 12 -->

¿Cuál es el Objetivo del Análisis Numérico?

 El Análisis Numérico nos permite abordar
 aquellos problemas que son extremadamente
 complicados, cuando no imposibles, de resolver
 en forma analítica.

 El principal objeto de estudio consiste en
 analizar diferentes métodos de resolución, para
 elegir el más adecuado para resolver cada
 problema en particular, y así lograr una solución
 con la exactitud requerida.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   12

---

<!-- Page 13 -->

¿Qué se estudia en Análisis Numérico?

   En el Análisis Numérico es muy importante el
   estudio de los errores, ya sean estos, de
   modelado, de representación ó inherentes a los
   métodos aplicados.


   La elección del        algoritmo y del   modelo
   matemático tienen gran influencia en el proceso
   de cálculo y en el modo en que debemos
   interpretar los resultados obtenidos.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   13

---

<!-- Page 14 -->

Tipos de Error

     Error de formulación del Modelo Matemático.

     Error inherente al algoritmo. (Error sistemático)

     Error de redondeo o truncamiento.

     Error de representación numérica.

     Error en las operaciones. (Error de propagación)

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   14

---

<!-- Page 15 -->

Error de Modelado
  Plataforma petrolífera Sleipner A




                                                          Modelado de Elementos Finitos de
                                                              los tanques de flotación
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023                15

---

<!-- Page 16 -->

Error de Modelado en la Sleipner A
El 23 de agosto de 1991, la plataforma petrolífera Sleipner A propiedad de la empresa noruega Statoil,
que se encontraba situada en el mar del Norte a 82 metros de profundidad, se hundió.

La causa del error fue un modelado numérico de elementos finitos incorrecto de la plataforma. Esto
produjo una fuga de agua en una de las paredes de uno de los 24 tanques de aire de 12 metros de
diámetro que permitía la flotación de la plataforma de 57.000 toneladas de peso, que además, soportaba
a más de 200 personas y el equipamiento de extracción con un peso adicional de unas 40.000
toneladas. Las bombas de extracción de agua no fueron capaces de evacuar toda el agua.

La falla representó un costo total de 700 millones de euros.

Para el modelado de los tanques de la plataforma se utilizó el programa de elementos finitos NASTRAN
y una aproximación mediante un modelo elástico lineal. Esta aproximación no era correcta, lo que
produjo una subestimación de un 47% de los esfuerzos que debían soportar las paredes de los
tanques. Por esta razón, ciertas paredes fueron diseñadas con un grosor insuficiente.

Un análisis posterior al accidente, utilizando un modelado numérico correcto, demostró que el diseño
de la plataforma provocaría fugas en algunos de los tanques cuando ésta estuviese sobre agua, a 62
metros de profundidad.

La fuga real se produjo cuando la plataforma estaba sobre agua, a 65 metros de profundidad, lo cual
explica perfectamente la causa de la falla.


  Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2023                  16

---

<!-- Page 17 -->

Modelado Numérico del Millenium Bridge
El 12 de junio de 2000 se cerró el paso de personas por el famoso Millenium Bridge) en
Londres, sólo dos días después de su inauguración. El Millenium Bridge es un puente de acero
de 325 m. construído para permitir el paso de peatones sobre el río Támesis.
La causa de la clausura: Una vibración lateral mucho mayor que la esperada debido a un
fenómeno denominado excitación lateral síncrona.




 Luego de realizar un modelado numérico y experimentar con diversos escenarios, se
 ensayaron diferentes soluciones hasta determinar la más adecuada para corregir el problema.
  Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023             17

---

<!-- Page 18 -->

Error de Truncamiento

 Truncar un número decimal x en el               dígito
 correspondiente a 10(-d) de su representación decimal
 consiste en reemplazar todos los dígitos a la derecha
 de ese dígito, por ceros.

                     π = 3,14159265358979323846. . .
        Valor truncado en el 7mo. decimal
                                  π T 7 = 3,1415926
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   18

---

<!-- Page 19 -->

Consecuencias del Error de Truncamiento




Entre 1981 y 1983, el valor del índice de la Bolsa de Valores de Vancouver que fue establecido inicialmente
en un valor de 1.000,000 se recalculaba con cada transacción. Sin embargo el resultado era truncado (no
redondeado) con una exactitud de tres cifras decimales. Este cálculo se repetía con cada una de las casi
3.000 transacciones que ocurrían diariamente.

Como resultado de ese truncamiento reiterado el índice disminuía alrededor de 1 punto por día y alrededor
de 20 puntos por mes.

Cuando se percataron del problema tomaron la decisión de recalcular el índice y corregirlo durante el fin de
semana del 26 de Noviembre de 1983. El valor de este índice al cierre de las operaciones del viernes 25 de
Noviembre era de 524,811, mientras que el valor recalculado era de 1.098,892.

Para corregir el error acumulado en el valor del índice durante 22 meses de operaciones se debió
incrementar el mismo en 574,081 durante un fin de semana en el que por cierto no hubo operaciones.

    Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2023                     19

---

<!-- Page 20 -->

Error de Redondeo

Redondear un número x>0 en el dígito 10(-d)
consiste en truncar el valor ( x + 0.5 10(-d) ).
Si x<0 al redondear quedará como -|x| redondeado.

                         π=3,14159265358979323846. . .
         Valor redondeado en el 7mo. decimal

                                   R7 =3,1415927
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   20

---

<!-- Page 21 -->

Error de Representación
     No siempre es posible almacenar en una
     computadora valores numéricos exactos.

     La representación aproximada de los valores
     exactos se suele denominar números de
     máquina.

     La diferencia entre el valor exacto y su
     representación se denomina error inherente a
     la representación, ó simplemente error de
     representación.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   21

---

<!-- Page 22 -->

Representación de Números en Computadora
            Representación de los Números Reales



-∞                                            0                                             +∞


          Representación Numérica en Computadora

                                  Mínimo               Mínimo
                                  Negativo             Positivo




                                                  0

     Máximo                               Valores                                Máximo
     Negativo                          Representados                             Positivo

Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2023                   22

---

<!-- Page 23 -->

Representación de Números en Computadora


        Por ejemplo, una variable de tipo REAL de 4
        bytes (32 bits), posee los siguientes rangos:

   Máximo Positivo: 3.4028235E+38
   Máximo Negativo: -3.4028235E+38

   Mínimo Positivo:                           1.1754944E-38
   Mínimo Negativo:                          -1.1754944E-38
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   23

---

<!-- Page 24 -->

Conversión de Decimal a Binario
Para convertir un número decimal con |x| > 1 al
sistema binario. Se divide sucesivamente el
número x por dos.
Es decir, se realiza la división entera por dos y luego se
divide nuevamente al cociente resultante hasta que dicho
cociente sea igual a 1.

El número binario resultante será la sucesión de 0s y 1s
correspondiente al último cociente y a los restos de los
cocientes anteriores.

El 1 correspondiente al último cociente será el dígito
binario de mayor orden y el resto del primer cociente será
el dígito binario de menor orden.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   24

---

<!-- Page 25 -->

Conversión de Decimal a Binario
          Conversión de un número decimal con |x| > 1 al
          sistema binario. Ejemplo: x = 23

                                  23 2
                                   1 11 2
                                      1 5 2
                                        1 2 2
                                          0 1

    (10111)2 = 1x24 + 0x23 + 1x22 + 1x21 + 1x20 =
             = 16 + 0 + 4 + 2 + 1 = (23)10
Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   25

---

<!-- Page 26 -->

Conversión de Decimal a Binario
     Para convertir un número decimal con |x| < 1 al
     sistema binario.

    Se multiplica al número por dos .

    Si el resultado es menor a 1, se resalta el cero y se
    continúa multiplicando dicho resultado por dos.

    Si el resultado es mayor a 1, se resalta el uno y se
    continúa multiplicando por dos al resultado menos 1.

    El proceso finaliza cuando se llega a un resultado
    exactamente igual a 1.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   26

---

<!-- Page 27 -->

Conversión de Decimal a Binario
Conversión de un número decimal con |x| < 1 al
sistema binario. Ejemplo: x = 0.125
                    0.125
                    x2
                    0.25
                    x2
                    0.5
                    x2
                    1.0

                         (0.001)2 = 0x2-1 + 0x2-2 + 1x2-3 =
                                = 0 + 0 + 0.125 = (0.125)10
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   27

---

<!-- Page 28 -->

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
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023             28

---

<!-- Page 29 -->

Número Binario Periódico
No siempre un nro. decimal exacto puede convertirse en
un nro. binario exacto. Ejemplo: x = 0.1
                  0.1                                                      Continúo con la
                   x2                    Continúo con la
                                                                           parte fraccionaria

                  0.2                    parte fraccionaria                     0.2
                   x2                          0.6                               x2
                  0.4                           x2                              0.4
                   x2                          1.2                               x2
                  0.8                                                           0.8
                   x2                                                            x2
                  1.6                                                           1.6
                (0.1)10 = (0.000110011001100......)2           Número Binario Periódico
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2023                   29

---

<!-- Page 30 -->

Representación de Números en una Computadora

    Los números reales se almacenan en la
    computadora en forma binaria, como números de
    punto flotante. ( Signo, Mantisa y Exponente )

    Actualmente la mayoría de las computadoras
    representa los valores numéricos de acuerdo a la
    definición del IEEE-754 Floating Point Numbers
    Standard.

    Un número real de simple precisión ocupa 32 bits,
    mientras que uno de doble precisión ocupa 64 bits
    de memoria.
 Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   30

---

<!-- Page 31 -->

Representación de Números en una Computadora


                      Un número de máquina consta de 3 partes:

                      SIGNO
                      EXPONENTE
                      MANTISA


       SIGNO EXPONENTE                       MANTISA




 Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   31

---

<!-- Page 32 -->

Standard IEEE-754
          La siguiente fórmula representa un número en el formato standard IEEE-754
                         SIGNO                              ( EXPONENTE−127)
                (−1)              ∗(1.MANTISA)2∗2

El SIGNO es un bit, que si es 0 representa a un valor positivo y si es 1
representa a un valor negativo, por eso aparece como (-1)SIGNO.

La MANTISA es el conjunto de bits (por ejemplo, 23 bits para un número REAL
de 4 bytes) que representan al número binario normalizado.

Para normalizar el número se corre la coma luego del primer 1 y se ajusta el
exponente. Este primer 1 se denomina implícito porque no se almacena. La
MANTISA son los números binarios que vienen a continuación de la coma.

El EXPONENTE se representa por un conjunto de bits (por ejemplo, 8 bits para
un número REAL de 4 bytes). Para poder representar exponentes positivos y
negativos, se asume que al valor representado se le debe restar la mitad del
máximo valor representable (por ejemplo, 127 para un EXPONENTE de 8 bits)
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023          32

---

<!-- Page 33 -->

Representación Normalizada IEEE-754
 Representación del valor 0.15625, según el IEEE-754 Floating Point Numbers Standard
                         SIGNO                              ( EXPONENTE−127)
                (−1)              ∗(1.MANTISA)2∗2

                        0              124−127
               −1 ∗1.012∗2

                                       −3     1.25
                   1∗1.2510∗2             =      =0.15625
                                                  8

      SIGNO EXPONENTE                            MANTISA




Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023      33

---

<!-- Page 34 -->

Representación Normalizada IEEE-754
   Representación del valor -118.625, según el IEEE-754 Floating Point Numbers Standard

              SIGNO                            EXPONENTE−127 
    −1              ∗1.MANTISA 2∗2

               1                        133−127
      −1 ∗1.1101101012∗2

                                       6
     −1∗1.85351562510∗2 =1.853515625∗64=−118,625

    SIGNO EXPONENTE                          MANTISA




Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023            34

---

<!-- Page 35 -->

Representación de ±∞ y NaN
Ciertas operaciones pueden producir resultados
particulares:

     Un valor ±∞ se representa con el máximo exponente y
     todos los bits de la mantisa iguales a cero.

     Un valor NaN (Not a Number) se representa con el
     máximo exponente y al menos un bit de la mantisa
     distinto de cero.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   35

---

<!-- Page 36 -->

NAN - Not a Number
Existen tres casos de operaciones que generan NaN:

    Operaciones en las que al menos un operando es un
    NaN.

    Indeterminaciones

    Operaciones con números reales que dan como
    resultado un valor complejo.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   36

---

<!-- Page 37 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   37

---

<!-- Page 38 -->

NAN - Operaciones con Reales
Operaciones con Reales que dan como resultado
un valor complejo:

        La raíz cuadrada de un número negativo.

        El logaritmo de un número negativo.

        La inversa del seno ó coseno de un número que es
        menor que −1 ó mayor que +1.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   38

---

<!-- Page 39 -->

Cifras Significativas

  El dígito más significativo de un número real x no
  nulo, es el dígito no nulo más a la izquierda de su
  expansión decimal.

  Todos los dígitos, incluyendo los ceros a la derecha del
  dígito más significativo, son significativos y el último
  desplegado se llama dígito menos significativo.

  Los ceros a la izquierda del dígito más significativo,
  no son significativos.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   39

---

<!-- Page 40 -->

Ejemplo de Cifras Significativas

                                                      Dígito menos significativo

   Dígito más significativo



                                  0,00724100

 Cifras no significativas
                                                          Cifras significativas
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023         40

---

<!-- Page 41 -->

Error Absoluto

  Dado un número exacto x y un número
  aproximado X, el cual difiere ligeramente
  de x, llamamos error absoluto Δ(X) a:

                                                          Cota de Error Absoluto




                             X =∣x− X∣≤ X

Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023         41

---

<!-- Page 42 -->

Cifras Exactas y Error Absoluto
 Definición: Si X es un valor aproximado de un valor
 exacto x, se dice que X aproxima a x hasta el k-ésimo
 dígito significativo, si:

                                                                   −k
                          Δ( X )=|X−x| ≤ 0.5⋅10 =Δ X


   Por lo tanto, se dice que X posee k cifras exactas. El
   error absoluto máximo de un número determina la
   cantidad k de cifras exactas y viceversa.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   42

---

<!-- Page 43 -->

Error Relativo
  El error relativo de un número aproximado X,
  es la relación entre el error absoluto Δ(X) del
  número y el valor absoluto del número
  “exacto” x , para x ≠ 0.
  El error relativo permite independizar el error,
  de la magnitud de los valores.
                                                                      Cota de Error Relativo


                                          |x−X|
                                  δ( X )=       ≤δ X
                                            |x|
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2023                  44

---

<!-- Page 44 -->

Cifras Exactas y Error Relativo
 Definición: Si X es un valor aproximado de un valor
 exacto x, se dice que X aproxima a x hasta el k-ésimo
 dígito significativo, si:

                                 |x−X|       −k
                          δ( X )=      ≤ 5⋅10 =δ X
                                   |x|

   Por lo tanto, se dice que X posee k cifras exactas. El
   error relativo máximo de un número determina la
   cantidad k de cifras exactas y viceversa.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   45

---

<!-- Page 45 -->

Errores en las Operaciones
Los errores en los valores se propagan a través de
ciertas operaciones.
                        Adición insignificante

                        Sustracción catastrófica

                        Producto por un valor grande

                        Cociente con denominador pequeño

                        Funciones mal condicionadas
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   49

---

<!-- Page 46 -->

Errores en Adiciones y Sustracciones

Para sumar (o restar) números de máquina, se igualan los
exponentes, se suman (o restan) las mantisas, y finalmente, se
normaliza el resultado (y se representa nuevamente como número
como número de máquina).

Si se suman dos números de máquina, cuyas magnitudes son muy
diferentes, el menor de ellos, prácticamente no es tenido en cuenta.


Si se restan dos números de máquina, cuyas magnitudes son muy
similares, la representación del resultado es prácticamente cero.

 Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   50

---

<!-- Page 47 -->

Error en la Sustracción
   Si calculamos las raíces de la ecuación de segundo
   grado: ax2 + bx + c = 0    con a=1, b= -105 y c=1.

  Cuyas raíces exactas redondeadas a 11 decimales
  son :
                   X1 = 99999.999990
                   X2 = 0.000010000000001
  Sucede que al ser b2 >> 2*a*c, los valores que se
  obtienen con una calculadora operando con 11 decimales
  son:
                   X1 = 100000.0
                   X2 = 0
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   51

---

<!-- Page 48 -->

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
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   52

---

<!-- Page 49 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   53

---

<!-- Page 50 -->

Error al evaluar una Función

      Condicionamiento de una Función

       Se dice que el cálculo del valor de una función f(x) está
       bien condicionado (o es numéricamente estable), si la
       exactitud hallada en el valor calculado f(x) es
       aproximadamente igual a la de x.


       En caso contrario, se dice que el cálculo del valor de una
       función está mal condicionado, o bien que f(x) está mal
       condicionada.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   54

---

<!-- Page 51 -->

Número de Condición de una Función
El error relativo de una función es proporcional al error
relativo de la variable:


                                  ∣δ f ( X )∣≈C∗∣δ X∣

A este factor de proporcionalidad se le llama
Número de Condición C :

                                     ∣X∗f '  X ∣
                                  C=
                                       ∣f  X ∣
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2023   55

---

<!-- Page 52 -->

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

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   56

---

<!-- Page 53 -->

¿Por qué usar FORTRAN?
 A diferencia de una aplicación como MATLAB™, MATHCAD™,
MATHEMATICA™, etc., un lenguaje de programación como
FORTRAN no depende de un único fabricante, sino que existen
muchas versiones disponibles.

 Posee una sintaxis muy similar a otros lenguajes conocidos como
PASCAL o C, pero está especialmente diseñado para realizar cálculos
numéricos intensivos con gran precisión.

   Existe una amplia variedad de bibliotecas de funciones que
resuelven diversas problemáticas de Ingeniería.

 Está disponible en diversas plataformas (Sistemas Operativos), y se
puede usar tanto en computadoras de escritorio como en mainframes
con procesamiento paralelo.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   57

---

<!-- Page 54 -->

Otras ventajas . . .
  Maneja en forma transparente los datos complejos. Es decir, todas
las operaciones y funciones con números complejos son manejadas
por el lenguaje sin necesidad de utilizar bibliotecas externas de
funciones.

  Posee una forma muy eficiente para almacenar vectores, matrices y
tensores, así como una sintaxis muy sencilla para operar con este tipo
de datos.

 Puede utilizarse un formato de alta precisión para números reales
con longitudes de palabra de hasta 128 bytes. Lo que permite operar
con valores extremadamente grandes o extremadamente pequeños.


Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023   58

---

<!-- Page 55 -->

Tipos intrínsecos de datos en FORTRAN


                                  INTEGER
                                  REAL
                                  COMPLEX
                                  LOGICAL
                                  CHARACTER
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   59

---

<!-- Page 56 -->

Operadores Intrínsecos
           Los operadores intrínsecos se utilizan para
           operar sobre los tipos de datos intrínsecos.

           ARITMETICOS:

         +                  -     *                        /              **
     SUMA RESTA PRODUCTO DIVISIÓN POTENCIA


           RELACIONALES:
                 .EQ. .NE. .GT. .GE. .LT. .LE.
                  ==   /=    >    >= < <=
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023        60

---

<!-- Page 57 -->

Tipo de dato COMPLEX

  El tipo de datos COMPLEX se utiliza para almacenar
  números complejos.
  El mismo consiste en un par ordenado de números
  reales.
  FORTRAN está preparado para realizar operaciones
  complejas con este tipo de datos en forma totalmente
   transparente para el programador.                                (Veamos un Ejemplo)

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023             61

---

<!-- Page 58 -->

Operaciones con COMPLEX
           "PARTE REAL DE (a) = "                       REAL(a)
           "CONJUGADO DE (a) = "                        CONJG(a)
           "a + b = "             a+b
           "a - b = "             a-b
           "a / b = "             a/b
           "a^b = "               a**b
           "SENO DE (b) = "                  SIN(b)
           "RAIZ CUADRADA DE (b) = "                         SQRT(b)
           "SENO HIPERBOLICO DE (a) = "                            SINH(a)
           "ARCO TANGENTE HIPERBOLICA DE (a) = " ATANH(a)
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2023   62

---

<!-- Page 59 -->

Preguntas . . .




Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   63

<!-- Source: Clase 1 (TP 01).pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería

Clase Nro. 1

---

<!-- Page 2 -->

Integrantes de la Cátedra

             Francisco Lizarralde                    - Prof. Adjunto

             Francisco Alvarez                       - Prof. Adjunto

             Carla Mana                              - J.T.P.

             Ezequiel Ayarzábal                      - Ayte. Graduado

             Lucas Sánchez Fellay                    - Ayte. Graduado

             Ignacio Jozami                          - Ayte. Alumno




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   2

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

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   3

---

<!-- Page 4 -->

Software para la asignatura

   Entorno Integrado de Desarrollo GEANY *

   Compilador FORTRAN GFORTRAN *
   ( Última Versión disponible Mayo de 2018)


   Librerías especializadas BLAS * y LAPACK *

   Gráficos y visualización de datos GNUPLOT *
                                                                     (*) Software Libre.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019                    4

---

<!-- Page 5 -->

GEANY                        Entorno Integrado de Desarrollo (IDE)




Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2019   5

---

<!-- Page 6 -->

GFORTRAN                            Compilador y Bibliotecas

                Compilador
                FORTRAN
                                                         GFORTRAN
                                                                GNU FORTRAN




                                                             LAPACK
                 Bibliotecas de                            Linear Algebra Package
                 Funciones
                 Especializadas

                                                                BLAS
                                                     Basic Linear Algebra Subprograms

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019                 6

---

<!-- Page 7 -->

GNUPLOT                           Visualización de Resultados




Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2019   7

---

<!-- Page 8 -->

Sistemas Operativos Libres
  Existe una amplia variedad de Sistemas Operativos Libres
  GNU/Linux. (Se denominan Distribuciones)
  Ubuntu es una excelente opción, si desean una instalación
  sencilla.
  Una vez instalado, pueden cargar los programas que usamos
  en la asignatura, Geany, GFortran, GnuPlot, etc.
  Las computadoras del Programa Conectar Igualdad, tienen
  una antigua versión de Ubuntu incorporada. Simplemente con
  conectarse a los repositorios de dicha versión es posible
  cargar el software necesario.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   8

---

<!-- Page 9 -->

Distribución PORTEUS personalizada para
 ANÁLISIS NUMÉRICO PARA INGENIERÍA
   PORTEUS es un Sistema
   Operativo Libre, derivado de
   Slackware.

   Se trata de una versión LIVE
   por lo que no se requiere
   instalarla en la computadora,
   simplemente      se   arranca
   desde un USB.

   Esta versión fue creada a
   partir de PORTEUS por
   alumnos      de      Análisis
   Numérico para Ingeniería y
   contiene todos los programas
   necesarios para el estudio de
   nuestra asignatura.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   9

---

<!-- Page 10 -->

Campus Virtual
  Utilizaremos           el       Campus      Virtual      de     la     Facultad     de      Ingeniería
  campus.fi.mdp.edu.ar              como       plataforma       principal      de   trabajo    para   la
  asignatura. Allí encontrarán todos los contenidos necesarios, los cuales
  estarán disponibles a medida que avance la cursada. Las comunicaciones se
  realizarán únicamente por medio de los Foros internos del Campus.




Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2019                      10

---

<!-- Page 11 -->

Temas a tratar


    Introducción al Análisis Numérico.
    Errores Numéricos.
    Representación de Números en Computadora.
    Errores en las Operaciones.
    Introducción a FORTRAN.
    Breve repaso de Programación.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   11

---

<!-- Page 12 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   12

---

<!-- Page 13 -->

¿Qué se estudia en Análisis Numérico ?


   En el Análisis Numérico es muy importante el
   estudio de los errores, ya sean estos, de
   modelado, de representación ó inherentes a los
   métodos aplicados.


   La elección del        algoritmo y del   modelo
   matemático tienen gran influencia en el proceso
   de     cálculo y en el modo en que debemos
   interpretar los resultados obtenidos.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   13

---

<!-- Page 14 -->

¿Qué es un Error de Modelado ?
Plataforma petrolífera Sleipner A




                                                             Modelado de Elementos Finitos
                                                              de los tanques de flotación


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019                  14

---

<!-- Page 15 -->

¿Qué es un Error de Modelado ?
El 23 de agosto de 1991, la plataforma petrolífera Sleipner A propiedad de la empresa
noruega Statoil, que se encontraba situada en el mar del Norte a 82 metros de profundidad,
se hundió.

La causa del error fue un modelado numérico de elementos finitos incorrecto de la
plataforma. Esto produjo una fuga de agua en una de las paredes de uno de los 24 tanques de
aire de 12 metros de diámetro que permitía la flotación de la plataforma de 57000 toneladas
de peso, que además, soportaba a más de 200 personas y el equipamiento de extracción con
un peso adicional de unas 40000 toneladas. Las bombas de extracción de agua no fueron
capaces de evacuar toda el agua.

La falla representó un costo total de 700 millones de euros.

Para el modelado de los tanques de la plataforma se utilizó el programa de elementos finitos
NASTRAN y una aproximación mediante un modelo elástico lineal. Esta aproximación no era
correcta, lo que produjo una subestimación de un 47% de los esfuerzos que debían soportar
las paredes de los tanques. Por esta razón, ciertas paredes fueron diseñadas con un grosor
insuficiente.

Un análisis posterior al accidente, utilizando un modelado numérico correcto, demostró que el
diseño de la plataforma provocaría fugas en algunos de los tanques cuando ésta estuviese
sobre agua, a 62 metros de profundidad.

La fuga real se produjo cuando la plataforma estaba sobre agua, a 65 metros de profundidad,
lo cual explica perfectamente la causa de la falla.
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2019                     15

---

<!-- Page 16 -->

Aplicación del Modelado Numérico
El 12 de junio de 2000 se cerró el paso de personas por el famoso Millenium Bridge) en
Londres, sólo dos días después de su inauguración. El Millenium Bridge es un puente
de acero de 325 m. construido para permitir el paso de peatones sobre el río Támesis.
La causa de la clausura: Una vibración lateral mucho mayor que la esperada debido a
un fenómeno denominado excitación lateral síncrona.




Luego de realizar un modelado numérico y experimentar con diversos escenarios, se
ensayaron diferentes soluciones hasta determinar la más adecuada para corregir el
problema.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019              16

---

<!-- Page 17 -->

Diferencia entre Precisión y Exactitud


  Precisión
  Un valor es preciso cuando su dispersión con
  respecto a otros valores similares que
  representan dicho valor es baja.

   Exactitud
   Un valor es exacto cuando su diferencia con
   el valor real es prácticamente nula.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   17

---

<!-- Page 18 -->

Diferencia entre Precisión y Exactitud

         Preciso y Exacto                                  Preciso pero no Exacto




   Exacto pero no Preciso                                     Ni Preciso ni Exacto




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019              18

---

<!-- Page 19 -->

Tipos de Error

    Error de formulación del Modelo Matemático.

    Error inherente al algoritmo. (Error sistemático)

    Error de redondeo o truncamiento.

    Error de representación numérica.

    Error de las operaciones. (Error de
    propagación)
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   19

---

<!-- Page 20 -->

Error Absoluto

 Dado un número exacto x y un
 número aproximado X, el cual difiere
 ligeramente de x, llamamos error
 absoluto Δ(X)) a:
                                                                     Cota
                                                                     Cotade
                                                                          deError
                                                                            ErrorAbsoluto
                                                                                  Absoluto



                                    X =∣x− X∣≤ X

Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2019                  20

---

<!-- Page 21 -->

Error de Truncamiento en la vida real




 Entre 1981 y 1983, el valor del índice de la Bolsa de Valores de Vancouver que fue establecido
 inicialmente en un valor de 1000,000 se recalculaba con cada transacción. Sin embargo el
 resultado era truncado (no redondeado) con una exactitud de tres cifras decimales. Este
 cálculo se repetía con cada una de las casi 3000 transacciones que ocurrían diariamente.

 Como resultado de ese truncamiento reiterado el índice disminuía alrededor de 1 punto por
 día y alrededor de 20 puntos por mes.

 Cuando se percataron del problema tomaron la decisión de recalcular el índice y corregirlo
 durante el fin de semana del 26 de Noviembre de 1983. El valor de este índice al cierre de las
 operaciones del viernes 25 de Noviembre era de 524,811, mientras que el valor recalculado
 era de 1098,892.

 Para corregir el error acumulado en el valor del índice durante 22 meses de operaciones se
 debió incrementar el mismo en 574,081 durante un fin de semana en el que por cierto no
 hubo operaciones.
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2019                         21

---

<!-- Page 22 -->

Redondeo
Redondear un número x>0 en el dígito 10(-d)
consiste en truncar el valor ( x + 0.5 10(-d) ).
Si x<0 al redondear quedará como -|x|
redondeado.

                  =3,14159265358979323846...

     Valor redondeado en el 7mo. decimal
                                   R7 =3,1415927
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2019   22

---

<!-- Page 23 -->

Cifras Significativas

     El dígito más significativo de un número real
     x no nulo, es el dígito no nulo más a la
     izquierda de su expansión decimal.

     Todos los dígitos, incluyendo los ceros a la
     derecha del dígito más significativo, son
     significativos y el último desplegado se llama
     dígito menos significativo.

     Los ceros a la izquierda del dígito más
     significativo, no son significativos.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   23

---

<!-- Page 24 -->

Ejemplo de Cifras Significativas

                                                     Dígito menos significativo

Dígito más significativo



                                  0,00724100

Cifras no significativas
                                                       Cifras significativas


Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2019      24

---

<!-- Page 25 -->

Error Absoluto y Cifras Exactas

Definición: Si X es un valor aproximado de
un valor exacto x, se dice que X aproxima a
x hasta el k-ésimo dígito significativo, si:

                                                               −k
                   Δ( X )=|X−x| ≤ 0.5⋅10 =Δ X


 Por lo tanto, se dice que X posee k cifras
 exactas. El error absoluto máximo de un
 número determina la cantidad k de cifras
 exactas y viceversa.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   25

---

<!-- Page 26 -->

Error Relativo y Cifras Exactas
Supongamos que el número x = mantisa*10exp
tiene k cifras exactas.
Como la mantisa de x tiene k-1 cifras decimales
exactas, entonces
                                                        −(k−1)
                              Δ(m) ≤ 0.5⋅10

   Por lo tanto el error absoluto de x es:

                                                   −(k−1)            exp
                        Δ( X ) ≤ 0.5⋅10                      ⋅10

Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2019   26

---

<!-- Page 27 -->

Error Relativo y Cifras Exactas
  Por lo tanto, la cantidad k de cifras exactas
  puede ser expresada en función de su
  error relativo como:

                                                        −(k−1)            exp
             |X −x|   0.5⋅10     ⋅10
     δ( X )=        =          exp
                                                                                =δ X
               |x|        m⋅10
    O escrito de otra forma:

                                                         −k
                                  Δ( x) ≤ 5⋅10 ⋅|m|

Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2019            27

---

<!-- Page 28 -->

Dígitos Significativos Exactos
   Ejemplo: ¿Cuántos dígitos significativos exactos
   tiene el nro. aproximado 2.7183 con respecto al
   valor exacto 2.71828182845904 ?

          |2,71828182845904−2,7183|           −6
   δ( x)=                           =6,7536⋅10
               2,71828182845904

  Por lo tanto, podemos ver que :
                                                   −6                     −5
                   δ (x) = 6,7536⋅10                       < 5⋅10

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019        28

---

<!-- Page 29 -->

Error de Representación

     No siempre es posible almacenar en una
     computadora los valores exactos.
     La representación aproximada de los valores
     exactos se suele denominar números de
     máquina.
     La diferencia entre el valor exacto y su
     representación se denomina error inherente
     a la representación, ó simplemente error de
     representación.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   29

---

<!-- Page 30 -->

Error de Representación

            Representación de los Números Reales


-∞                                              0                                         +∞


          Representación Numérica en Computadora
                                  Mínimo                 Mínimo
                                  Negativo               Positivo




                                                    0

      Máximo                              Valores                              Máximo
      Negativo                         Representados                           Positivo

Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2019               30

---

<!-- Page 31 -->

Representación de Números en Computadora

  Ejemplo:
  Una variable de tipo REAL de 4 bytes (32 bits),
  posee los siguientes rangos:

  Máximo Positivo: 3.4028235E+38
  Máximo Negativo: -3.4028235E+38

  Mínimo Positivo:                              1.1754944E-38
  Mínimo Negativo:                             -1.1754944E-38

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   31

---

<!-- Page 32 -->

Representación Numérica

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

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   32

---

<!-- Page 33 -->

Números en Punto Flotante

     Un número de máquina consta de 3 partes:

          SIGNO
          EX)PONENTE
          MANTISA



    SIGNO EX)PONENTE                         MANTISA




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   33

---

<!-- Page 34 -->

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
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   34

---

<!-- Page 35 -->

Conversión de Decimal a Binario
Conversión de un número decimal con |x| < 1
al sistema binario. Ejemplo: x = 0.125
                                       0.125
                                        x2
                                       0.25
                                        x2
                                       0.5
                                        x2
                                       1.0
                                  -1            -2              -3
         (0.001)2 = 0x2 + 0x2 + 1x2 =
                = 0 + 0 + 0.125 = (0.125)10
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2019   35

---

<!-- Page 36 -->

Conversión de Decimal a Binario
 No siempre un nro. decimal exacto puede convertirse
 en un nro. binario exacto. Ejemplo: x = 0.1
               0.1                                                      Continúo con la
                x2                   Continúo con la
                                                                        parte fraccionaria

               0.2                   parte fraccionaria                      0.2
                x2                         0.6                               x2
               0.4                          x2                               0.4
                x2                         1.2                               x2
               0.8                                                           0.8
                X) 2                                                         x2
               1.6                                                           1.6
         (0.1)10 = (0.000110011001100......)2           Número Binario Periódico


Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2019                    36

---

<!-- Page 37 -->

Error de Representación Numérica
El 25 de febrero de 1991, durante la guerra del Golfo, una batería de misiles Patriot
norteamericanos en Dharan (Arabia Saudita) no logró interceptar un misil Scud iraquí.
Como consecuencia murieron 28 soldados norteamericanos.
La causa: La acumulación de errores numéricos relacionados con la representación
numérica del tiempo transcurrido.




Como la batería llevaba más de 100 horas en actividad, este error acumulado produjo
una diferencia de 0.34seg, en la determinación del tiempo, lo que a la velocidad de
6000 km/h que viaja el misil representa una diferencia de medio kilómetro con respecto
a la posición del objetivo.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019              37

---

<!-- Page 38 -->

Representación Normalizada IEEE-754
Representación del valor 0.15625, según el IEEE-754 Floating Point Numbers Standard

                      SIGNO                             ( EXPONENTE−127)
            (−1)              ∗(1.MANTISA)2∗2

                     0             124−127
           −1 ∗1.012∗2

                                   −3  1.25
               1∗1.2510∗2          =      =0.15625
                                           8

  SIGNO EX)PONENTE                          MANTISA




Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2019         38

---

<!-- Page 39 -->

Representación Normalizada IEEE-754
Representación del valor -118.625, según el IEEE-754 Floating Point Numbers Standard

           SIGNO                               EXPONENTE−127 
 −1              ∗1.MANTISA 2∗2

            1                           133−127
   −1 ∗1.1101101012∗2

                                       6
  −1∗1.85351562510∗2 =1.853515625∗64=−118,625


 SIGNO EX)PONENTE                            MANTISA




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019            39

---

<!-- Page 40 -->

Representación de ±∞ y NaN
Ciertas operaciones pueden producir
resultados particulares:

     Un valor ±∞ se representa con el máximo
     exponente y todos los bits de la mantisa
     iguales a cero.

     Un valor NaN (Not a Number) se representa
     con el máximo exponente y al menos un bit
     de la mantisa distinto de cero.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   40

---

<!-- Page 41 -->

NaN - Not a Number

Existen tres casos de operaciones
que generan NaN:

      Operaciones en las que al menos un
      operando es un NaN.

      Indeterminaciones

      Operaciones con números reales que dan
      como resultado un valor complejo.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   41

---

<!-- Page 42 -->

NaN - Indeterminaciones
      Las divisiones 0/0 y ±∞/±∞
      Las multiplicaciones 0×±∞ y ±∞×0
      Las sumas ∞ + (−∞), (−∞) + ∞ y las restas
      equivalentes.
      El standard, posee además funciones
      alternativas para el cálculo de potencias:
      La función pow standard y el exponente
      entero pown definen 00, 1∞, and ∞0 as 1.
      La función powr define a las tres formas
      indeterminadas anteriores como operaciones
      inválidas y por lo tanto retorna NaN.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   42

---

<!-- Page 43 -->

NaN - Operaciones con Reales
 Operaciones con Reales que dan como
 resultado un valor complejo:

     La raíz cuadrada de un número negativo.

     El logaritmo de un número negativo.

     La inversa del seno ó coseno de un número
     que es menor que −1 ó mayor que +1.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   43

---

<!-- Page 44 -->

Errores en Adiciones y Sustracciones
Para sumar (o restar) números en punto flotante, se
igualan los exponentes, se suman (o restan) las
mantisas, y finalmente, se normaliza el resultado (se
representa nuevamente como número en punto
flotante).

Si se suman dos números en punto flotante, cuyas
magnitudes son muy diferentes, el menor de ellos,
prácticamente no es tenido en cuenta.

Si se restan dos números en punto flotante, cuyas
magnitudes son muy similares, la representación del
resultado es prácticamente cero.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   44

---

<!-- Page 45 -->

Error en la Adición
Ejemplo:
Sumar los números 0.7489x101 y 0.5234x10-5 y
expresar el resultado en el mismo formato. Para
simplificar, utilizaremos un formato decimal, en punto
flotante normalizado con mantisa de 5 dígitos.

 fl( x+ y) = fl ( x)+fl ( y)=
                            1                1
           = 0.74890 x 10 + 0,0000005234 x 10 =
                               1
           = 0.7489005234 x 10 =
                            1
           = 0.74890 x 10
                                                        Adición Insignificante

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019          45

---

<!-- Page 46 -->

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

                                           Sustracción Catastrófica
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   46

---

<!-- Page 47 -->

Error en la Sustracción
 Sin embargo si calculamos la raíz X2 a partir del valor
 obtenido para X1

  Con la expresión obtenida al despejar X2 de la ecuación
  original :
                             c
                      x 2=
                           a . x1

  Obtenemos estos valores que son mucho más
  exactos :

                                  X1 = 100000.00
                                  X2 = 0.00001000000

Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2019   47

---

<!-- Page 48 -->

Errores en la Multiplicación y el Cociente
 Para multiplicar (o dividir) números en punto flotante,
 se multiplican (o dividen) las mantisas, se suman (o
 restan )los exponentes, y finalmente, se normaliza el
 resultado (se representa nuevamente como número en
 punto flotante).

La multiplicación de un número por otro de gran
magnitud produce una amplificación del error existente
en el primero.

El cociente de un número por otro muy pequeño
también produce una amplificación del error. En
ambos casos el error de representación aumenta
considerablemente.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   48

---

<!-- Page 49 -->

Error producido al calcular una Función


 Se dice que el cálculo del valor de una función f(x)
 está bien condicionado (o es numéricamente
 estable), si la exactitud hallada en el valor calculado
 f(x) es aproximadamente igual a la de x.


 En caso contrario, se dice que el cálculo del valor de
 una función está mal condicionado, o bien que f(x)
 está mal condicionada.




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   49

---

<!-- Page 50 -->

Nro. de Condición de una Función
El error relativo de una función es proporcional al
error relativo de la variable:

                             ∣δ f ( X )∣≈C∗∣δ X∣

 Siendo el Número de Condición C:

                               ∣X∗f '  X ∣
                             C=
                                 ∣f  X ∣


Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2019   50

---

<!-- Page 51 -->

Condicionamiento de una Función
 ¿Qué variación porcentual en f(x) = ex resultará de un
 cambio del 1% en x ?


 Para x = 0,1; x = 10 y x = -10


     x                ex          0,01x          ex+0,01x             δ(eX)   %
   0,1         1,1051709          0,001       1,1062766 0,0010005 0,10%
    10         22026,466           0,1        24343,009 0,1051709 10,52%
   -10         4,54E-005          -0,1        4,11E-005 0,0951626 9,52%


Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2019         51

---

<!-- Page 52 -->

Nro. de Condición de una Función

Número de condición de ex (para x = 10):

                                                         X
                     ∣X⋅f ' ( X )∣ ∣10⋅e ∣
                   C=             =    X
                                          =10
                       ∣f ( X )∣     ∣e ∣


 Por lo tanto:


    ∣δ f ( X )∣≈C⋅∣δ X∣=10⋅∣0.01∣=0.1≈10 % de X

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   52

---

<!-- Page 53 -->

Lenguaje FORTRAN

     FORTRAN es un lenguaje de programación de
     alto nivel de propósito general, procedural e
     imperativo, que está especialmente adaptado
     para el cálculo numérico y la computación
     científica.

     Su nombre hace referencia al Mathematical
     Formula Translating System, desarrollado
     originalmente por IBM en 1957 para el equipo
     IBM 704. Siendo ampliamente utilizado desde
     entonces, en aplicaciones científicas y de
     Ingeniería.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   53

---

<!-- Page 54 -->

John Backus

     John Backus (Filadelfia, 3
   de diciembre de 1924 -
   Oregón, 17 de marzo de
   2007) dirigió el proyecto de
   IBM que dió origen al
   Lenguaje FORTRAN.

     En 1977 ganó el Turing
   Award por sus trabajos en
   sistemas de programación
   de alto nivel, en especial por
   su trabajo con FORTRAN.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   54

---

<!-- Page 55 -->

¿Por qué usar FORTRAN ?
   A diferencia de una aplicación como MATLAB™,
MATHCAD™, MATHEMATICA™, etc., un lenguaje de
programación como FORTRAN no depende de un único
fabricante, sino que existen muchas versiones disponibles.

  Posee una sintaxis muy similar a otros lenguajes conocidos
como PASCAL o C, pero está especialmente diseñado para
realizar cálculos numéricos intensivos con gran precisión.

  Existe una amplia variedad de bibliotecas de funciones que
resuelven diversas problemáticas de Ingeniería.

   Está disponible en diversas plataformas (Sistemas
Operativos), y se puede usar tanto en computadoras de
escritorio como en mainframes con procesamiento paralelo.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   55

---

<!-- Page 56 -->

Tipos de Datos en FORTRAN


          INTEGER
          REAL
          COMPLEX
          LOGICAL
          CHARACTER
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   56

---

<!-- Page 57 -->

CHARACTER

      El tipo de datos CHARACTER se utiliza por lo
      general para almacenar letras ó palabras.


      Si no se especifica el tamaño asume que se
      trata de un sólo caracter.


      Para almacenar palabras ó frases es necesario
      especificar la cantidad de caracteres, para
      reservar el espacio de memoria necesario.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   57

---

<!-- Page 58 -->

INTEGER

  El tipo de datos INTEGER se utiliza para
  almacenar valores enteros.

  Su rango de valores posibles está determinado
  por la cantidad de bytes establecida.

  Un INTEGER de 4 bytes (32 bits) puede
  almacenar valores dentro del rango de:



          –2147483648 a 2147483647

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   58

---

<!-- Page 59 -->

Operadores Intrínsecos
    Los operadores intrínsecos se utilizan para
    operar sobre los tipos de datos intrínsecos.


    ARITMETICOS:
         +                  -        *                        /           **
    SUMA RESTA PRODUCTO DIVISIÓN POTENCIA


    RELACIONALES:

                 .EQ. .NE. .GT. .GE. .LT. .LE.
                  ==   /=    >    >= < <=
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019        59

---

<!-- Page 60 -->

REAL

      El tipo de datos REAL se utiliza para almacenar
      valores reales.

      Un REAL de 4 bytes (32 bits) puede almacenar
      valores dentro del rango de:


      -3.4028235E+38 a -1.1754944E–38
                                      y de
         1.1754944E–38 a 3.4028235E+38

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   60

---

<!-- Page 61 -->

COMPLEX
    El tipo de datos COMPLEX se utiliza para
    almacenar números complejos.
    El mismo consiste en un par ordenado de
    números reales.
    FORTRAN está preparado para realizar
    operaciones complejas con este tipo de
    datos en forma totalmente transparente
    para el programador.                           (Veamos un Ejemplo)

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   61

---

<!-- Page 62 -->

Operaciones con datos COMPLEX

       "PARTE REAL DE (a) = "                           REAL(a)
       "CONJUGADO DE (a) = "                            CONJG(a)
       "a + b = "                 a+b
       "a - b = "                 a-b
       "a / b = "                 a/b
       "a^b = "                   a**b
       "SENO DE (b) = "                      SIN(b)
       "RAIZ CUADRADA DE (b) = "                             SQRT(b)
       "SENO HIPERBOLICO DE (a) = "                               SINH(a)
       "ARCO TANGENTE HIPERBOLICA DE (a) = " ATANH(a)

Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2019   62

---

<!-- Page 63 -->

PREGUNTAS ...




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   63

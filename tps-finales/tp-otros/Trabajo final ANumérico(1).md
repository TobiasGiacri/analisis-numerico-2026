<!-- Source: Trabajo final ANumérico(1).pdf -->

<!-- Page 1 -->

Resolución de un Sistema Isostático de Viga




Autores​: Garay Balsells, María del Pilar; García, Mariano Enrique;
García Iriart, Valentín; Garmendía, Nicolás

Materia: Análisis Numérico para Ingeniería

Profesores: Álvarez, Francisco; Lizarralde, Francisco

Fecha de entrega: 24 de diciembre de 2020

---

<!-- Page 2 -->

Índice


Introducción


   ●   Marco Teórico…………………………………………………………… 1

   ●   Objetivos.……………………………………………………………...... 5

   ●   Métodos a utilizar.…………………………………………………........ 6


Resolución del Enunciado


   ● Planteo del problema………………………………………………… 11

   ● Resolución en FORTRAN…………………………………………… 14

   ● Resultados…………………………………………………………….. 17


Conclusión…………………………………………………………………….. 18


Alternativas……………………………………………………………………. 19


Bibliografía…………………………………………………………………….. 20

---

<!-- Page 3 -->

Introducción


Marco Teórico


        Las estructuras isostáticas son aquellas que sus reacciones pueden ser

calculadas con las ecuaciones de la estática:


ΣF= 0


ΣM= 0


        Es decir, la sumatoria de las fuerzas en los planos (x, y, z) es igual a cero y la

sumatoria de los momentos en los planos (x, y, z) es igual a cero.


Viga Isostática


Características


        Flexión teórica de una viga apoyada-articulada sometida a una carga

distribuida uniformemente.




        El esfuerzo de flexión provoca tensiones de tracción y compresión,

produciéndose las máximas en el cordón inferior y en el cordón superior

respectivamente, las cuales se calculan relacionando el momento flector y el

                                                                                  ​   ​1

---

<!-- Page 4 -->

segundo momento de inercia. En las zonas cercanas a los apoyos se producen

esfuerzos cortantes. También pueden producirse tensiones por torsión, sobre todo

en las vigas que forman el perímetro exterior de un forjado.


       Aislando la viga de sus apoyos y sustituyendolos por sus respectivas

reacciones, particularmente llamadas Rb y Rc, la misma se representa como un

sólido sometido a la acción de un sistema de fuerzas, en el cual todas las cargas

son exteriores a la viga.


       Los datos a tener en cuenta son:


   ●   La carga (el peso y su distribución en la viga)

   ●   La longitud de la viga


       Las incógnitas son:


   ●   Las reacciones (R)

   ●   El cortante (V)

   ●   La flexión (M)


       Como fuerza cortante se entiende a la suma algebraica de todas las fuerzas

externas perpendiculares al eje de la viga que actúan a un lado de la sección

considerada. Esta es positiva cuando la parte situada a la izquierda de la sección

tiende a subir con respecto a la parte derecha.


       Por otro lado, el momento flexor es la suma algebraica de los momentos

producidos por todas las fuerzas externas a un mismo lado de la sección respecto a

un punto de la misma. Su valor es positivo cuando considerada la sección a la

izquierda tiene una rotación en sentido horario.



                                                                           ​   ​2

---

<!-- Page 5 -->

Ventajas de las estructuras isostáticas


   ● Las principales ventajas son su peso ligero y su alta resistencia a la

       corrosión. Se usa para revestimientos.


       Desventajas de las estructuras isostáticas


   ● Si los cálculos de una sección (viga), marco, etc... falla, la estructura se viene

       abajo al contrario con las hiperestáticas tienen una reserva para alcanzar el

       mecanismo de seguridad.

   ● En otras palabras más simples, las vigas isostáticas, son aquellas que solo

       tienen dos apoyos y están libremente apoyadas sobre estos.


Ecuación diferencial de la deformada de una viga recta


       La directriz de una viga recta de sección uniforme, sometida a una flexión

pura recta, se deforma según un arco de circunferencia cuya curvatura χ y radio de

curvatura ρ vienen dados por la expresión:


                                  χ = 1ρ = M /(EI)


       Donde M es el momento flexor, E es el módulo de Young e I es el momento

de inercia de la sección respecto al eje principal correspondiente. La fórmula

anterior se acepta como una aproximación en flexión simple (para momento flexor

variable, M=M(x), e incluso si la sección no es uniforme (para piezas de inercia

variable, I=I(x).


       Leonard Euler, al sentar las bases de la Teoría de curvas, demostró que el

radio de curvatura de una curva que se expresa en coordenadas cartesianas como



                                                                                ​   ​3

---

<!-- Page 6 -->

y=y(x) puede calcularse como una función ρ = ρ(x) , solución de la ecuación

diferencial:


                                         χ = 1ρ = [1+(yy)′′ 2 ]3/2
                                                           ′



donde    y ′ = (dy/dx), y ′′ = (d2 y/dx2 )   representan la primera y segunda derivada

respectivamente de la función y=y(x).


        En caso de considerar sólo pequeños desplazamientos y giros, el término

(y’)^2 es despreciable frente a la unidad y la curvatura puede aproximarse como:


                                              χ = 1ρ = y ′′




                                                                                ​   ​4

---

<!-- Page 7 -->

Objetivos


  ●   Obtener las reacciones de vínculo en los apoyos de una viga simplemente

      apoyada o empotrada

  ●    Obtener la ecuación del momento aplicado a lo largo de la viga

  ●    Resolver la ecuación de la elástica, dada por la siguiente ecuación

      diferencial:




                                                                        ​   ​5

---

<!-- Page 8 -->

Métodos a utilizar


       Se utilizarán los métodos numéricos vistos en la materia a lo largo del

cuatrimestre. Específicamente serán empleados los métodos de resolución de

EDO-PVI, principalmente el método de Runge-Kutta y de Euler.


       El método de Euler es de los más sencillos para el cálculo de ecuaciones

diferenciales, y su análisis del error es fácil de llevar a cabo. A pesar de esto, debe

reconocerse también que su solución acumula errores apreciables a lo largo del

proceso.


       Sea [a,b] el intervalo en el que queremos hallar la solución de un problema de

valor inicial y ′ = f (t, y ) con y (a) = y 0 tal que f satisface una condición de Lipschitz.

En lugar de encontrar una función derivable que sea solución del problema de valor

inicial, se construye un conjunto finito de puntos { (t k , y k ) }, aproximaciones de la

solución, es decir: y (t k ) ≈ y k . Para construir ese conjunto finito de puntos se eligen

las abscisas de los puntos, dividiendo el intervalo [a,b] en M subintervalos del mismo

tamaño usando la partición dada por los siguientes puntos:


                  t k = a + kh     para k = 0, 1, ..., M         con h = (b − a)/M


       El valor del incremento “h”               se denomina como el             tamaño de paso.

Resolviendo aproximadamente:


                         y ′ = f (t, y )   en [t 0 , t M ]   con y(t 0 ) = y 0


       Suponiendo que y(t), y’(t) e y’’(t) son continuas y usando el teorema de Taylor

para desarrollar y(t) alrededor de t = t 0 , para cada punto t existe un punto c 1 entre

t0y


                                                                                          ​   ​6

---

<!-- Page 9 -->

t tal que


                            y (t) = y (t 0 ) + y ′(t 0 )(t − t 0 ) + y ′′(c 1 )(t − t 0 )2 /2


        Al sustituir y ′(t 0 ) = f (t 0 , y (t 0 )) y        h=t1−t0             resulta una expresión para el

valor de y (t 1 )


                                y (t 1 ) = y (t 0 ) + hf (t 0 , y (t 0 )) + y ′′(c 1 )h2 /2


        Si el tamaño de paso h es suficientemente pequeño, se desprecia el término

que contiene a h^2 y se obtiene                    y (t 1 ) ≈ y 1 = y 0 + hf (t 0 , y 0 ) , nuestra aproximación

de Euler. El paso general del método resulta entonces:


               t k+1 = t k + h ,       y k+1 = y k + hf (t k , y k ) para k = 0, 1, ...., M − 1


        La precisión del método de Euler está dada por el siguiente teorema:


Sea y(t) la solución del problema de valor inicial:


                           y ′ = f (t, y )     en [t 0 , t M ]   con y(t 0 ) = y 0


        Si y (t) ∈ C 2 [t 0 , b] y {(t k , y k )} M
                                                  k=0 es la sucesión de aproximaciones generada

por el método de Euler, entonces


                                             |e | = |y(t ) − y | = O(h),
                                             | k| | k         k|



                              |e | = |y(t ) − y − hf (t , y )| = O(h2 ),
                              | k+1 | | k+1    k       k   k |



        El error al final del intervalo se llama error global final y viene dado por




                                                                                                       ​   ​7

---

<!-- Page 10 -->

E (y(b), h) = ||y(b)y M )|| = O(h)


       Este valor denota el comportamiento del error para tamaños de paso

diferentes y permite tener una idea del esfuerzo computacional a realizar para

obtener aproximaciones con la precisión deseada. Por ejemplo, reduciendo a la

mitad el tamaño de paso, cabe esperar que el error final global se reduzca también

a la mitad.


       Por otro lado, los métodos de Runge-Kutta se construyen a partir de un

método de Taylor, de orden N, de tal manera que el error global sea del mismo

orden O( hN ) pero se evite la evaluación de las derivadas parciales; lo que puede

conseguirse a cambio de evaluar, en cada paso, la función en varios puntos. Se

basa en la regla de Simpson de integración numérica que, al igual que éste, es de

orden 4


       Estos métodos pueden conseguirse para cualquier orden N, pero el que se

utilizará para este trabajo es el Método de Runge-Kutta de orden N=4 por su alta

precisión en la solución aproximada, es estable y fácil de programar. Aún más, los

métodos de orden superior conllevan un aumento del costo computacional que no

compensa la mayor exactitud. Si es necesario obtener mayor precisión, esto puede

lograrse a partir del uso de un menor tamaño de paso “h” o un método adaptativo.


       El método de cuarto orden de Runge-Kutta (RK4) simula la precisión del

método de la serie de Taylor de orden N=4 y consiste en calcular la aproximación

y k+1 de la siguiente manera:


                     y k+1 = y k + w 1 k 1 + w 2 k 2 + w 3 k 3 + w 4 k 4




                                                                            ​   ​8

---

<!-- Page 11 -->

con k1, k2, k3 y k4 de la forma:




                                       k 1 = h f (t k , y k ),


                             k 2 = h f (t k + a 1 h , y k + b 1 k 1 ),


                       k 3 = h f (t k + a 2 h , y k + b 2 k 1 + b 3 k 2 ),

                    k 4 = h f (t k + a 3 h , y k + b 4 k 1 + b 5 k 2 + b 6 k 3 ),


      Emparejando estos coeficientes con los del método de la serie de Taylor de

orden N=4 de manera que el error de truncamiento local sea de orden O( h5 ) Runge

y Kutta fueron capaces de obtener el siguiente sistema de 11 ecuaciones y 13

incógnitas:




      Por ello, se agregan dos condiciones adicionales para resolverlo:


                                                                                    ​   ​9

---

<!-- Page 12 -->

a 1 = 1/2        y       b2 =0


        Entonces los valores de la solución para las demás variables son


   a 2 = 1/2 ,   a3 =1,       b 1 = 1/2 ,       b 3 = 1/2 ,       b4 =0,      b5 =0,   b6 =1


                    w 1 = 1/6 ,    w 2 = 1/3 ,         w 3 = 1/3 ,     w 4 = 1/6


        Sustituyendo, se obtiene la fórmula para el método RK4 estándar, y a partir

del punto inicial (t 0 , y 0 ) se genera la sucesión de aproximaciones usando la fórmula

recursiva


                          y k+1 = y k + h(f 1 + 2f 2 + 2f 3 + f 4 )/6


donde


                                         f 1 = f (t k , y k )


                                  f 2 = f (t k + h2 , y k + h2 f 1 )


                                  f 3 = f (t k + h2 , y k + h2 f 2 )


                                  f 4 = f (t k + h , y k + h f 3 )




                                                                                         ​     ​ 10

---

<!-- Page 13 -->

Resolución del Enunciado


Planteo del problema


      En este caso se tomó una viga apoyada: sobre esta última hay una

distribución de carga que llega hasta los 2 extremos de la viga. Situado en los 2

extremos hay 2 apoyos, uno móvil y otro estático. Como lo mencionado

anteriormente, el objetivo es, en base a las condiciones del problema, obtener las

reacciones de vínculo en la viga y el momento aplicado a largo de ella.


Obtención de las reacciones de vínculo




      Para el cálculo de las reacciones, en caso de que estas no sean dato, debe

realizarse la sumatoria de momentos en un punto en particular y posteriormente la


                                                                           ​   ​ 11

---

<!-- Page 14 -->

sumatoria de fuerzas en el eje y, ambos ecuaciones igualadas a cero, con la

simplicidad de que no hay fuerzas laterales en la estructura y por lo tanto, no hay

reacción en el eje x.


       Con las reacciones ya calculadas, deben entonces calcularse los valores de

los cortantes en cada punto y posteriormente los momentos incógnita en dichos

cortes.




Obtención de la ecuación de momento


       Dada la complejidad del tema no se realizó ninguna operación para calcular

el momento o su ecuación, en su lugar, se empleó un valor real numérico para

simplificar en gran medida la resolución del enunciado.


       Lo que sí se puede afirmar es que en las secciones donde no se encuentre

una distribución de carga, la ecuación será de primer grado y su gráfico por lo tanto



                                                                              ​   ​ 12

---

<!-- Page 15 -->

será una recta. Caso contrario, si se presenta esa distribución de carga, la ecuación

de momento será de grado dos resultando gráficamente en una curva de tipo

parabólica.


Resolución de la ecuación elástica


      Para el cálculo de la ecuación de la elástica tomaremos el momento de

inercia y el módulo de Young (E) como ctes propias de cada material.

Particularmente se trabajarán los casos del hormigón, bronce y del acero.




      A continuación se encuentran las fórmulas para calcular las inercias

dependiendo el tipo de sección.


      Entre los momentos de inercia de las figuras planas, los más comunes para

este tipo de problemas son los de una viga de sección circular:

                                                          4
                                   I x = I y = π /4 * R


(círculo de radio R, respecto de cualquier eje que pasa por su centro de gravedad)


Y de sección rectangular:


                            I x = 1/12 * bh3    I x = 1/12 * b3 h


(rectángulo de base b y altura h, respecto a dos ejes paralelos a los lados del mismo

y que pasan por su centro de gravedad)



                                                                              ​   ​ 13

---

<!-- Page 16 -->

Resolución en FORTRAN


   Para utilizar los métodos de resolución de EDO 's se debe definir previamente las

condiciones de los vectores de variables y de derivadas, así como la cantidad de

ecuaciones en las que vamos a dividir la resolución. Al ser una ecuación diferencial

ordinaria de segundo orden, serán necesitadas 3 ecuaciones para resolverla

correctamente. Para este caso se declaró el siguiente vector de variables con los

siguientes valores iniciales:


        v(0)=0.      !x


        v(1)=0.      !y


        v(2)=0.      !y’


       Mientras que el arreglo que se utilizará para el cálculo de las derivadas será:


        vd(0)=1.


        vd(1)=v(2)



                                                                                ​   ​ 14

---

<!-- Page 17 -->

vd(2)=(M/(I*E))*(1.+(v(2))**2.)**(3./2.)


       A partir de estos vectores, e iterando se obtienen los distintos valores para

cada posición de la viga, los cuales al graficarlos muestran la forma de la elástica de

aquella.


       A continuación se presenta un ejemplo genérico para analizar el sentido físico

en FORTRAN del tema tratado, posteriormente se verán los distintos casos con los

diferentes materiales propuestos.


       Se toman como constantes E=2,70x10​9 ​kg*m​2​, ​I=4,3​x​10​-7 ​kg.m2​ y la viga es

de 5 m. El resultado es el siguiente:




       A partir del gráfico podemos ver la deformación en la viga producto de las

fuerzas aplicadas sobre la misma. El orden de los valores es bajo debido a la rigidez

de los materiales usados para la construcción de estas estructuras. Si ampliamos el

punto máximo de deflexión obtenemos lo siguiente:


                                                                                  ​   ​ 15

---

<!-- Page 18 -->

En este sector, podemos notar el error entre los tres métodos de resolución.

Vemos que las curvas producidas debido a Runge-Kutta y Euler Modificado tienden

a los mismos valores con pequeñas diferencias, mientras que el resultado arrojado

por Euler Simple difiere en un orden inferior a 1​x​10​-5​. Esto demuestra que para este

tipo de cálculos, este método puede llegar a resultados muy similares, con poco

error respecto a los otros, y por sobre todo con cálculos más sencillos.


       Luego del caso genérico, se evaluó con los 3 materiales para la construcción

de la viga mencionados anteriormente.


       Para todos los casos se utilizó un momento de forma variable con la siguiente

ecuación:


       M= F*(v(0)-(Xf/2.)) Kgf*m.


       Donde F es la carga distribuida a lo largo de la viga y Xf es el largo de la

misma.


                                                                                 ​   ​ 16

---

<!-- Page 19 -->

La viga era de 4m de largo y no poseía ningún voladizo, únicamente la carga

distribuida y sus respectivos apoyos. La inercia utilizada para los 3 casos es distinta,

tomando los siguiente valores:


I acero = 4x10−7 kg * m2     I bronce = 4.3x10−7 kg * m2      I hormigón = 5.6x10−7 kg * m2


Por otro lado las constantes elásticas (módulo de Young):


E acero = 1.1x1010 kgf /m2      E bronce = 1.2x1010 kgf /m2     E hormigón = 2.7x109 kgf /m2


Resultados


       Tanto para el acero, el bronce y el hormigón, sus respectivas gráficas

utilizando los 3 métodos (Euler Simple, Euler Modificado y RK4) no presentan mayor

diferencia, como era de esperar, dado lo explicado en el caso genérico. Al usar

datos distintos tanto en el momento de inercia como la constante E propia de cada

material, los resultados entre estos sí presentan una diferencia.


       Una vez resuelta la ecuación elástica con x método se obtiene la gráfica

característica de este tipo de problemas, en donde se puede ver en qué punto

aproximado se encuentra el punto máximo de deformación de la viga pudiendo así

responder a la consigna.


       Deformación máxima aproximada para cada elemento:


       Acero​: y= -2.27E-3 m


       Bronce​: y= -1.94E-3 m


       Hormigón​: y= -6.61E-3 m




                                                                                     ​   ​ 17

---

<!-- Page 20 -->

Vale aclarar que el paso “h” utilizado en todos los casos fue de 0.001. No se

tuvo en cuenta un gráfico del paso, ya que el h no fue modificado durante la

ejecución por lo que se asume que el paso era lo suficientemente correcto y no hizo

falta una corrección de paso en base a la tolerancia (de valor 0.005) y el respectivo

error del método.


                                   Conclusión


      En base a los gráficos resultantes, puede destacarse que el error obtenido

para los métodos de Euler Modificado y Runge Kutta no difieren en gran medida del

error obtenido para Euler simple. Esto nos da un indicio de que para casos en los

que se desee calcular la elástica de vigas isostáticas, cuyas deformaciones sean

pequeñas, es más conveniente el uso de éste último método, pues con un

mecanismo más sencillo y de menor esfuerzo computacional logra una efectividad

relativamente buena en comparación a otros métodos más exactos pero de mayor

complejidad en su programación.


      Por esta razón, si se busca mayor precisión, puede implementarse el Método

de Euler Simple con un paso más pequeño.


      Tanto la variación de los valores del momento de inercia ‘I’ como del módulo

de Young ‘E’, tomando diferentes secciones de viga como así también diferentes

materiales, no afecta en gran manera el desplazamiento o desviación de la viga

pues son tomados como valores constantes. Por su parte, diferentes ecuaciones

utilizadas de ‘M’ sí influyen en los cálculos del programa y consecuentemente en las

gráficas obtenidas.


                                  Alternativas


                                                                              ​   ​ 18

---

<!-- Page 21 -->

Por último, hay una variedad de softwares que podrían utilizarse para

resolver problemas de un tipo similar al de este caso y/o emplear métodos

numéricos como por ejemplo, Euler.


      Se presentan los siguientes softwares:


   ● Scilab: las características de Scilab incluyen análisis numérico, visualización

      2D y 3D, optimización, análisis estadístico, diseño y análisis de sistemas

      dinámicos, procesamiento de señales, e interfaces con Fortran, Java, C y

      C++.

   ● Midas Gen: destinado al análisis y diseño de edificaciones y estructuras

      generales. Tiene una interfaz de usuario intuitiva, gráficos modernos y un

      potente algoritmo de solución.

   ● ETABS: Es un software destinado al análisis estructural y dimensionamiento

      de edificios. Este mismo permite diseñar una viga, añadir apoyos, carga

      puntual, fuerzas. Asimismo, nos da un paneo de los momentos que

      interactúan en la misma, o por ejemplo la deflexión resultante de la elástica.




Bibliografía




                                                                               ​   ​ 19

---

<!-- Page 22 -->

● Métodos Numéricos con MATLAB; Au.: John H. Mathews, Kurtis D. Fink; Ed.:

   Prentice Hall

● Métodos Numéricos; Ed.: Universidad Politécnica de Valencia

● Mecánica de estructuras, Libro 2, Métodos de análisis; Au.: Miguel Cervera

   Ruiz, Elena Blanco Díaz; Ed.: UPC

● Curso Estructuras I, Elementos sometidos a flexión: vigas isostáticas;

   Universidad de Chile, Facultad de Arquitectura y urbanismo, Dpto Ciencias de

   la construcción




                                                                        ​   ​ 20

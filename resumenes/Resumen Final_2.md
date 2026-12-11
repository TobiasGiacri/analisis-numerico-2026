<!-- Source: Resumen Final_2.pdf -->

<!-- Page 1 -->

Resumen Analisis Numérico 2°
                    Parcial
Indice
Introducción..........................................................................................................................................3
   ¿Cual es el objetivo?........................................................................................................................3
   ¿Que se estudia?...............................................................................................................................3
   Precisión y Exactitud.......................................................................................................................3
   Tipos de Error..................................................................................................................................3
      Error Absoluto.............................................................................................................................3
      Error de Truncamiento................................................................................................................3
      Error de Redondeo......................................................................................................................4
      Cifras Significativas....................................................................................................................4
      Error Absoluto y Cifras Exactas..................................................................................................4
      Error de Representación..............................................................................................................4
      Errores en Adiciones y Sustracciones.........................................................................................5
      Errores en la Multiplicación y el Cociente..................................................................................5
      Error producido al calcular una Función.....................................................................................5
      Nro. de Condición de una Función.............................................................................................5
   Representación Numérica................................................................................................................5
   Representación Normalizada IEEE-754..........................................................................................6
      ±∞ y NaN....................................................................................................................................6
Ecuaciones Diferenciales Ordinarias....................................................................................................7
   ¿Cuando se utiliza?..........................................................................................................................7
   EDO.................................................................................................................................................7
      Solución numérica.......................................................................................................................7
   Serie de Taylor.................................................................................................................................7
      Error en la Serie de Taylor..........................................................................................................8
   Euler Simple....................................................................................................................................8
      Representación grafica................................................................................................................8
      Influencia del valor de h..............................................................................................................9
   Euler Modificado.............................................................................................................................9
      Error local...................................................................................................................................9
      Representación grafica................................................................................................................9
   Error Local y Global......................................................................................................................10
   Metodos de Runge-Kutta...............................................................................................................10
   Euler Mejorado..............................................................................................................................10
   Runge-Kutta (4to Orden)...............................................................................................................11
      Orden de los errores..................................................................................................................11
      Estabilidad.................................................................................................................................11
   Runge-Kutta-Fehlberg...................................................................................................................11
   Ajuste de paso h.............................................................................................................................12
      Estimación del error..................................................................................................................12
   Estrategia de ajuste 1.....................................................................................................................12
      Ventajas.....................................................................................................................................12
      Desventajas...............................................................................................................................12
   Estrategia de ajuste 2.....................................................................................................................13
      Ventajas.....................................................................................................................................13

---

<!-- Page 2 -->

Desventajas...............................................................................................................................13
Solución de Ecuaciones no Lineales..................................................................................................14
  Métodos Cerrados..........................................................................................................................14
     Bisección (o Bolzano)...............................................................................................................14
        Error relativo porcentual......................................................................................................14
        Error prospectivo..................................................................................................................14
  Metodos Abiertos...........................................................................................................................15
     Iteración simple de Punto Fijo (o Punto Fijo a secas)...............................................................15
        Error aproximado.................................................................................................................15
        Convergencia........................................................................................................................16
     Punto Fijo Sistematico..............................................................................................................16
     Newton-Raphson.......................................................................................................................16
        Criterio de terminación y estimación de errores..................................................................16
        Desventajas...........................................................................................................................17
        Convergencia........................................................................................................................17
Ecuaciones Diferenciales en Derivadas Parciales..............................................................................18
  Método de diferencias finitas.........................................................................................................19
  Ecuaciones Diferenciales Elipticas................................................................................................20
     Ecuación de Laplace en diferencias finitas...............................................................................20
     Condiciones de Contorno..........................................................................................................20
        Dirichlet................................................................................................................................20
        Neumann..............................................................................................................................20
        Mixtas...................................................................................................................................21
     Consideraciones........................................................................................................................21
     Mejoras de Precisión.................................................................................................................21
        Sobrerelajación.....................................................................................................................21
     Estimaciones de las condiciones iniciales.................................................................................21
  Ecuaciones Diferenciales Parabolicas...........................................................................................22
     Ecuación de conducción del calor.............................................................................................22
        Condiciones iniciales............................................................................................................22
     Método Explicito.......................................................................................................................22
        Convergencia y Estabilidad..................................................................................................23
     Metodo Implicito (Cranck-Nicholson)......................................................................................23
     Comparación.............................................................................................................................23
  Ecuaciones Diferenciales Hiperbolicas.........................................................................................24

---

<!-- Page 3 -->

Introducción
¿Cual es el objetivo?
        El Análisis Numérico nos permite abordar aquellos problemas que son extremadamente
complicados, cuando no imposibles de resolver en forma analítica.
          El principal objeto de estudio consiste en analizar diferentes métodos de resolución, para
elegir el más adecuado para resolver cada problema en particular, y así lograr una solución con la
exactitud requerida.


¿Que se estudia?
       En el Análisis Numérico es muy importante el estudio de los errores, ya sean estos, de
modelado, de representación ó inherentes a los métodos aplicados.
        La elección del algoritmo y del modelo matemático tienen gran influencia en el proceso
de cálculo y en el modo en que debemos interpretar los resultados obtenidos.


Precisión y Exactitud
   •   Precisión: Un valor es preciso cuando su dispersión con respecto a otros valores similares
       que representan dicho valor es baja. Se refiere a qué tan cercanos se encuentran, unos de
       otros, diversos valores calculados o medidos.
   •   Exactitud: Un valor es exacto cuando su diferencia con el valor real es prácticamente nula.
       Se refiere a qué tan cercano está el valor calculado o medido del valor verdadero.


Tipos de Error
   •   Error de formulación del Modelo Matemático.
   •   Error inherente al algoritmo (Error sistemático).
   •   Error de redondeo o truncamiento.
   •   Error de representación numérica.
   •   Error de las operaciones (Error de propagación).

Error Absoluto
       Dado un número exacto x y un número aproximado X, el cual difiere ligeramente de x,
llamamos error absoluto Δ X a: Δ ( X )=|x− X|≤Δ x donde Δ x es la cota de error absoluto.

Error de Truncamiento
         Los errores de truncamiento representan la diferencia entre una formulación matemática
exacta de un problema y su aproximación obtenida por un método numérico.

---

<!-- Page 4 -->

Error de Redondeo
         Los errores de redondeo se deben a que la computadora tan sólo representa cantidades con
un número finito de dígitos. Redondear un número x> 0 en el dígito 10−d consiste en truncar
el valor x+ 0,5∗10−d . Si x< 0 al redondear quedará como −|x| redondeado.

Cifras Significativas
   •   El dígito más significativo de un número real x no nulo, es el dígito no nulo más a la
       izquierda de su expansión decimal.
   •   Todos los dígitos, incluyendo los ceros a la derecha del dígito más significativo, son
       significativos y el último desplegado se llama dígito menos significativo.
   •   Los ceros a la izquierda del dígito más significativo, no son significativos.

Error Absoluto y Cifras Exactas
          Definición: Si X es un valor aproximado de un valor exacto x, se dice que X aproxima a x
hasta el k-ésimo dígito significativo, si:

          Δ ( X )=|X−x|≤0,5∗10−k =Δ x

        Por lo tanto, se dice que X posee k cifras exactas. El error absoluto máximo de un número
determina la cantidad k de cifras exactas y viceversa.

        Supongamos que el número          x=mantisa∗10 exp tiene k cifras exactas.
        Como la mantisa de x tiene k −1 cifras decimales exactas, entonces:

          Δ(m)≤ 0,5∗10−(k −1 )
        Por lo tanto el error absoluto de x es:

          Δ( X )≤ 0.5 ⋅ 10−(k −1)∗10exp
          Por lo tanto, la cantidad k de cifras exactas puede ser expresada en función de su error
relativo como:
                 |X−x| 0,5∗10−(k−1)∗10 exp
          δ ( X)=      =                   = δx
                   |x|     m∗10exp

        O escrito de otra forma: δ (x )≤5∗10−k ∗|m|

Error de Representación
   •   No siempre es posible almacenar en una computadora los valores exactos.
   •   La representación aproximada de los valores exactos se suele denominar números de
       máquina.
   •   La diferencia entre el valor exacto y su representación se denomina error inherente a la
       representación, ó simplemente error de representación.

---

<!-- Page 5 -->

Errores en Adiciones y Sustracciones
         Para sumar (o restar) números en punto flotante, se igualan los exponentes, se suman (o
restan) las mantisas, y finalmente, se normaliza el resultado (se representa nuevamente como
número en punto flotante).
        Si se suman dos números en punto flotante, cuyas magnitudes son muy diferentes, el
menor de ellos, prácticamente no es tenido en cuenta.
         Si se restan dos números en punto flotante, cuyas magnitudes son muy similares, la
representación del resultado es prácticamente cero.

Errores en la Multiplicación y el Cociente
        Para multiplicar (o dividir) números en punto flotante, se multiplican (o dividen) las
mantisas, se suman (o restan) los exponentes, y finalmente, se normaliza el resultado (se representa
nuevamente como número en punto flotante).
         La multiplicación de un número por otro de gran magnitud produce una amplificación del
error existente en el primero.
         El cociente de un número por otro muy pequeño también produce una amplificación del
error. En ambos casos el error de representación aumenta considerablemente.

Error producido al calcular una Función
          Se dice que el cálculo del valor de una función f (x) está bien condicionado (o es
numéricamente estable), si la exactitud hallada en el valor calculado f (x) es aproximadamente
igual a la de x.
        En caso contrario, se dice que el cálculo del valor de una función está mal condicionado, o
bien que f (x) está mal condicionada.

Nro. de Condición de una Función
        El error relativo de una función es proporcional al error relativo de la variable:
          ∣δ f ( X) ∣≈ C ∗ ∣δ X ∣
        Siendo el Número de Condición C:
              |X ∗ f ' (X )|
          C=
                |f (X )|

Representación Numérica
   •   Los números reales se almacenan en la computadora en forma binaria, como números de
       punto flotante. (Signo, Mantisa y Exponente)
   •   Actualmente la mayoría de las computadoras representa los valores numéricos de acuerdo a
       la definición del IEEE-754 Floating Point Numbers Standard.
   •   Un número real de simple precisión ocupa 32 bits, mientras que uno de doble precisión
       ocupa 64 bits de memoria.

---

<!-- Page 6 -->

Representación Normalizada IEEE-754
           Representación del valor 0.15625, según el IEEE-754 Floating Point Numbers Standard

             (−1)signo∗(1. MANTISA)2∗2(exponente−127)

±∞ y NaN
           Un valor ±∞ se representa con el máximo exponente y todos los bits de la mantisa iguales
a cero.
        Un valor NaN (Not a Number) se representa con el máximo exponente y al menos un bit
de la mantisa distinto de cero.
           Existen tres casos de operaciones que generan NaN:
   •      Operaciones en las que al menos un operando es un NaN.
   •      Indeterminaciones
   •      Operaciones con números reales que dan como resultado un valor complejo.

---

<!-- Page 7 -->

Ecuaciones Diferenciales Ordinarias
¿Cuando se utiliza?
        Se sabe que la derivada de una función desconocida está representada por una determinada
expresión.
         Sólo se conoce el valor de dicha función desconocida    y ( x) , en un punto determinado.


EDO
         Una ecuación diferencial ordinaria, es una ecuación que contiene derivadas con respecto a
una sola variable independiente.
        Muchos problemas de Ingeniería se modelan con Ecuaciones Diferenciales Ordinarias
(EDO), por lo que es de gran importancia hallar su solución.
         Solución Analítica: Algunos de los métodos generales de resolución de ecuaciones
diferenciales ordinarias lineales que permiten encontrar soluciones analíticas utilizan separación de
variables, Series de Taylor, etc.
         Solución Numérica: Algunos de los métodos para resolver numéricamente ecuaciones
diferenciales, son los métodos de Runge-Kutta, los métodos multipaso y los métodos de
extrapolación.
        Las EDOs son ecuaciones diferenciales en las cuales, todas las variables dependientes son
funciones de una sola variable independiente.
         Una EDO de orden n explícita, donde n es el orden de la máxima derivada, con variable
                      dn y             dy        d n−1 y
independiente x es:        =f (x , y ,    , ...,         )
                      dx n             dx        dx n−1
         Una EDO de orden n puede transformarse en un sistema de ecuaciones de primer orden.

Solución numérica
          La solución numérica se utiliza cuando no es posible o es extremadamente difícil obtener
la integral de f (x , y ) .
         Encontrar la solución numérica de una ecuación diferencial implica encontrar un conjunto
de valores funcionales.
        Cuando se halla la solución numérica, NO se obtiene una expresión funcional de la forma
  y=f (x) , sino un conjunto de valores numéricos.


Serie de Taylor
          Si bien no puede considerarse estrictamente como un método numérico, constituye la base
del desarrollo de muchos métodos numéricos de resolución de EDO PVI, como los denominados
métodos de RUNGE-KUTTA.

---

<!-- Page 8 -->

y ' ' (x 0 )(x−x 0)2 y ' ' '( x0 )(x−x 0 )3
           y (x)= y ( x 0)+ y ' (x 0 )( x−x 0 )+                     +                       +.. .
                                                            2!                   3!
        Y si definimos h=( x – x) , nos queda:

                                            y ' '( x0 )h2 y ' ' '( x 0 )h3
           y (x)= y ( x 0)+ y ' (x 0 ) h+                +                 +...
                                                 2!              3!

Error en la Serie de Taylor
                                        y ' ' ( x0 ) h2 y ' ' ' (x 0 )h3
           y (x)= y (x 0)+ y '(x 0 ) h+                +                 + ERROR por lo tanto:
                                              2!               3!

                 y (v ) ( ξ )h5
          ERROR=                para 0< ξ < h
                       5!
        En forma general, tomando hasta el término de hn de la serie:

                 y (n +1) ( ξ ) hn+ 1
          ERROR=                      para 0< ξ <h
                     (n+1)!
        El error disminuye al reducir el h.

        Sin embargo, no es posible calcular y(n +1) (ξ) pues se desconoce el valor de ξ y no
siempre es posible acotar la derivada en el intervalo [0 ,h ] , pues sólo se conoce su valor en x0.
          La serie de Taylor puede truncarse cuando los términos restantes no poseen cifras
significativas con respecto a la precisión establecida, pues no contribuyen al valor final.


Euler Simple
        Se obtiene a partir de los dos primeros términos de la Serie de Taylor.




   •   Es un método sencillo.

   •   Es necesario utilizar un valor pequeño de h para lograr cierta exactitud. Error local O(h2 ) .
   •   El error global aumenta a medida que nos alejamos del valor inicial.

Representación grafica
         Se utiliza la pendiente que pasa por el extremo izquierdo del intervalo:                    y ' n=f ( x n , y n )
para determinar el incremento de la función.

---

<!-- Page 9 -->

Influencia del valor de h
        La exactitud de la solución numérica aumenta a medida que el paso h disminuye.
         Los métodos basados en la fórmula de Taylor usan una técnica que consiste en dividir por
2 el paso h (h = h/2) y comparar ambas soluciones obtenidas.


Euler Modificado
        Se obtiene a partir de los tres primeros términos de la Serie de Taylor.

                                  h2∗y n ' ' h3∗y n ' ' ( ξ )
          y n+1 = y n+ h∗y ' n+             +                 ; x 0 < ξ < x n+ h
                                    2!          3!
                                                                                        y ' n +1− y ' n
        Sustituimos la derivada segunda por su aproximación en diferencias. y n ' ' ≈
                                                                                               h

Error local
                         h∗y ' n+ 1− y ' n      3
          y n+1 = y n+                     +O( h )
                                2
        El error local es del orden de h3
         Se obtiene una mejora en la exactitud con respecto de Euler Simple, considerando en el
cálculo, el promedio de dos derivadas, en lugar de considerar una sola.
          La derivada en el extremo derecho del intervalo se calcula en función del valor estimado
de   y n+1 . Este valor se estima por medio del método de Euler Simple.

Representación grafica
        Se utiliza el promedio de las pendientes que pasan por ambos extremos del intervalo para
determinar el incremento de la función.

---

<!-- Page 10 -->

Error Local y Global
     •   Error Local: Es el error que se produce en cada paso. Por lo tanto se considera que el valor
         previo es un valor exacto.
     •   Error Global: Es el error acumulado en n pasos. En este caso se trata de la diferencia entre el
         valor calculado luego de n pasos y el valor exacto.


Metodos de Runge-Kutta
         Escribimos el incremento de y como un promedio ponderado de dos estimaciones de Δy, ay, a
las que denominamos K1 y K2.
            y n+1 = y n+ a∗K 1+b∗K 2

           siendo:
            K 1=h∗f ( x n , y n )

            K 2=h∗f (x n+ α∗h , y n+ β∗K 1 )

          El problema consiste en encontrar un esquema para determinar los valores de a, b, α y y y
β.
          A través de un proceso matematico que no interesa, se consigue que:
            a+b=1 ; α∗b=1/2; β∗b=1/2
         Y como tenemos 3 ecuaciones y cuatro incógnitas, podemos elegir arbitrariamente uno de
los valores y calcular los restantes.
          Por ejemplo, si elegimos a=1/2 obtenemos: b=1/2 y α=β=1.
          Estos valores conducen a la fórmula del método de Euler Modificado ó Método de Heun


Euler Mejorado
          Otra variante se logra si elegimos el valor b=1 y obtenemos:
          a=0 y α=β=1/2.
          Estos valores conducen a la fórmula del método de Euler Mejorado:

---

<!-- Page 11 -->

~               h
           y    1   = y n + ∗f (x n , y n )
             n+
                2
                           2

                                  h
           y n+1 = y n+ h∗f (x n + , ~
                                     y )
                                  2 n+ 12


Runge-Kutta (4to Orden)
         A medida que el orden del método aumenta, también aumenta la complejidad matemática
de la deducción del mismo ya que deben considerarse más términos de la Serie de Taylor.

        Por ejemplo, si consideramos los términos hasta        (h4 )   obtendremos un sistema de 11
ecuaciones y 13 incógnitas.
         De la misma forma que en el caso de 2do. Orden, si se tienen menos ecuaciones que
incógnitas, es necesario elegir arbitrariamente dos valores, para poder determinar los valores de los
coeficientes.

Orden de los errores
         Este método tiene un Error Local del orden de    (h5 ) y un Error Global del orden de
 (h4 ) . Si comparamos con los métodos de 2do. Orden, se observa una importante mejora.
         De la misma forma que en el caso de 2do. Orden, como se tienen menos ecuaciones que
incógnitas, es necesario elegir arbitrariamente dos valores, para poder determinar los valores de los
coeficientes.

Estabilidad
        Dependiendo del paso h que vayamos a elegir, este va a desestabilizar o no nuestro
método, por lo que en algunos casos es conveniente analizar este paso y reducirlo para que
mantenga el error local por debajo de una cota preestablecida de tolerancia.
         Esto nos permite no introducir tanto error a medida que iteramos, aunque vamos a seguir
introduciendo error, no solo por debajo de la cota preestablecida, sino por que el calculo del error se
realiza con la iteración actual y dos iteraciones con paso h/2, por lo que siempre estamos agregando
algo mas de error.


Runge-Kutta-Fehlberg
         La idea básica consiste en calcular dos estimaciones de Runge-Kutta de diferente orden
para calcular el nuevo valor de la función.
         La diferencia entre las dos estimaciones puede utilizarse para estimar el error en el método
de orden menor.
         Por ejemplo, en Runge-Kutta-Merson se calcula la diferencia entre una estimación de
5to.orden y una de 4to.
         En cambio en Runge-Kutta-Fehlberg, se realizan 6 evaluaciones funcionales por iteración
y se calcula una estimación del error.

---

<!-- Page 12 -->

El método de Runge-Kutta de orden 6to. También conocido como método de Runge-Kutta-
Fehlberg, incorpora una fórmula para la estimación del error en cada paso.


Ajuste de paso h
        La exactitud de los métodos numéricos de resolución de ecuaciones diferenciales depende
fuertemente del paso h elegido.
        Existen diferentes estrategias para ajustar automáticamente el paso h y de esta forma
mantener el error de la solución por debajo de una cierta tolerancia establecida.

Estimación del error
         En aquellos métodos que no tienen una fórmula específica para la estimación del error, es
posible estimarlo por medio de la diferencia del valor calculados con un paso de avance h y del
obtenido al avanzar dos pasos h/2.




Estrategia de ajuste 1
   •   Se calcula el valor   y n+1 utilizando un paso de avance h.

   •   Se calcula el valor   y n+1 utilizando dos pasos de avance h/2.

   •   Si el valor absoluto de la diferencia entre ambos valores es mayor a la tolerancia establecida,
       entonces se establece h/2 como nuevo valor de h y se vuelve al paso 1.
   •   Si el valor absoluto de la diferencia entre ambos valores es menor a la mitad de la tolerancia
       establecida, entonces se establece 2*h como nuevo valor de h y se vuelve al paso 1.

Ventajas
   •   No se necesita de un método que calcule explícitamente el error en cada paso.
   •   Los valores de h obtenidos son siempre múltiplos del h original.

Desventajas
   •   La implementación es un poco más complicada que la de la estrategia (II).

---

<!-- Page 13 -->

Estrategia de ajuste 2
       A partir de una estimación del error obtenida por medio de un método como por ejemplo
Runge-Kutta-Fehlberg, podemos ajustar el valor de h, en cada paso.
                              tol problema α
                          |
           hnuevo =hactual∗     ε RKF    |
         El valor de α se ajusta en base a la relación entre el valor estimado del error y la tolerancia
establecida.

Ventajas
   •   Su implementación es muy sencilla.

Desventajas
   •   El valor de h que se obtiene generalmente no es un múltiplo del h original.

---

<!-- Page 14 -->

Sistemas de ecuaciones lineales
Método de Gauss simple
Explicación
         Consiste en las operaciones sucesivas entre columnas y filas para crear una matriz diagonal
superior, que luego debe ser despejada para encontrar el resultado al sistema.

Concluciones
         Conforme el sistema se vuelve más grande, el tiempo de cálculo aumenta enormemente.
La cantidad de operaciones aumenta casi tres órdenes de magnitud por cada orden de aumento de la
dimensión.
          La mayor parte del trabajo ocurre en el paso de eliminación. Así, para hacer el método más
eficiente, debería enfocarse a este paso.

Dificultades
   1. División por cero
       ◦ La razón principal por la que se le ha llamado simple al método anterior se debe a que
         durante las fases de eliminación y sustitución hacia atrás es posible que ocurra una
         división entre cero.
       ◦ También se pueden presentar problemas cuando un coeficiente está muy cercano a cero.
         La técnica de pivoteo se ha desarrollado para evitar en forma parcial estos problemas.
   2. Errores de Redondeo
       ◦ Aun cuando la solución de los sistemas sea cercana a la solución verdadera, existe una
         pequeña discrepancia en el resultado. Esta diferencia, que corresponde a un error
         relativo, se debe al uso de una cantidad finita de cifras significativas durante los
         cálculos. Si se hubiesen utilizado más cifras significativas, el error en los resultados se
         habría reducido considerablemente. Si se hubiesen usado fracciones en lugar de
         decimales (y en consecuencia evitado los errores de redondeo), los resultados habrían
         sido exactos. Sin embargo, como las computadoras manejan sólo un número limitado de
         cifras significativas, es posible que ocurran errores de redondeo y se deben considerar al
         evaluar los resultados.
       ◦ El problema de los errores de redondeo llega a volverse particularmente importante
         cuando se trata de resolver un gran número de ecuaciones. Esto se debe al hecho de que
         cada resultado depende del anterior. Por consiguiente, un error en los primeros pasos
         tiende a propagarse, es decir, a causar errores en los siguientes pasos.
       ◦ Resulta complicado especificar el tamaño de los sistemas donde los errores de redondeo
         son significativos, ya que depende del tipo de computadora y de las propiedades de las
         ecuaciones. Una regla generalizada consiste en suponer que los errores de redondeo son
         de importancia cuando se trata de sistemas de 100 o más ecuaciones. En cualquier caso,

---

<!-- Page 15 -->

siempre se deben sustituir los resultados en las ecuaciones originales y verificar si ha
          ocurrido un error sustancial. No obstante las magnitudes de los mismos coeficientes
          pueden influir en la aceptación de si una de estas pruebas de error asegura un resultado
          confiable.
   3. Sistemas mal condicionados
       ◦ Lo adecuado de una solución depende de la condición del sistema. Los sistemas bien
         condicionados son aquellos en los que un pequeño cambio en uno o más coeficientes
         provoca un cambio similarmente pequeño en la solución. Los sistemas mal
         condicionados son aquellos en donde pequeños cambios en los coeficientes generan
         grandes cambios en la solución. Otra interpretación del mal condicionamiento es que un
         amplio rango de resultados puede satisfacer las ecuaciones en forma aproximada.
         Debido a que los errores de redondeo llegan a provocar pequeños cambios en los
         coeficientes, estos cambios artificiales pueden generar grandes errores en la solución de
         sistemas mal condicionados.
   4. Sistemas Singulares
       ◦ En la sección anterior se aprendió que una forma con la cual un sistema de ecuaciones
         puede estar mal condicionado es cuando dos o más de las ecuaciones son casi idénticas.
         Obviamente aún es peor cuando las dos son idénticas. En tales casos, se pierde un grado
         de libertad y se daría un caso imposible de n – 1 ecuaciones con n incógnitas. Tales
         casos podrían no ser obvios, en particular cuando se enfrenta con grandes sistemas de
         ecuaciones. En consecuencia, sería útil tener una forma de detectar la singularidad de
         manera automática.
       ◦ La respuesta a este problema está claramente dada por el hecho de que el determinante
         de un sistema singular es cero. Esta idea, a su vez, puede relacionarse con la eliminación
         gaussiana reconociendo que después del paso de eliminación, el determinante se evalúa
         como el producto de los elementos de la diagonal. Así, un algoritmo de computadora
         puede efectuar una prueba para discernir si se crea un cero en la diagonal durante la
         etapa de la eliminación. Si se descubre uno, el cálculo se puede terminar inmediatamente
         y en la pantalla aparecerá un mensaje de alerta.


Técnicas para mejorar las soluciones
Uso de mas cifras significativas
          El remedio más simple para el mal condicionamiento consiste en emplear más cifras
significativas en los cálculos. Si la computadora tiene la capacidad para usar más cifras, esta
característica reducirá enormemente el problema. No obstante, el precio que hay que pagar en
cálculo y memoria se eleva con el uso de la precisión extendida.

Pivoteo
         Como se mencionó al inicio de la sección 9.3, ocurren problemas obvios cuando un
elemento pivote es cero, ya que el paso de normalización origina una división entre cero. También
llegan a surgir problemas cuando el elemento pivote es cercano a —o más aún que sea exactamente

---

<!-- Page 16 -->

igual a— cero, debido a que si la magnitud del elemento pivote es pequeña comparada con los otros
elementos, entonces se pueden introducir errores de redondeo.
         Por lo tanto, antes de normalizar cada renglón, resulta conveniente determinar el
coeficiente más grande disponible en la columna debajo del elemento pivote. Los renglones se
pueden intercambiar de manera que el elemento más grande sea el elemento pivote; esto se conoce
como pivoteo parcial. Al procedimiento, donde tanto en las columnas como en los renglones se
busca el elemento más grande y luego se intercambian, se le conoce como pivoteo completo, el cual
se usa en muy raras ocasiones debido a que al intercambiar columnas se cambia el orden de las x y,
en consecuencia, se agrega complejidad significativa y usualmente injustificada al programa de
computadora. Además de evitar la división entre cero, el pivoteo también minimiza el error de
redondeo. Como tal, sirve también para resolver parcialmente el mal condicionamiento.
        Los programas computacionales de uso general deben tener una estrategia de pivoteo.
Luego de guardar el elemento pivote actual y su número de renglón, el primer ciclo compara el
elemento pivote con los elementos que se hallan debajo de él, para verificar si algunos de ellos es
mayor que el elemento pivote. Si es así, el nuevo elemento más grande y su número de renglón se
guardan. Después, el segundo ciclo intercambia el renglón del pivote original con el del elemento
más grande, de tal forma que el último sea el nuevo renglón pivote.
         Observe que intercambiar físicamente los renglones, con grandes matrices, llevaría mucho
tiempo. En consecuencia, de hecho, la mayoría de los códigos no intercambian renglones sino
llevan un registro de cuál es el renglón pivote, guardando los subíndices apropiados en un vector.
Este vector proporciona luego una base para especificar el orden adecuado de los renglones durante
la eliminación hacia adelante y las operaciones de sustitución hacia atrás. Así, se dice que las
operaciones se implementan in-situ.

Tácticas
   •   Las tácticas de pivoteo se emplean para evitar la amplificación de los errores producidos por
       trabajar con aritmética finita.
   •   Por lo tanto se busca que los elementos de mayor valor absoluto, se encuentren en los
       pivotes.
   •   Las estrategias de pivoteo más utilizadas son el pivoteo parcial por filas, o por columnas y el
       pivoteo total.


Gauss-Jordan
         El método de Gauss-Jordan es una variación de la eliminación de Gauss. La principal
diferencia consiste en que cuando una incógnita se elimina en el método de Gauss-Jordan, ésta es
eliminada de todas las otras ecuaciones, no sólo de las subsecuentes. Además, todos los renglones se
normalizan al dividirlos entre su elemento pivote. De esta forma, el paso de eliminación genera una
matriz identidad en vez de una triangular. En consecuencia, no es necesario usar la sustitución hacia
atrás para obtener la solución.
         Aunque la técnica de Gauss-Jordan y la eliminación de Gauss podrían parecer casi
idénticas, la primera requiere más trabajo.

---

<!-- Page 17 -->

La técnica de Gauss-Jordan involucra aproximadamente 50 por ciento más operaciones
que la eliminación de Gauss. Por tanto, la eliminación de Gauss es el método de eliminación
sencilla que se prefiere para obtener las soluciones de ecuaciones algebraicas lineales. Sin embargo,
una de las razones principales por las que se ha introducido la técnica de Gauss-Jordan, es que aún
se utiliza tanto en la ingeniería como en ciertos algoritmos numéricos.
         Se ha dedicado la mayor parte de esta seccion a la eliminación de Gauss: el método
fundamental para resolver ecuaciones algebraicas lineales simultáneas. Aunque es una de las
técnicas más antiguas concebidas para este propósito, sin embargo, es un algoritmo efectivo en
extremo para obtener las soluciones de muchos problemas en ingeniería.
          Los resultados obtenidos al usar la eliminación de Gauss se pueden verificar al sustituirlos
en las ecuaciones originales. No obstante, realizarlo no siempre representa una prueba confiable
para sistemas mal condicionados. Por ello debe efectuarse alguna medida de la condición, como el
determinante de un sistema escalado, si se tiene idea de que haya un error de redondeo. Dos
opciones para disminuir el error de redondeo son el pivoteo parcial y el uso de un mayor número de
cifras significativas en los cálculos.

Inversión de una Matriz
         Para hallar la inversa de una matriz por medio del método de Gauss-Jordan. Simplemente
se ingresan tantos versores como sea el orden de la matriz y se aplica el método a todos los sistemas
simultáneamente. Como la solución de cada sistema corresponde a cada una de las columnas de la
matriz inversa, al finalizar el proceso de diagonalización, se obtendrá la matriz inversa completa.

Refinamiento Iterativo
         La solución exacta de un sistema de ecuaciones lineales es: A∗x−b=0
         Como solo podemos calcular una solución aproximada x* , nos queda un residuo r:
           A∗ x̊−b=r
         Si restamos ambas expresiones, obtenemos:      A∗( Δ x )=r
         Por lo tanto podemos hallar la solución del siguiente sistema:
           A∗Δ x=r
         Sin embargo, como no conocemos el valor exacto, tenemos:
           A∗Δ x 0=r 0         A∗( x 0 − x 1)=r 0

         Esta solución a su vez, nos permite calcular un nuevo valor xi+1
           x i+1=x i − Δ x i

         Con este nuevo valor de x, podemos calcular un nuevo residuo y compararlo con una cota
establecida. Si dicha cota no se ha alcanzado, se repite el proceso.


Thomas
        El método de Thomas es una optimización del método de Gauss, para resolver sistemas
cuyas matrices son tri-diagonales.

---

<!-- Page 18 -->

Para trabajar con vectores del mismo tamaño, a los vectores que almacenan los valores de
las diagonales secundarias, se los completa con un 0, según corresponda. Esto simplifica
enormemente el algoritmo.


Factorizacion de Crout
          La factorización LU (o factorización triangular) de una matriz A, consiste en reescribir
dicha matriz, como producto de dos matrices triangulares L y U. Donde la matriz L es triangular
inferior y la matriz U es triangular superior.
         Las matrices L1 y U1 son matrices triangulares que poseen valores unitarios en la
diagonal.
        El metodo consiste en basicamente generar un nuevo sistema donde
          A∗x=b→ L∗U 1∗x=c → L∗(U 1∗x )=b
          L∗c =b
         Resolvemos para c y     U 1∗x=c en donde solo aplicamos sustitución regresiva para
resolver ambas ecuaciones.

---

<!-- Page 19 -->

Solución de Ecuaciones no Lineales
Métodos Cerrados
Bisección (o Bolzano)
           Sea una función f (x) real y continua en el intervalo que va desde x i hasta x u y
teniendo en cuenta que a ambos lados de una raiz la función cambia de signo entonces f (xi ) y
  f ( xu ) tienen signos opuestos, es decir: f (xi ). f (x u)<0 entonces hay al menos una raiz real
entre x i y x u .

         Los métodos de búsqueda incremental aprovechan esta característica localizando un
intervalo en el que la función cambie de signo. Entonces, la localización del cambio de signo (y, en
consecuencia, de la raíz) se logra con más exactitud al dividir el intervalo en varios subintervalos.
Se investiga cada uno de estos subintervalos para encontrar el cambio de signo. El proceso se repite
y la aproximación a la raíz mejora cada vez más en la medida que los subintervalos se dividen en
intervalos cada vez más pequeños.
         El método de bisección es un tipo de búsqueda incremental en el que el intervalo se divide
siempre a la mitad. Si la función cambia de signo sobre un intervalo, se evalúa el valor de la función
en el punto medio. La posición de la raíz se determina situándola en el punto medio del
subintervalo, dentro del cual ocurre un cambio de signo. El proceso se repite hasta obtener una
mejor aproximación.

Error relativo porcentual
                 x nuevo −xranterior
         εa=
             |     r

                       x nuevo
                         r
                                 |   .100 %

         Donde x nuevo
                     r       es la raiz de la iteración actual y x anterior
                                                                    r       es el valor de la raíz en la
iteración anterior. Se utiliza el valor absoluto, ya que por lo general importa sólo la magnitud de ε a
sin considerar su signo. Cuando ε es menor que un valor previamente fijado termina el cálculo.

Error prospectivo
         Para calcular el metodo de bisección, tambien podemos saber la cantidad de iteraciones
necesarias para mantener el error dentro de una cota determinada:
                        (b−a)         log(b−a)/ ε
           |x−x n|≤         n
                              =ε → n≥
                          2              log 2

---

<!-- Page 20 -->

Metodos Abiertos
        En los métodos cerrados de la parte anterior, la raíz se encuentra dentro de un intervalo
predeterminado por un límite inferior y otro superior. La aplicación repetida de estos métodos
siempre genera aproximaciones cada vez más cercanas a la raíz. Se dice que tales métodos son
convergentes porque se acercan progresivamente a la raíz a medida que se avanza en el cálculo.
         En contraste, los métodos abiertos descritos en esta parte se basan en fórmulas que
requieren únicamente de un solo valor de inicio x o que empiecen con un par de ellos, pero que no
necesariamente encierran la raíz. Éstos, algunas veces divergen o se alejan de la raíz
verdadera a medida que se avanza en el cálculo. Sin embargo, cuando los métodos abiertos
convergen, en general lo hacen mucho más rápido que los métodos cerrados.

Iteración simple de Punto Fijo (o Punto Fijo a secas)
        Como se dijo antes, los métodos abiertos emplean una fórmula para predecir la raíz. Esta
fórmula puede desarrollarse como una iteración simple de punto fijo, al arreglar la ecuación
          de tal modo que x esté del lado izquierdo de la ecuación:
          x=g(x )
         La utilidad de la ecuación es que proporciona una fórmula para predecir un nuevo valor de
x en función del valor anterior de x. De esta manera, dado un valor inicial para la raíz x i , la
ecuación se utiliza para obtener una nueva aproximación         ,expresada por la fórmula iterativa
  x i+1=g( x i )

Error aproximado
                  x i+1 −xi
          εa= |          |
                     x i+1
                            .100 %

---

<!-- Page 21 -->

Algo a tener en cuenta es que el error relativo porcentual verdadero en cada iteración es
proporcional al error de la iteración anterior. Esta propiedad, conocida como convergencia lineal, es
característica de la iteración simple de punto fijo.

Convergencia
          Si |g '( x )|<1 , entonces los errores disminuyen con cada iteración. Si |g '( x )|>1 , los
errores crecen. Observe también que si la derivada es positiva, los errores serán positivos y, por lo
tanto, la solución iterativa será monótona. Si la derivada es negativa, entonces los errores oscilarán.
        Un corolario de este análisis establece que cuando el método converge, el error es
proporcional y menor que el error en la iteración anterior. Por tal razón se dice que la iteración
simple de punto fijo es linealmente convergente.

Punto Fijo Sistematico
         Como no siempre es fácil obtener un reordenamiento adecuado que nos proporcione una
g(x) con valores convergentes hacia la raíz buscada, se suele utilizar un método sistemático para
calcular g(x), en lugar de despejar arbitrariamente una variable de la función f(x).
         El método de Punto Fijo Sistemático se basa en forzar el cumplimiento de la condición
suficiente de convergencia para g(x), para ello proponemos la siguiente función g(x):
           g( x)=x−λ . f (x)
         A través de esta formula, se busca determinar un valor de λ tal que la función g(x) cumpla
la condición de convergencia:
                      1
           λ=
                f ' ( x)max

Newton-Raphson
         Tal vez, de las fórmulas para localizar raíces, la fórmula de Newton-Raphson sea la más
ampliamente utilizada. Si el valor inicial para la raíz es x i , entonces se puede trazar una tangente
desde el punto [ x i , f ( x i )] de la curva. Por lo común, el punto donde esta tangente cruza al eje x
representa una aproximación mejorada de la raíz.
                         f ( xi )
           x i+1=x i−
                        f ' (xi )

Criterio de terminación y estimación de errores
                                                                                x i+1 −xi
         Como en los otros métodos para localizar raíces, la ecuación         εa= |x i+1  |
                                                                                          .100 % se

utiliza como un criterio de terminación. No obstante, el desarrollo del método con base en la serie
de Taylor, proporciona una comprensión teórica respecto a la velocidad de convergencia expresada
por Ei+1 =O( E2i ) . De esta forma, el error debe ser proporcional al cuadrado del error anterior. En
otras palabras, el número de cifras significativas de precisión aproximadamente se duplica en cada
iteración.

---

<!-- Page 22 -->

Desventajas
        Aunque en general el método de Newton-Raphson es muy eficiente, hay situaciones donde
se comporta de manera deficiente. Por ejemplo en el caso especial de raíces múltiples. Sin embargo,
también cuando se trata de raíces simples, se encuentran dificultades.

Convergencia
         Las siguientes son condiciones suficientes para la convergencia del metodo:
   1. Existencia de la raiz:
           Dado un cirto intervalo de trabajo [a,b], dentro del mismo debe cumplirse que
 f (x a). f ( x b )< 0

   2. Unicidad de la raiz:
         Dentro del intervalo de trabajo [a,b], la derivada de f(x) debe ser diferente de cero.
   3. Concavidad:
          La gráfica de la función f(x) dentro del intervalo de trabajo [a,b], debe ser cóncava, hacia
arriba o hacia abajo. Para ello debe verificarse que: f ' ' (x)≤0 ó f ' ' ( x)≥0 ∀ x∈[a , b]
   4. Interseccion de la tangente a f(x), dentro de [a,b]
        Se debe asegurar que la tangente a la curva en el extremo del intervalo [a,b] en el cual f'(x)
sea mínima, intersecte al eje x dentro del intervalo [a,b].
         De esta manera aseguramos que la sucesión de valores de xi se encuentren dentro del
intervalo [a,b].
           |f (c )|
                    ≤(b−a)
          |f ' (c )|

---

<!-- Page 23 -->

Ecuaciones Diferenciales en Derivadas Parciales
         Una ecuación que tiene derivadas parciales de una función desconocida, de dos o más
variables independientes, se denomina ecuación diferencial parcial, o EDP.
        El orden de una EDP es el de la derivada parcial de mayor orden que aparece en la
ecuación.
         Se dice que una ecuación diferencial parcial es lineal, si es lineal en la función desconocida
y en todas sus derivadas, con coeficientes que dependen sólo de las variables independientes.
         Debido a su amplia aplicación en ingeniería, nuestro estudio de las EDP se concentrará en
las ecuaciones diferenciales lineales de segundo orden. Para dos variables independientes, tales
ecuaciones se pueden expresar de la forma general siguiente:

               ∂2 u      ∂2 u       ∂2 u
           A        +b          + A      + D=0
               ∂ x2    ∂ x2∂ y2     ∂ y2
         donde A, B y C son funciones de x y y, y D es una función de x, y, u, ∂u/∂x y ∂u/∂y.
Dependiendo de los valores de los coeficientes de los términos de la segunda derivada (A, B y C), la
ecuación se clasifica en una de tres categorías. Esta clasificación, que se basa en el método de las
características, es útil debido a que cada categoría se relaciona con problemas de ingeniería
específicos y distintos, que demandan técnicas de solución especiales. Deberá observarse que en los
casos donde A, B y C dependen de x y y, la ecuación puede encontrarse en una categoría diferente,
dependiendo de la ubicación en el dominio donde la ecuación se satisface. Por sencillez,
limitaremos el presente análisis a las EDP que pertenecen exclusivamente a una de las categorías.




         Comúnmente, las ecuaciones elípticas se utilizan para caracterizar sistemas en estado
estacionario. Como en la ecuación de Laplace de la tabla, esto se indica por la ausencia de una
derivada con respecto al tiempo. Así, estas ecuaciones se emplean para determinar la distribución en
estado estacionario de una incógnita en dos dimensiones espaciales.

---

<!-- Page 24 -->

A diferencia de la categoría elíptica, las ecuaciones parabólicas determinan cómo una
incógnita varía tanto en el espacio como en el tiempo, lo cual se manifiesta por la presencia de las
derivadas espacial y temporal, como la ecuación de conducción de calor considerada en la tabla.
Tales casos se conocen como problemas de propagación, puesto que la solución se “propaga”, o
cambia, con el tiempo.
         La clase final de EDP, la categoría hiperbólica, también tiene que ver con problemas de
propagación. Sin embargo, una importante diferencia manifestada por la ecuación de onda, en la
tabla, es que la incógnita se caracteriza por una segunda derivada con respecto al tiempo. En
consecuencia, la solución oscila.




        donde f es una función que describe las fuentes o pérdidas de calor.


Método de diferencias finitas
   •   Dividir la región de interés R en una grilla.
   •   Escribir la ecuación en diferencias correspondiente a cada punto en las intersecciones
       (nodos) de la grilla en la que se subdivide la región de interés R, en la cual los valores de
       función solución son desconocidos.
   •   Resolver el sistema de ecuaciones lineales resultantes, para obtener valores de la función
       solución en cada nodo. (Obviamente serán aproximaciones al valor exacto).

---

<!-- Page 25 -->

Ecuaciones Diferenciales Elipticas
Ecuación de Laplace en diferencias finitas
          T i +1 , j+T i−1 , j+ T i , j+1 +T i , j−1−4 T i , j=0

Condiciones de Contorno
Dirichlet
         En los problemas con condiciones de contorno de Dirichlet, se conocen los valores en la
frontera de u(x,y), es decir, en la frontera de la región R.
   •     u(x 1 , y j)=u1 , j para 2 ≤ j ≤ m−1 (a la izquierda)

   •    u(x i , y 1 )=ui ,1 para 2 ≤ i ≤ n−1 (abajo)

   •    u(x n , y j)=un , j para 2 ≤ j ≤ m−1 (a la derecha)

   •    u(x i , y m )=u i ,m para 2 ≤ i ≤ n−1 (arriba )

Neumann
         Se utilizan cuando se especifican valores de la derivada direccional de u(x,y) en la
dirección perpendicular al contorno R.
   •   En un problema de transmisión de calor, significa que en un contorno aislado, no hay flujo
       de calor a través de él.
   •   Por ejemplo, para R={(x,y): 0 ≤ x ≤ a ,0 ≤ y ≤ b } , la condición de contorno de la derivada
       para x = a es:
            ∂u(x n , y j )
                           =u x (x n , y j)=0
               ∂x

---

<!-- Page 26 -->

Por lo tanto, la ecuación de Laplace en diferencias para (x , y), queda de la forma:
           2u n−1 , j −4 u n , j +u n , j +1+ un , j−1=0

Mixtas
         Combinaciones de las anteriores cuando el caso lo requiera

Consideraciones
          Las matrices resultantes son matrices de banda (no tridiagonales). No es conveniente
utilizar métodos directos ya que los elementos fuera de las bandas se convertirán en elementos
distintos de cero.
         Es preferible utilizar métodos indirectos. Gauss-Seidel podría ser una buena elección, ya
que las matrices resultantes son diagonalmente dominantes.
          Si es necesario resolver grandes sistemas, se produce una significativa reducción del
tiempo de ejecución, aunque depende fuertemente de la elección de un buen vector de valores
iniciales y de la precisión deseada.

Mejoras de Precisión
   •   Hacer el h mas pequeño, aumentando la cantidad de ecuaciones del sistema.
   •   Resolver el problema con una malla tosca, consiguiendo una rapida solución y utilizar los
       valores obtenidos como valores iniciales de una malla mas fina.

Sobrerelajación
          Una técnica muy sencilla de aplicar es la técnica de sobrerelajación. La misma consiste en
calcular los valores de los nodos de la malla en forma iterativa, en base al siguiente esquema.

           u(ki , +1) (k)            (k)
                  j =u i , j + ω . r i , j


                         u(ki+1) , j +u(k)        (k )      (k)        (k )
                  (k)                  i−1 , j + ui , j+1 +ui , j−1−4 ui , j
         donde: r i , j=
                                                    4
                                             4
         y ω=
                                              2

                          √
                     2+ 4−[cos( π )+ cos( π )]
                               m−1       n−1

Estimaciones de las condiciones iniciales
   •   Tener en cuenta que las temperaturas en cada punto son un promedio de las temperaturas de
       los puntos que lo rodean. Puesto que dentro del dominio no se genera energía, ningún punto
       puede tener mayor temperatura que la más alta, ni menor que la mínima de su entorno.
   •   Una técnica para encontrar los valores iniciales necesarios para la utilización de métodos
       indirectos de resolución de sistemas lineales, consiste en resolver el problema con una malla
       tosca, consiguiendo una rápida solución y utilizar los valores obtenidos como valores
       iniciales de una malla más fina.

---

<!-- Page 27 -->

Ecuaciones Diferenciales Parabolicas
                        Elipticas                                                    Parabolicas
    •   Poseen condiciones de borde.                                  •   Poseen condiciones iniciales y de borde.
    •   No dependen del tiempo.                                       •   Dependen del tiempo.
    •   Se aplican para resolver problemas                            •   Se aplican para resolver problemas, tales
        estacionarios, tales como:                                        como:
        ◦ Distribución de calor en sólidos.                               ◦ Conducción transitoria del calor.
        ◦ Difusión de Partículas.                                         ◦ Difusión transitoria de neutrones.
        ◦ Vibración de una membrana.                                      ◦ Comportamiento de Fluídos.


         Las Ecuaciones Diferenciales en Derivadas Parciales Elípticas pueden considerarse como
la contraparte de estado estacionario de las Ecuaciones Diferenciales en Derivadas Parciales
Parabólicas.
         En ocasiones, para resolver una Ecuación Diferencial en Derivadas Parciales Parabólica, se
utilizan métodos numéricos de una Ecuación Diferencial en Derivadas Parciales Elíptica como parte
del esquema de solución.

Ecuación de conducción del calor
               ∂2 T ∂T
           k        =
               ∂ x 2 ∂t
         De la misma manera que con las EDP elípticas, las ecuaciones parabólicas se resuelven
sustituyendo las derivadas parciales por diferencias divididas finitas. Sin embargo, a diferencia de
las EDP elípticas, debemos considerar cambios tanto en el tiempo como en el espacio. Mientras que
las ecuaciones elípticas están acotadas en todas las dimensiones, las EDP parabólicas están
temporalmente abiertas en los extremos. Debido a su naturaleza variable en el tiempo, las
soluciones de estas ecuaciones presentan problemas nuevos, notablemente estables. Ésto abre paso a
dos métodos de solución: los esquemas explícitos y los implícitos.

Condiciones iniciales
   •    Primero debemos considerar las condiciones iniciales que serán las temperaturas en todos
        los puntos a lo largo de la barra en el tiempo cero. u(x ,t )t=0=u ( x ,0)=f (x )

   •    Las condiciones de borde describirán las temperaturas en cada extremo de la barra como
        funciones del tiempo. Consideraremos el caso donde estas temperaturas son constantes:
          u(0 , t)=c 1 ; u( L , t)=c2

Método Explicito
                                                             Δt
           T li +1=T li+ λ (T li +1−2 T li +T li−1); λ =k
                                                            (Δ x )2
        Esta ecuación se puede escribir para todos los nodos interiores de la barra. Dicha ecuación
proporciona un medio explícito para calcular los valores en cada nodo para un tiempo posterior,
basándose en los valores presentes del nodo y de sus vecinos. Observe que este método es una

---

<!-- Page 28 -->

manifestación del método de Euler para resolver sistemas EDO. Es decir, si conocemos la
distribución de temperatura como una función deposición en un tiempo inicial, es posible calcular la
distribución en un tiempo futuro.

Convergencia y Estabilidad
         Convergencia significa que conforme ∆x y ∆t tiendan a cero, los resultados de la técnica
por diferencias finitas se aproximarán a la solución verdadera. Estabilidad significa que los errores
en cualquier etapa del cálculo no se amplifican, sino que se atenúan conforme avanza el cálculo. Se
puede demostrar que el método explícito es convergente y estable si λ ≤1/2 , o

               1 Δ x2
          Δ t≤
               2 k
          Además, se debe observar que cuando λ ≤1/2 se tiene como resultado una solución
donde los errores no crecen, sino que oscilan. Haciendo λ ≤1/4 asegura que la solución no
oscilará. También se sabe que con λ ≤1/6 se tiende a minimizar los errores por truncamiento.
          Aunque al satisfacer la ecuación se disminuirían algunas inestabilidades, también impone
fuertes limitaciones al método explícito. Por ejemplo, suponga que ∆x se reduce a la mitad para
mejorar la aproximación de la segunda derivada espacial. De acuerdo con la ecuación el tamaño de
paso para el tiempo debe reducirse a un cuarto para mantener la convergencia y la estabilidad. Así,
para realizar cálculos comparables, los tamaños de paso del tiempo deben aumentar por un factor de
4. Es más, el cálculo para cada uno de estos tamaños de paso del tiempo tomará el doble de tiempo,
ya que al dividir ∆x a la mitad se duplica el número total de nodos para los cuales hay que aplicar
las ecuaciones. En consecuencia, en el caso unidimensional, reducir ∆x a la mitad da como
resultado un aumento de ocho veces en el número de cálculos. Así, la carga computacional puede
resultar tan grande que impida alcanzar una exactitud aceptable. Como describiremos en breve, hay
otras técnicas que no adolecen de limitantes tan severas.

Metodo Implicito (Cranck-Nicholson)
         El método de Crank-Nicolson ofrece un esquema implícito alternativo que tiene una
exactitud de segundo orden, tanto para el espacio como para el tiempo. Para alcanzar tal exactitud,
se desarrollan aproximaciones por diferencias en el punto medio del incremento del tiempo.

          −r .uij+1            j+ 1    j+1        j              j       j
                 −1 +(2+2 r).u i −r .ui +1 =r . ui−1 +(2−2 r) .u i +r .u i+1


         haciendo r = 1:
             j+1
                 +4. uij+1−uij+1    j      j
          −ui−1               +1 =u i−1 +u i+1



Comparación
   •   Metodo Explicito
       ◦ + Requiere pocos calculos.
       ◦ - se vuelve inestable para valores de r > 0.5
   •   Metodo de Crank-Nicholson
       ◦ + Estable aun para grandes valores de r.

---

<!-- Page 29 -->

◦ - requiere resolver un sistema de ecuaciones lineales para cada valor de t.


Ecuaciones Diferenciales Hiperbolicas
          La Ecuación de la Cuerda (Unidimensional) modela el desplazamiento que se produce al
estirar y soltar una cuerda tensada en sus extremos.

          ∂2 T T . g ∂u2
               =    .
          ∂t 2   w ∂ x2

        siendo
   •   T la tension aplicada.
   •   g la fuerza de gravedad.
   •   w el peso.

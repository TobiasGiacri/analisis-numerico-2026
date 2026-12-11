<!-- Source: Resumen 2° Parcial.pdf -->

<!-- Page 1 -->

Resumen Analisis Numérico 2°
         Parcial
Indice

---

<!-- Page 2 -->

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

<!-- Page 3 -->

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

<!-- Page 4 -->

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

<!-- Page 5 -->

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

<!-- Page 6 -->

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

<!-- Page 7 -->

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

<!-- Page 8 -->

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

<!-- Page 9 -->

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

<!-- Page 10 -->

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

<!-- Page 11 -->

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

<!-- Page 12 -->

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

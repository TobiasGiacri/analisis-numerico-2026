<!-- Source: resumen final analisis numerico.pdf -->

<!-- Page 1 -->

ERRORES Y ARITMETICA FINITA

El análisis numérico nos permite abordar problemas que son complicados de resolver con la forma
analítica.

El principal objeto de estudio consiste en analizar diferentes métodos de resolución, para elegir el
más adecuado para resolver cada problema en particular, y así lograr la exactitud necesaria de la
resolución.

A diferencia de las resoluciones analíticas, no se espera que las soluciones numéricas sean exactas.
Sino que podemos elegir el grado de aproximación de la solución en función de nuestros
requerimientos.

Tipos de errores

* Error de formulación del método matemático.

* Error inherente al algoritmo (error sistemático).

* Error de redondeo o truncamiento.

* Error de representación numérica.

* Error de las operaciones (errores de propagación).

* Error inicial.

Error absoluto

Siendo x un número exacto y X un número aproximado, el cual difiere de x ligeramente, llamamos
error absoluto Δ(X) a:

                        Δ(X) = |x-X| ≤ Δx

Error relativo

El error relativo de un número aproximado X, es la relación entre el error absoluto Δ(X) del número
y el valor absoluto del número exacto x, para x ≠ 0.

Permite independizar el error de la magnitud de los valores.

                        δ(X) = |x-X| / |x| ≤ δx

Truncamiento

Truncar un número decimal x en el digito 10d de su representación decimal, consiste en reemplazar
todos los dígitos a su derecha por ceros.

                        Π = 3,14155926535… πT7 = 3,1415926 (7° término decimal).

---

<!-- Page 2 -->

Redondeo

Redondear un numero x > 0 en el digito 10d consiste en truncar el valor (x + 0,5*10d)

Si x < o al redondear quedara como -|x| redondeado.

                          ΠR7 = 3,1415927.

Dígitos significativos

* El digito mas significativo de un numero real x no nulo, es el digito no nulo mas a la izquierda de
su expresión decimal.

* Todos los digitos, incluyendo los ceros a la derecha del digfito mas significativo, son
significativos. Y el ultimo desplegado se llama digito menos significativo.

* Los digitos a la izquierda del digito mas significativo, no son significativos.



                          0,00724100



Digitos significativos exactos

Si X es un valor aproximado del valor exacto x, se dice que X aproxima a x hastas el k-esimo digito
signifitativo si:

                          |X-x| < 1/2*10-k

La exactitud de los digitos significativos puede expresarse en función de su error relativo.

X = 7,649, x = 7,6483

δ(x) =|X-x|/|x| = 0,000091 < 0,0005  0,0005=1/2*10-3  3 digitos significativos.

Error de representación

* No siempre es posible almacenar en una computadora los valores exactos.

* Representación aproximada de los valores exactos se suele denominar números de maquina.

* Diferencia entre valor exacto y su representación, es el error de representación.

Representación numérica

Los números reales se almacenan en la computadora en forma binaria, como números de punto
flotante.

Consta de tres partes: signo, exponente y mantisa.

---

<!-- Page 3 -->

Conversión de numero decimal a binario




No siempre un numero decimal exacto puede transformarse en binario, por ejemplo: 0,1  numero
binario periódico.

Condicionamiento de una función

 Se dice que el calculo del valor de una función f(x) esta bien condicionado (o es numéricamente
estable) si la exactitud hallada en el valor calculado f(x) ≈ x.

                         f(x) = ex cambio del 1% en x, para x = 0,1




Numero de condición de una función f(x)

El error relativo de una función es proporcional al error relativo de la variable:

                         |δf(X)| ≈ C*|δ(X)|, siendo C= |X*f’(X)| / |f(X)|

Ejemplo: ex, x=10  C = | 10*ex| / |ex| = 10

---

<!-- Page 4 -->

Errores en operaciones

* Cancelación sustractiva: se produce cuando se restan dos valores muy similares entre si. Esto hace
que la diferencia entre los valores exactos sea muy diferente a la diferencia entre los valores
representados, resultando en un error devastador. Ejemplo: al intentar hallar los valores de las raíces
de una ecuación de segundo grado.

* La adición insignificante se produce cuando se suman o restan dos números de magnitudes muy
diferentes entre sí. Esto produce que el valor resultante sea aproximadamente igual al mayor de los
valores, siendo el menor valor, prácticamente despreciado. Ejemplo: la suma de una serie cuyos
términos vayan reduciendo su valor, hará que a medida que la suma crezca, los términos más
pequeños no alterarán el resultado.

* La amplificación del error se produce cuando se multiplica un valor por un número muy grande, ó
cuando se lo divide por un número muy pequeño. En ambos casos el error inherente de
representación aumenta considerablemente.

* Es el error en el k-ésimo dígito significativo de las operaciones de máquina, el mismo se produce
aún cuando los valores se hallen redondeados correctamente a ks. La acumulación de este error, en
el último dígito significativo, se va produciendo lentamente. Una estrategia para minimizar la
propagación de errores es minimizar la cantidad de operaciones.

---

<!-- Page 5 -->

APROXIMACION DE LAS SOLCUION DE PROBLEMAS DE VALOR INICIAL PARA
     ECUACIONES DIFERENCIALES ORDINARIAS. METODOS DE RUNGE-KUTTA

Los problemas de ecuaciones diferenciales ordinarias (EDO) son ecuaciones diferenciales para las
cuales todas las variables son funciones de una sola variable independiente. Una EDO de orden n (n
es el orden de la máxima derivada) explicita con variables independiente x, es:

                          y(n) = f(x,y,y(1),…,y(n))

Problemas de valor inicial (PVI)

En estos problemas se conoce la solución en un punto constituyendo esta información las
condiciones iniciales o valores iniciales. Sea el PVI de orden 1, planteado en forma correcta:

                          y’ = y(1) = dy/dx =f(x,y) ; a ≤ x ≤ b

                          y(x0) = y0

Donde f(x,y) es una función de x e y, y la otra es la condición inicial (xo e yo son datos). La derivada
primera de y, esta dada como una función de x e y. encontrar la solución significa calcular la
función incognita y.

La condición inicial siempre es parte de la definición del problema, debido a que la solución de un
PVI solo se puede determinar de manera única si dicha condición inicial esta dada.

La condición numérica se impone cuando no se puede integrar f(x,y). Esto implica encontrar una
tabla de valores funcionales denominados yn (una función directa evaluada en xn) que aproxima la
solución exacta y(xn).

NO SE LLEGA A UNA EXPRESION FUNCIONAL DEL TIPO y = g(x).

Reducción de orden

Sea el PVI de orden n (la ecuación diferencial ordinaria de orden n y sus n condiciones iniciales):

                  𝑑𝑛𝑦            𝑑𝑦 𝑑 2 𝑦       𝑑 𝑛−1 𝑦
        y(n)(x) = 𝑑𝑥 𝑛 = f (x,y, 𝑑𝑥 , 𝑑𝑥 2 ,…, 𝑑𝑥𝑛−1 )

        𝑑𝑦
        𝑑𝑥
           |x=xo = yo

        𝑑2 𝑦               𝑑 𝑛−1 𝑦
           2 |x=xo = yo’,…, 𝑛−1 |x=xo = yn-1o
        𝑑𝑥                 𝑑𝑥

Para reducir la ecuación diferencial de orden n comenzamos renombrando a la variable dependiente
y  y=zo

---

<!-- Page 6 -->

Luego derivamos:
        𝑑𝑦 𝑑𝑧𝑜
        𝑑𝑥
           = 𝑑𝑥 = z1

        𝑑 2 𝑦 𝑑 2 𝑧𝑜 𝑑𝑧1
        𝑑𝑥 2
             = 𝑑𝑥 2 = 𝑑𝑥 = z2

        …

        𝑑 𝑛 𝑦 𝑑 𝑛 𝑧𝑜 𝑑 𝑛−1 𝑧1     𝑑𝑧(𝑛−1)
        𝑑𝑥 𝑛
             = 𝑑𝑥 𝑛 = 𝑑𝑥 𝑛−1 = … = 𝑑𝑥

Zo a zn-1 son n variables que satisfacen las EDO’s de ´primer orden simultaneas.
        𝑑𝑧𝑘
            = zk+1 , k=0,1,…, n-2
        𝑑𝑥

Para obtener el sistema de n PVI de orden 1 se le agregan las condiciones iniciales:
        𝑑𝑦
        𝑑𝑥
           |x=xo = yo = zo(0)

        𝑑2 𝑦
        𝑑𝑥 2
             |x=xo = yo’ = z1(0)

        …

        𝑑 𝑛−1 𝑦
        𝑑𝑥 𝑛−1
                |x=xo = yn-1o = zn-1(0)

El objetivo principal de la reducción de orden de PVI’s es aprovechar los métodos numéricos
desarrollados para PVI’s de orden 1. Los PVI de orden alto son resueltos convietiendolos en
sistemas de PVI’s de orden 1.

Metodo de la serie de Taylor

No es un método estrictamente numérico, ero usado en unión de esquemas numericos, es de
aplicabilidad general. Sirve como introducción a otras técnicas.
        𝑑𝑦
           = y(1) = f(x,y) ; y(xo) = yo
        𝑑𝑥

Desarrollamos la solución y(x) en serie de Taylor alrededor de x=xo :

                                   𝑦 (1) (𝑥𝑜)            𝑦 (2) (𝑥𝑜)
                    y(x) = 𝑦(𝑥𝑜) +            (𝑥 − 𝑥𝑜) +            (𝑥 − 𝑥𝑜)2 + ⋯
                                       1!                    2!
Como y(xo) = yo es nuestra condición inicial, conocemos el primer termino yo. Para el segundo
termino sustituimos x=xo, y=yo en la ecuación: y(1) = f(x,y).

---

<!-- Page 7 -->

Definimos h= x-xo, entonces x= xo+h


                                                 𝑦 (1) (𝑥𝑜)    𝑦 (2) (𝑥𝑜) 2
                           y(x) = 𝑦(𝑥𝑜) +                   ℎ+           ℎ +⋯
                                                     1!            2!
Como la serie de Taylor es convergente, el error de truncamiento es fácil de expresar. Tomamos el
primer términos y evaluamos la derivada en: x=ε; 0< ε < h

                             𝑦 (𝑣) (𝜀) 5
En vez de x=xo: ERROR =         4!
                                      ℎ

El error es pequeño si h es pequeño. Sin embargo, no podemos calcular y(IV)(ε) porque ε es
desconocido y no podemos acotarla en el intervalo [0,h] porque solo conocemos la derivada en x=xo

Podemos tomar como criterio truncar la serie de Taylor cuando los términos no contribuyen porque
ya no tienen cifras significativas con respecto a la precisión deseada.

Metodos numéricos de paso único y autoiniciantes

Los métodos de paso único y autoiniciantes poseen formulas del siguiente estilo:

        yn+1= yn + ΣCi f(ẋi,ẏi)

Donde todas las f(ẋi,ẏi) se evalúan después de obtener yn.

Es unipaso ya que para calcular yn+1 solo usa yn y el único valor que necesita inicialmente es
yo=y(xo).

Metodos de Runge-Kutta de orden bajo

Euler simple

Dada la serie de Taylor, la truncamos en la derivada primera. Se agrega el error de truncamiento
como del “orden h2“ (O(h2)):

                                  𝑦 (1) (𝑥𝑜)     𝑦 (2) (𝜀) 2
        y(xo + h) = 𝑦(𝑥𝑜) +           1!
                                             ℎ +    2!
                                                          ℎ

                                  𝑦 (1) (𝑥𝑜)
        y(xo + h) = 𝑦(𝑥𝑜) +           1!
                                             ℎ + O(h2 )

la serie truncada servira para aproximar la solución y(x). dado que solo usaremos dos términos de la
serie, tomaremos el recaudo de elegir un valor de h suficientemente pequeñpo para obtener
resultados aceptables.

El algorimo de calculo propone:

* Para evaluar y(xo) usamos la condición inicial.

* Para evaluar y’(xo) usamos f(xo,yo).

---

<!-- Page 8 -->

* Para valores posteriores es necesario implementar este método en forma iterativa a fin de calcular
las aproximaciones a la solución.

                                                     𝑦𝑛(1)
                                 y(n + 1) = 𝑦𝑛 +           ℎ + O(ℎ2 )
                                                      1!
Si se considera que yn es una aproximación a y(xn)

Iteraciones:




Se usa la pendiente que pasa por el extremo izquierdo del intervalo: yn’=f(xn,yn) para determinar el
incremento de la función.

Es un método sencillo. Es necesario utilizar un valor pequeño de h para lograr cierta exactitud.
Error local O(h2). El error global aumenta a medida que nos alejamos del valor inicial.

El único punto de la solución que se considera exacto es (xo,yo). Si h se mantiene constante en todo
el intervalo, decimos que trabajamos con puntos equiespaciados.

Metodo de Euler Modificado

Para mejorar la precisión podemos tomar un promedio de pendientes sobre el intervalo:


                                              𝑦𝑛(1) + 𝑦(𝑛 + 1)(1)
                              y(n + 1) = 𝑦𝑛 +                     ℎ
                                                       2
A fin de mejorarlo, Euler modificado predice un valor para y(n+1) con Euler simple y luego usa este
valor para computar y’(n+1) generando una estimación mejor para y(n+1).

---

<!-- Page 9 -->

ẏ(n + 1) = 𝑦𝑛 + yn(1) ℎ


                                                  𝑦𝑛(1) + ẏ(𝑛 + 1)(1)
                               y(n + 1) = 𝑦𝑛 +                        ℎ
                                                           2
Como el valor de ẏ(n+1) fue computado usando un valor predicho, se puede corregir el valor predicho
(ẏ(n+1), de menor exactitud) tantas veces como sea necesario (mientras exista diferencia
significativa).




Se utiliza el promedio de las pendientes que pasan por ambos extremos del intervalo para
determinar el incremento de la función.

El error de Euler modificado es de orden O(h3).

Errores locales y globales

* Error local: es el error que se produce en cada paso. Por lo tanto se considera que el valor previo
es un valor exacto.

* Error global: es el error acumulado en n pasos. En este caso se trata de la diferencia entre el valor
calculado luego de n pasos y el valor exacto.

Orden de un método numérico

Si un método tiene un error de truncamiento por paso de la forma: en+1(h) = C* h(n+1) . y(n+1) (εi )
entonces su error de truncamiento acumulado

En (h) = y(xn) – yn satisface que:

En (h) = C*hn*y(n+1)(εi). Por lo tanto, diremos que un método numérico es de orden n si su error de
truncamiento acumulado En (h) es O(hn ).

---

<!-- Page 10 -->

Metodos de Runge-Kutta de orden mas alto (2° orden)

Desarrollaron métodos que mejoran la eficiencia.

Partimos de una ecuación diferencial ordinaria:

                                         y(1) = dy/dx =f(x,y)

Luego planteamos el siguiente esquema:




Trabajando algebraicamente, llegamos a:




Se obtiene un sistema de ecuaciones del siguiente estilo:




Al tener 3 ecuaciones y 4 incognitas, elegimos arbitrariamente una de ella y calculamos el resto.

Si elegimos a=1/2 obtenemos: b=1/2 y α=β=1, llegamos a la formula de Euler Modificado.

Si elegimos el valor b=1 y obtenemos: a=0 y α=β=1/2, obtenemos la formula de Euler Mejorado.

A medida que el orden del método aumenta, también aumenta la complejidad matemática de la
deducción del mismo ya que deben considerarse más términos de la Serie de Taylor.

De la misma forma que en el caso de 2do. Orden, si se tienen menos ecuaciones que incógnitas, es
necesario elegir arbitrariamente dos valores, para poder determinar los valores de los coeficientes.

---

<!-- Page 11 -->

4° orden




Mejoras modernas de los métodos de Runge-Kutta

La idea básica consiste en computar dos estimaciones de Runge-Kutta de diferente orden para
calcular el nuevo valor de la función.

La diferencia entre las dos estimaciones puede utilizarse para estimar el error en el método de orden
menor.

Por ejemplo, en Runge-Kutta-Merson se calcula la diferencia entre una estimación de 5to.orden y
una de 4to.

En cambio en Runge-Kutta-Fehlberg, se realizan 6 evaluaciones funcionales por iteración y se
calcula una estimación del error.

Runge-Kutta-Fehlberg

El método de Runge-Kutta de orden 6to. También conocido como método de Runge-Kutta-
Fehlberg, incorpora una fórmula para la estimación del error en cada paso.

---

<!-- Page 12 -->

Los métodos de Runge-Kutta, están sujetos a dos tipos de errores: el error de truncamiento y el de
inestabilidad. El error de truncamiento se debe a la discrepancia entre el desarrollo de la serie de
Taylor y la solución exacta.

El tamaño del error decrece al aumentar el orden del método. La inestabilidad es un efecto
acumulado del error local, de forma que el error de la solución crece sin limite al avanzar los
intervalos de tiempo.

Estrategias para cambio del tamaño del paso h

1) Cuando usamos un método unipaso, usando un paso h, encontramos la siguiente situación:
pasamos de la solución estimada en xn al calculo en xn+h.




La táctica a usar consiste en repetir el calculo entre los mismo xn y xn+h, pero usando como paso a
h/2. Esto implica que debemos hacer dos pasos antes de llegar a estimar la solución en xn+h




Se obtienen 2 valores aproximados para la solución en xn+h. Se tomara la siguiente decisión:

*si |yn+1-ẏn+1| > ε (dato de tolerancia) entonces h=h/2.

*si ε/2 < |yn+1-ẏn+1| < ε entonces seguir con el mismo h.

*si |yn+1-ẏn+1|< ε/2 entonces h=2*h.

---

<!-- Page 13 -->

2) Podemos usar el error estimado por RKF:

Para ajustar el valor h podemos usar el error medido por RKF

                                           hnuevo = hactual |εproblema/εRKF|α

El valor de α se determina si εRKF ≤ εproblema entonces α=0,2 y se incrementa h, sino α=0,22 y se
disminuye h.

Ventajas de estrategia 1): No se necesita de un método que calcule explícitamente el error en cada
paso. Los valores de h obtenidos son siempre múltiplos del h original.

Desventajas de estrategia 1): La implementación es un poco más complicada que la de la estrategia
2).

Ventajas de estrategia 2): Su implementación es muy sencilla.

Desventajas de estrategia 2): El valor de h que se obtiene generalmente no es un múltiplo del h
original.

---

<!-- Page 14 -->

RESOLUCION DE SISTEMAS DE ECUACIONES LINEALES

Tipos de matrices

*densas: tienen pocos elementos no nulos

*ralas o poco densas: la mayoría de los elementos son nulos.

*sistema triangular inferior:




Su solución se obtiene por sustitución progresiva:




*sistema triangular superior:




Su solución se obtiene por sustitución regresiva:




*diagonal:

---

<!-- Page 15 -->

La solución se obtiene como:




*matriz ampliada: es una matriz que contiene los elementos de la matriz original junto con los
términos independientes.

Sistema de ecuaciones




                                    Ax=b, A ε Rnxn , x y b ε Rn

Métodos directos

Encuentran la solución única del sistema en un numero finitos de pasos. Son apropiados hasta
sistemas de unos cientos de ecuaciones lineales simultaneas.

Estos elementos llevan el sistema Ax=b a sistemas equivalentes mas fáciles de resolver.
(equivalentes = si tienen la misma solución).

Gauss

El algoritmo de eliminación de Gauss lleva el sistema Ax=b a un sitema equivalente triangular
superior Tx=C, a través de operaciones sistemáticas entre filas. Luego se aplica sustitución
regresiva.

En el algoritmo de eliminación de Gauss, los elementos de la diagonal juegan un papel importante
(dividen a toda la fila de la matriz aplicada, con b)  se los llama pivotes.

Fp(p)= Fp(p-1) / app(p-1)

Fk(p)=Fk(p-1)-akp(p-1)

K=p+1, p+2,…, n

Para cada p=1,2,…,n donde app ≠ 0

El método de Gauss nos da el determinante como el producto de los pivotes:

det(A) = a11(0)*a22(1)*…ann(n)

---

<!-- Page 16 -->

Gauss-Jordan

 El algoritmo de eliminación de Gauss-Jordan lleva el sistema Ax=b a un sistema equivalente
diagonal: Dx=C.

El método hace operaciones entre filas de tal forma de lograr diagonalizar la matriz original A en la
matriz diagonal D.

En el proceso de Gauss se lleva a unos la diagonal principal.

Para transforma la matriz A en identidad, solo queda hacer ceros los elementos que quedan sobre la
matriz.

Fp(p)= Fp(p-1) / app(p-1)

Fk(p)=Fk(p-1)-akp(p-1)

K=1, 2,…, n

Para cada p=1,2,…,n donde app ≠ 0

Tacticas de pivoteo

Se utilizan para evitar la amplificación de los errores producidos por trabajar con aritmética finita.

Por lo tanto se busca que los elementos de mayor valor absoluto se encuentren en los pivotes.

*parcial: se selecciona, en la columna que será llevada a la forma (1,0,…,0)t, al elemento de mayor
valor absoluto y se intercambian las filas.

*total: si se ubica como pivote al elemento de mayor valor absoluto de la matriz, se intercambian
filas y columnas  se cambia el orden de las incognitas.

Inversión de una matriz

Para hallar la inversa de una matriz con el método de Gauss-Jordan, se ingresan tantos versores
como sea el orden de la matriz y se aplica el métodos a todos los sistemas simultáneamente. Como
la solución de cada sistema corresponde a cada una de las columnas de la matriz inversa, al finalizar
el proceso de diagonalizacion, se obtendrá la matriz inversa completa.

Refinamiento iterativo

Solución exacta de un sistema es: Ax-b=0.Como solo podemos calcular una solución aproximada,
nos da un residuo: Ax*-b= r ≠ 0.

---

<!-- Page 17 -->

Esto nos permite calcular un nuevo valor de x*:

x*i+1= x*i + Δxi

Con este nuevo valor, podemos calcular un nuevo residuo y compararlo con una cota. Si dicha cota
no se ha alcanzado, se repite el proceso.

Thomas

Optimización del método de Gauss para resolver matrices tridiagonales.

Métodos de factorización triangular

La factorización LU de una matriz A, consiste en reescribir dicha matriz como producto de dos
matrices triangulares L (inferior) y U (superior).

Las matrices L1 y U1 son matrices triangulares que poseen valores unitarios en la diagonal.

Crout




Ax=b  LU1x=b  L(U1x) =b  LC=b

Como L es triangular inferior, se puede calcular C aplicando sustitución progresiva.

Obteniendo C, nos queda el sistema: C=U1x y como U1 es triangular superior, se pueden obtener
los valores de x aplicando sustitución regresiva.

Normas

Las normas representan funciones entre un elemtneo de un espacio vectorial (Rn o Rnxn) y R. la
denotamos como ||.||.

Se usan para medir el tamaño de los componentes de los elementos del espacio vectorial.

*vectoriales: se debe cumplir con:

---

<!-- Page 18 -->

Norma M o infinito:




Norma E o euclediana :




*matriciales: se debe cumplir con:




Norma M:




Norma L:




Norma Frobenius:




Utilidad de las normas

Las normas nos permiten calcular una medida de la magnitud asociada a los vectores y matrices.

Si bien no es posible comparar directamente dos vectores o dos matrices, si se pueden comparar sus
normas.

---

<!-- Page 19 -->

Sensibilidad

Se considera que un Sistema de Ecuaciones Lineales es sensible, si al modificar alguno de los
coeficientes de la matriz ó de los términos independientes, la solución varía, pero en una proporción
mayor.

Considerando el siguiente sistema:




Cuya solución es:




Si ahora perturbamos uno de sus elementos levemente:




Perturbacion del sistema:




Variacion de la solución:




Modificacion del 0,3% en A:

---

<!-- Page 20 -->

Produjo una variacion de 226% en la solucion:




Numero de condición

Cuando un sistema es muy sensible, pequeñas perturbaciones en la matriz A, o en el vector de
términos independientes, provocan grandes cambios en la solución. Este fenómeno esta asociado
con un elevado numero de condición de la matriz A.




Y se cumple que :




Si Cond(A) esta cerca de 1 esta bien condicionada.

Si Cond(A) es mucho mayor que 1  esta mal condicionada.

Analisis de sensibilidad

Análisis de sistema con pequeñas perturbaciones en A y b.

                                     (A+ΔA)(x+Δx) = (b+Δb)

Si ΔA y Δb son pequeños, se espera que Δx también lo sea.

Metodos indirectos

Son métodos utilizados para resolver grandes sistemas (20000 incognitas) a través de los llamados
métodos iterativos, para estimar una solución con sucesión de vectores.

Jacobi

Método de los desplazamientos simultaneos

De un sistema: Ax=b  (D+C)x=b, donde D contiene solo los elementos de la diagonal de A.

Obtendremos: x(k+1) = G(x(k)) = Bx(k)+Z = -D-1Cx(k) + D-1b

Podremos obtener la solución del sistema, siempre y cuando dicho esquema resulte convergente.




                                             x(0)= 0 (iteración cero, vector original arbitrario)

---

<!-- Page 21 -->

Gauss-Siedel

Método de los desplazamientos sucesivos




Este método es una mejora de Jacobi.

Existen dos maneras de medir el acercamiento de la solución (siempre es conveniente verificar
ambas):




Convergencia de Jacobi

Matriz estrictamente diagonalmente dominante (EDD):




Para que el método de Jacobi resulte convergente, el error deberá ir decreciendo conforme avancen
las iteraciones. Y para que esto suceda, δ < 1 EDD




Gauss-Siedel converge siempre que lo hace Jacobi. Si converge, el método es más rápido que
Jacobi. Si diverge, es mucho peor.

Comparacion entre métodos

*directos: cantidad de operaciones = n3/3.

*indirectos: cantidad de operaciones = n2, si las matrices son muy ralas: n.

Las ventajas de los métodos indirectos son:

*menos cantidad de operaciones para la resolución del sistema.

*se autocorrigen (refinamiento de valores iniciales).

---

<!-- Page 22 -->

*menos sensibles a errores de redondeo (acumulativos).

Metodo de relajación (SOR)

Se crearon para acelerar la convergencia de Gauss-Siedel




Lo que nos queda como:




Una de las estrategias para acelerar la convergencia consiste en hacer cero la componente de mayor
valor absoluto del residuo.

Partiendo de esa expresión y afectándola por un w se puede acelerar la convergencia:

*si w>2  el método diverge.

*si 1>w>2  sobre-relajacion.

*si 0>w>1  sub-relajacion.




La sub-relajacion se emplea para sistemas que no son convergentes.

La sobre-relajacion se utiliza para acelerar la convergencia de sistemas convergentes.

---

<!-- Page 23 -->

SOLUCION NUMERICA DE ECUACIONES NO LINEALES

1 variable

Siguen un esquema de aproximaciones sucesivas donde cada una es mas precisa que la anterior si
existe convergencia.

Para que exista una raíz real o un numero impar de ellas en un iternalo dado [a,b] es necesario que
se cumpla el Teorema de Bolzano: f(a)*f(b) < 0. Si f(a)*f(b) > 0  son raíces imaginarias o existe
un numero par de ellas.

Método de la Biseccion

Este método encierra la raíz en un intervalo cada vez mas pequeño tanto como se desee mediante la
bisección del intervalo.

Dado un intervalo donde esta la raíz y su error, se divide el intervalo por dos hasta que caiga dentro
del error la diferencia entre interaciones.

Para cualquier fila (la iteración i-esima) el error es: error = (b-a)/2, donde a y b son valores
modificados por el algoritmo en el paso i.

Antes de comenzar se calcula el error prospectivo: errorp = (b-a)/2n (cantidad de iteraciones para
cierto error), donde a y b son los datos originales.

Si aplicamos el método de Bisección, podemos calcular la cantidad de iteraciones necesarias para
calcular una raíz con una determinada exactitud.

*es un método robusto, es decir que resiste bien el error de redondeo.

*un defecto del método es que puede atrapar una singularidad como si fuera una raíz. Para evitar
este problema, se debe verificar que |f(b)-f(a)| converge a cero cuando se lo bisecciona. Si diverge
 singularidad.

*encuentra una raíz aun cuando la función no sea analítica.

*encuentra una raíz real si se sabe que esta en un intervalo dado.

Metodo de Punto Fijo

La idea del método es encontrar la intersección de dos funciones: y=x y x=g(x).

Dada f(x)=0 pasamos a x=g(x) depejando una x, si s es solución f(s)=0  s=g(s).

Dada xocalcular la sucesión xn+1 = g(xn), n=0, 1,… dondelos xi=g(xi) para distintos u se ha hallado
el punto fijo.

Sin embargo, no siempre g(x) asegura la convergencia, hay que armarla de modo que asegure la
convergencia.

---

<!-- Page 24 -->

Para que exista convergencia, se debe cumplir que: |g’(εn)|< 1, es decirque el error en el paso n+1 es
menor que en el paso n.

Se pueden presentar 4 casos diferentes:




1) 0 < g’ < 1: convergente (monótona).

2) 1 < g’: divergente.

3) -1< g’ < 0: convergente oscilatoria.

4) g’ < -1: divergente.

Una condición suficiente que garantiza la convergencia es que si g(x) y g'(x) son continuas en un
intervalo alrededor de una raíz de la ecuación x = g(x) y si se cumple que: ∣g' (x)∣ ≤ L < 1 para todo
el intervalo, entonces xi convergerá hacia la raíz s (siendo L la constante de Lipshitz).

                              (𝑥(𝑛+1)−𝑥𝑛)2          (𝛥𝑥𝑛)2
Solución exacta: 𝑠 ≅ 𝑥𝑛 − 𝑥(𝑛+2)−2𝑥𝑛+𝑥𝑛 ≅ 𝑥𝑛 − (𝛥2 𝑥𝑛)

A partir de esta formula se pueden armar esquemas aceleradores de convergencia como el Δ2 de
                     (𝛥𝑥𝑛)2
Aitken: 𝑥𝑛′ = 𝑥𝑛 − (𝛥2 𝑥𝑛)

Punto Fijo Sistematico

El método de Punto Fijo Sistemático se basa en forzar el cumplimiento de la condición suficiente de
convergencia para g(x), para ello proponemos la siguiente función g(x): g(x) = x−λf (x)

---

<!-- Page 25 -->

Se determina λ de manera que se cumple la convergencia: ∣g' (x)∣ ≤ L < 1

Ahora bien, dada f'(x) positiva en el intervalo [a, b], se tiene: 0 <f '( x)min < ∣f '( x)∣ < f '( x) máx.

Por lo tanto, nos queda : 0 ≤ 1− λ f '(x) ≤ L < 1

Multiplicando miembro a miembro por λ, a la siguiente expresión 0 < f '(x)min < ∣f '(x)∣ < f '(x)máx

Luego: λ= 1/f '(x)máx  podemos obtener g(x)

Metodo de Newton

Encuentra una raíz siempre y cuando se conozca una estimación inicial de la raíz deseada xo. Se
utiliza el desarrollo de Taylor entorno a una estimación f(x) = 0 = f(xo)+f’(xo)(x-xo)+O(h2), siendo
h= x-xo.

Al despejar x se obtiene una aproximación a s debido al error de truncamiento pero bastante
aproximada.

El algoritmo toma a xo y se traza la tangente que pasa por (xo,yo). La intersección de la recta
tangente con el eje x se denota como x1 y es una nueva estimación. Se repite el procedimiento
utilizando el valor mas actualizado para el siguiente ciclo.

La recta tangente que pasa por (xo,f(xo)) es: g(x) = f(xo)+f’(xo)(x-xo).

La raíz de g(x) = 0 denotada x1 satisface: f(xo)+f’(xo)(x-xo) = 0

Resolviendo se obtiene x1= xo-[f(xo)/f’(xo)]x

Las aproximaciones sucesivas se escriben como: xn+1= xo-[f(xn)/f’(xn)], n=0, 1,…

Para que le método de Newton converja, deben cumplirse:

*existencia de la raíz en [a,b]  f(a)*f(b) < 0

*unicidad de la raíz: ´f’(x) < > 0, para todo x perteneciente a [a,b].

*concavidad: f’(x) > 0 o f’’(x) < 0, para todo x perteneciente a [a,b].

*intersección de la recta tangente dentro de [,b]: la tangente a la curva en el extremo de [a,b] en el
cual f’(x) sea minima, deberá intersectar al eje x dentro del intervalo para asegurar que la sucesión
de valores xi caiga dentro de [a,b]: |f(c)|/|f’(c)| < b-a

---

<!-- Page 26 -->

Si la tangente cae fuera del intervalo de trabajo, algunos de los valores xn pueden caer fuera del
intervalo y provocar divergencia.

Para polinomios

Para calcular las raíces de un polinomio de grado n, podemos usar la técnica de deflación que se
basa en la factorización del polinomio como el producto de sis factores irreducibles (lineales para
las raíces reales y cuadráticos para las complejas). El objetivo es disminuir el grado del polinomio
mediante la división de un factor lineal del tipo (x-s1), obteniendo un polinomio de grado (n-1).

El proceso continua hasta que se llega a un polinomio de grado 2.

*utiliza de forma iterativa las rectas tangentes que pasan por aproximaciones consecutivas de la
raíz.

*requiere una bue a estimación inicial (puede divergir o converger a algo irrelevante).

*tasa de convergencia iterativa alta, si funciona (cuadrática).

*puede encontrar raíces complejas si as variables se definen como complejas.

Que un método tenga convergencia lineal significa que, en cada iteración, se mejora la solución en
un digito aproximado.

Que tenga convergencia cuadrática, se mejora en dos digitos.

*bisección  intervalo para calcular, robusto

*newton  intervalo de convergencia, rápido y robusto.

*punto fijo  intervalo de convergencia, continuidad en g’(x), simple.

Sensibilidad para ceros de un polinomio

Los coeficientes de un polinomio cuyos ceros se calculan, rara vez coinciden con los coeficientes de
los polinomios cuyos ceros deseamos calculas. Se debe a que:

*los coeficientes que utilizamos provienen de datos empíricos.

*provienen de un proceso computacional durante el cual se introdujeron errores de redondeo.

El cero de una función directa del error máximo Δ y del modulo del cero e invariante proporcional a
la derivada del polinomio avaluada en el punto, osea la velocidad de variación de la función
polinómica en ese punto. Los ceros mas sensibles son los de mayor modulo y aquellos donde la
derivada es menor. No se puede saber en cual coeficiente el error o perturbación afecta mas la
sensibilidad del polinomio.

---

<!-- Page 27 -->

Sistema de ecuaciones no lineales

Se construye ua relación que garantice existencia y unicidad de la solución. Se parte de F(x)=0
siendo F una función vectorial continua x=x+ΛF(x) donde Λ ε Rnxn es una matriz no singular. Si
llamamos ф(x)=x+ΛF(x), se reduce el sistema a x= ф(x) equivalente.

Si la función vectorial F tiene derivada total continua en todo el dominio Ω: ф’(x) = 1+ ΛF’(x).

El proceso de aproximaciones sucesivas xk= ф(xk-1), k=1, 2,…, converge rápidamente hacia la
solución del sistema si ф’(x) resulta pequeña.

Se elige una raíz / ф’(xo)= 1+ ΛF’(xo) = 0. Si F’(xo) es no singular  Λ=-[F’(xo)]-1  armar Λ.

Si se elige un punto inicial para e cual la matriz F’(xo) resulta singular, el método falla y hay que
determinar una nueva aproximación inicial que satisfaga det (F’(xo)) ≠ 0.

Una vez que se determina Λ, hay que aplicar: xk=x(k-1)+ΛF(xk-1) = x(k-1) – [F’(xo)]-1F(xk-1), k=1, 2, …

Luego iteramos.

Teorema de Punto Fijo

Sea Ω un dominio cerrado en Rn y dada una función F que satisfaga las siguientes condiciones.

*F está definida y es contínua en todo Ω.

*Para cada punto X que pertenece a Ω, el punto F(X) también cae dentro de Ω.

*Existe una constante L tal que dados dos puntos X, Y que pertenezcan a Ω, se verifica la siguiente
desigualdad: ∥F(X)−F(Y )∥ ≤ L⋅∥X−Y∥.

Entonces se verifican:

*la ecuación vectorial: x= ф(x) posee exactamente una solución S en Ω.

*para cualquier elección del punto inicial xo ε Ω la sucesión (xk) definida por el algoritmo de
aproximaciones sucesivas esta bien definida y además converge hacia la solución s.

*para cada k=1, 2, …, se cumple : ∥Xk−S∥ ≤ (L/1−L) ⋅∥Xk−Xk−1∥, donde se aproxima L como:
L ≈ ∥X k+1−X k +∥ ∥Xk −X k−1∥

Newton

Dado: f(x,y)=0 y g(x,y)=0, supongamos que posee una solución s=(s,t) en el interior de Ω y que el
                       𝑓𝑥(𝑥, 𝑦) 𝑓𝑦(𝑥, 𝑦)
jacobiano: |𝑗(𝑥, 𝑦)| =                      resulte nulo para (x,y)=(s,t), entonces el sistema no
                       𝑔𝑥(𝑥, 𝑦) 𝑔𝑦(𝑥, 𝑦)
tendra otra solución en todo el entorno del punto (s,t).

El método consiste en sustituir f(x+h) por f(x)+f’(x)h y resolver la ecuación lineal: f(x)+f’(x)h=0
para determinar el valor de h.

---

<!-- Page 28 -->

Expandir ambas funciones f y g alrededor del punto (x,y) cercano a (s,t). si esta lo suficientemente
cerca se peuden truncar los términos después de la derivada y resolver el sistema en h=(s-x) y
k=(t-y) que son la solución del sistema de ecuaciones lineales.

La solución será s=x+h y t=y+h, si bien se supuso que s y t son solución del sistema, la
discretizacion de la serie provoca que las igualdades previas sean solo aproximaciones.

Para todos los puntos x,y cercanos al (s,t); |j(x,y)| ≠0 y el sistema tendrá una única solución
h=h(x,y) y k=k(x,y). El punto (x+h(x,y);y+k(x,y)) se puede tomar como nueva aproximación para la
solución (s,t) del sistema.

Newton para sistemas de nxn

Si tomamos un sistema de ecuaciones no lineales y desarrollamos las funciones en Serie de Taylor,
y nos quedamos con el primer término, obtenemos:




Como se puede apreciar, cada función es evaluada en la raíz aproximada (x 0 , y 0 , z 0 , …), por lo
tanto, hemos transformado un sistema de n ecuaciones no lineales, en un sistema de ecuaciones
lineales.



Los que nos conduces al al siguiente esquema iterativo: x(k+1) = x(k) – [y’(xk)]-1F(xk)

La desventaja es que hay una gran cantidad de funciones, para un sistema de nxn es de n2+n  se
aplica a grandes sistemas.

Una buena estrategia es, en todos los casos de ecuaciones simultaneas no lineales, reducir el numero
de ecuaciones tanto como sea posible (expresando una variable en términos de la otra, por ejemplo).

Se trata de un método robusto. Posee convergencia cuadrática. Necesita de un valor inicial cercano
a la solución.

Newton Modificado

Si el sistema a resolver es muy grande, se suelen hacer ciertas aproximaciones.

Aproximar las derivadas parciales por los siguientes cocientes (discretizaciones de las derivadas):



En general:

---

<!-- Page 29 -->

𝑓𝑖(𝑥,𝑦,𝑧,…,𝑥𝑗+𝛿,… )−𝑓𝑖(𝑥,𝑦,𝑧,…,𝑥𝑗,… )
                             (𝑓𝑖)𝑥𝑗 =
                                                         𝛿

Realiza menor cantidad de operaciones. No necesita resolver un sistema de ecuaciones lineales en
cada iteración. Obtiene los incrementos de las variables por medio de simples cocientes. Converge
más lentamente que Newton. Necesita de un punto de partida muy cercano a la solución.

Quasi Newton

Se utiliza para grandes sistemas de ecuaciones. Si bien la modificación no converge
cuadráticamente, una convergencia mayor que la lineal. Pero puede divergir a menos que se parta
desde un punto muy cercano a la solución.




Se debe hallar s, t, …, r  xo, yo, …, zo se suponen conocidos.

El numero de evaluaciones de las funciones se redujo a 2n.

---

<!-- Page 30 -->

APROXIMACION DE LA SOLUCION NUMERICA DE ECUACIONES DIFERENCIALES A
        DEREIVADAS PARCIALES. METODOS DE DIFERENCIAS FINITAS

Los datos de los problemas reales presentan siempre errores de medición y el calculo esta limitado a
un numero finito de cifras significativas que resultan en errores de redondeo, incluso los métodos
analíticos dan resultados que son aproximaciones numéricas.

La evaluación numérica de las soluciones analíticas es a menudo laboriosa y computacionalmente
ineficiente, mientras que los métodos numéricos generalmente proporcionan soluciones adecuadas,
de manera mas simple y eficiente.

                       𝜕2 𝑈(𝑥,𝑦)   𝜕2 𝑈(𝑥,𝑦)
Ecuacion de Poisson:      𝜕𝑥 2   +    𝜕𝑦 2
                                             = 𝑓(𝑥, 𝑦), surge en problemas estacionarios en dos
dimensiones acerca de fluidos incompresibles o la distribución estacionaria de calor en una región
                    𝜕2 𝑈(𝑥,𝑦)   𝜕2 𝑈(𝑥,𝑦)
plana.  Laplace:      𝜕𝑥 2   +    𝜕𝑦 2
                                          =0

Ecuaciones diferenciales parciales

                            𝜕2𝑢       𝜕2𝑢     𝜕2𝑢               𝜕𝑢 𝜕𝑢
                        𝐴      2
                                 + 𝐵      + 𝐶    2
                                                   + 𝐷 (𝑥, 𝑦, 𝑢, , ) = 0
                            𝜕𝑥       𝜕𝑦𝜕𝑥     𝜕𝑦                𝜕𝑥 𝜕𝑦

*si B2-4AC< 0 eliptica.

*si B2-4AC= 0 parabolica.

*si B2-4AC> 0 hiperbolica.

Si A, B y C son funciones de x e y y/o u, la ecuaciones puede cambiar de una clasificación a otra en
varios puntos del dominio.

Metodos basados en diferencias finitas

Consiste en reemplazar las derivadas parciales por sus aproximaciones como diferencias finitas,
convirtiendo la ecuación diferencial en una ecuación en diferencias.

Para el caso bidimensional, se eligen dos números enteros m y n y se definen los pasos h y k:

                                         h= (b-a)/n, k= (b-a)/m

Se subdividio el intervalo [a,b] en n partes iguales de longitud h y el [c,d] en m partes iguales de
longitud k. se obtiene una malla donde las intersecciones de las rectas verticales y horizontales
forman los puntos (nodos) con coordenadas (xi,yi), donde xi=a+íh e yi=c+jk.

Para cada nodo en el interior de la malla se usa una serie de Taylor en la variable x alrededor de xi,
para generar la formula de una diferencia finita (la diferencia centrada). Asumimos que f(x) tiene
                              𝑓(𝑖+1)−2𝑓(𝑖)+𝑓(𝑖−1)
cuatro derivadas continuas:           ℎ2
                                                  = 𝑓(𝑖)′′ + 𝑂(ℎ2 )

Los subíndices de f indican los valores de x en los cuales fue evaluada.

---

<!-- Page 31 -->

O(h2) significa que el error aproxima proporcionalmente a h2 cuando h0. La derivada primera se
            𝑓(𝑖+1)−𝑓(𝑖−1)
aproxima:        2ℎ
                          = 𝑓(𝑖)′ + 𝑂(ℎ2 )

También puede ser aproximada por diferencias ascendentes o descendentes, pero tendremos un
error O(h).

                                                  𝜕2 𝑈
Pero cuando f es función de x e y encontramos          tomando a y constante y conociendo la función
                                                  𝜕𝑥 2
en los siguientes tres puntos de x: x=xi, xi+h y xi-h la diferencia centrada es:

     𝜕 2 𝑈(𝑥𝑖, 𝑦𝑗) 𝑈(𝑥(𝑖 + 1), 𝑦(𝑗)) − 2𝑈(𝑥(𝑖), 𝑦(𝑗)) + 𝑈(𝑥(𝑖 − 1), 𝑦(𝑗)) ℎ2 𝜕 4 𝑈(𝜀𝑖, 𝑦𝑗)
                  =                                                      −
          𝜕𝑥 2                              ℎ2                             12     𝜕𝑥 4
                        𝜕2 𝑈
La misma forma para 𝜕𝑦2 (varia j, i constante).

Las ecuaciones resultantes se aplican en cada nodo de la malla en la que se dividio la malla.

Se escribe la ecuación de diferencias correspondientes a cada punto en las intersecciones (nodos).
Se debe considerar información conocida de la solución en los bordes (condiciones de borde) y/o en
el tiempo inicial(condición inicial). Se plantea un sistema de ecuaciones lineales con los datos
conocidos y las incognitas de interior de las mallas; finalmente se resuelve el sistema de ecuaciones
linales resultante.

Ecuaciones diferenciales elípticas

Poseen condiciones de borde. No dependen del tiempo. Se aplican para resolver problemas
estacionarios, tales como: Distribución de calor en sólidos. Difusión de Partículas. Vibración de una
membrana.

Se subdivide la región con líneas equiespaciadas paralelas a x e y. se expresa la ecuación diferencial
como una ecuación en diferencias (se eliminan los términos de los error, por tal motivo se expresan
como aproximaciones).

              𝜕2 𝑈(𝑥,𝑦)  𝜕2 𝑈(𝑥,𝑦)
Expresamos       𝜕𝑥 2
                        + 𝜕𝑦2 = 0 eliminando el termino del error.

Si se toma h=k, queda como:

                       1
        ∇2 𝑢(𝑖, 𝑗) =      (𝑢(𝑖 + 1, 𝑗) + 𝑢(𝑖 − 1, 𝑗) + 𝑢(𝑖, 𝑗 + 1) + 𝑢(𝑖, 𝑗 − 1) − 4𝑢(𝑖, 𝑗)) = 0
                       ℎ2
La aproximación tiene O(h2) de error, mostrando que u es suficientemente suave. Dado que se
conoce el orden del error, se podría resolver con la precisión deseada haciendo h tan pequeño como
se desee. En la practica, sin embargo, el numero de ecuaciones crece muy rapidop al disminuir h y
las matrices que se deben almacenar son muy grandes. Estas matrices grandes que resultan de h
pequeños, son ralas, pero son tridiagonales, son de banda, donde los elementos dentro de las bandas
cambian. Un mejor método es alguno indirecto, por ejemplo: Gauss-Siedel, teniendo en cuenta que
las matrices son diagonalmente dominantes.

---

<!-- Page 32 -->

La mayor ventaja de los métodos indirectos es la reducción del espacio de memoria con grandes
sistemas. Hay una reducción del tiempo de ejecución muy significativa. La tolerancia final debe
elegirse considerando si los parámetros del sistema conocido son de gran precisión o no. Como la
velocidad de convergencia depende de los valores iniciales, conviene tener en cuenta una buena
estimación inicial.

Una técnica es resolver el sistema con una malla tosca, consiguiendo una solución rápida y
utilizando esos puntos como valores iniciales para calcular el resto.

Otra técnica es la sobre-relajacion, reordenando la ecuación y utilizando un factor w. La aceleración
máxima se obtiene para un valor optimo de w entre 1 y 2. No siempre predecible a priori.

                         (𝑢(𝑖 + 1, 𝑗)𝑘 + 𝑢(𝑖 − 1, 𝑗)𝑘 + 𝑢(𝑖, 𝑗 + 1)𝑘 + 𝑢(𝑖, 𝑗 − 1)𝑘 − 4𝑢(𝑖, 𝑗)𝑘 )
𝑢(𝑖, 𝑗)𝑘 = 𝑢(𝑖, 𝑗)𝑘 + 𝑤 [                                                                        ]
                                                            4

Ecuaciones diferenciales parabólicas

Obedecen la siguiente forma:

                                         𝜕2𝑈 𝜕2𝑈          𝜕𝑈
                                       𝑘( 2 +    2
                                                   ) = 𝐶𝑝
                                         𝜕𝑥   𝜕𝑦          𝜕𝑡

Poseen condiciones iniciales y de borde. Dependen del tiempo. Se aplican para resolver
problemas, tales como: Conducción transitoria del calor. Difusión transitoria de neutrones.
Comportamiento de Fluídos.

La función solución del problema (función u) no solamente obedece la ecuación diferencial dada
sino que además debe satisfacer una condición inicial y un conjunto de condiciones de borde.

*Método explicito

Reemplazar las derivadas parciales por diferencias finitas:

               𝜕2 𝑈   𝑈(𝑖+1)𝑗 −2𝑈(𝑖)𝑗 +𝑈(𝑖−1)𝑗
               𝜕𝑥 2
                    =           ∆𝑥 2
                                               + 𝑂(∆𝑥 2 ) diferencia centrada (posición)

                     𝜕𝑈   𝑈(𝑖)𝑗+1 −𝑈(𝑖)𝑗
                     𝜕𝑡
                        =       ∆𝑡
                                         + 𝑂(∆𝑡) diferencia ascendente (tiempo)

Con subíndices se denota la posición y con los supraindices el tiempo. Los términos del error son
del orden de la diferencia.

Resolviendo para Ui(j+1) se obtiene un método en diferencias ascendentes subdividiendo en
intervalos equiespaciados.

                            𝑘∆𝑡                                       2𝑘∆𝑡
              𝑢(𝑖)𝑗+1 =             (𝑢(𝑖 + 1)𝑗 + 𝑢(𝑖 − 1)𝑗 )) + (1 −          ) 𝑢(𝑖)𝑗
                          𝐶𝑝(∆𝑥 2 )                                  𝐶𝑝(∆𝑥 2 )

---

<!-- Page 33 -->

Entonces se hallan los valores de u en cada punto interior para t=t1 ya que los valores t=to están
dados por las condiciones iniciales. Se pueden calcular en el punto t=t2 usando los valores
encontrados para t=t1 como condiciones iniciales y de esta manera calcular la solución paso a paso
en el tiempo.
                          1
Si r = ½  𝑢(𝑖)𝑗+1 = 2 (𝑢(𝑖 + 1)𝑗 + 𝑢(𝑖 − 1)𝑗 ))

                       𝑘∆𝑡
Si el valor de 𝑟 =             se elige menor que ½  se obtiene una mejora en la exactitud. Eligiendo
                     𝐶𝑝(∆𝑥 2 )
r = 1/6 se obtiene una ventaja para minimizar el error de truncamiento. Esta exactitud esta limitada
por los errores que dependen del tamaño de Δx. Si r se elige mayor que ½ , si bien se reducen los
cálculos, se genera inestabilidad, provocando error.

En cada punto interior, la temperatura en cualquier punto la final de cada periodo de tiempo, es el
promedio de las temperaturas en los puntos adyacentes al comienzo de cada periodo de tiempo. Las
temperaturas finales están dadas por las condiciones de borde.

*Metodo implícito (Cran-Nicolson)

                                                𝜕2𝑈     𝜕𝑈
                                                   2
                                                     =𝐶
                                                𝜕𝑥      𝜕𝑡
En el método explicito aparecían ordenes de error mezclados porque se usaban diferencias
centradas para la distancia y ascendentes para el tiempo.

                              𝑈(𝑖)𝑗+1 −𝑈(𝑖)𝑗
Sin embargo, el cociente:           ∆𝑡
                                             puede ser considerado como una diferencia central si la
tomamos en correspondencia al punto central del intervalo de tiempo.

Para llevar la distancia a un cociente de diferencias centrales también corresponde el punto medio
del tiempo.

Hay que tomar el promedio de los cocientes de diferencias al principio y al final del intervalo de
tiempo:

                                                𝜕2𝑢      𝜕𝑢
                                                   2
                                                     = 𝐶
                                                𝜕𝑥       𝜕𝑡

      1 (𝑢(𝑖 + 1)𝑗 − 2𝑢(𝑖)𝑗 + 𝑢(𝑖 − 1)𝑗 )) (𝑢(𝑖 + 1)𝑗+1 − 2𝑢(𝑖)𝑗+1 + 𝑢(𝑖 − 1)𝑗+1 ))
        (                                 +                                         )
      2               ∆𝑥 2                                  ∆𝑥 2
                  𝑢(𝑖)𝑗+1 − 𝑢(𝑖)𝑗
              =𝐶
                        ∆𝑡



Si r =1 (−𝑢(𝑖 + 1)𝑗+1 + 4𝑢(𝑖)𝑗 − 𝑢(𝑖 + 1)𝑗+1 ) = 𝑢(𝑖 − 1)𝑗 + 𝑢(𝑖 + 1)𝑗

Una de las ventajas de este método es que es estable para cualquier valor de r, y además para
pequeños valores de r es mas exacto.

---

<!-- Page 34 -->

La nueva temperatura: u(i)j+1 no esta en términos de las temperaturas conocidas del tiempo del paso
anterior pero si es función de temperaturas desconocidas en puntos adyacentes. Por este motivo es
un método implícito. Los valores de u en t=t1 no son funciones de valores en t=to pero si envuelven
otros valores de u en el mismo paso de t.

Es un sistema tridiagonal, en cada paso se debe resolver un sistema de ecuaciones.

Ecuaciones diferenciales hiperbolicasnecesario tener valores de u en un paso anterior al inicial.
Como la función de

                 𝜕2 𝑢    𝑇𝑔 𝜕2 𝑢        𝑇𝑔(∆𝑡)2               ∆𝑥
Son de la forma: 𝜕𝑡 2 = 𝑤 𝜕𝑥 2 y 𝑟 = 𝑤 (∆𝑥)2 = 1 ∆𝑡 =
                                                                 𝑇𝑔
                                                             √
                                                                 𝑤


Cuando se reemplaza por diferencias finitas, estas no poseen términos de error mezclados. Con el
r=1 se obtiene estabilidad y convergencia.

Para obtener un nuevo valor de u en el nodo i-esimo se suman los dos últimos valores de u
calculados en nodos a la derecha y a la izquierda y se resta el valor en el nodo i en el paso anterior
de tiempo.

Para obtener el valor para el primer paso de tiempo es necesario tener valores de u en un paso
anterior al inicial. Ejemplo: como la función de la cuerda vibrando esuna función periódica, el
punto inicial es solamente un instante arbitrario en el que se conocen el desplazamiento y la
velocidad. Esto sugiere que los valores de u en t=Δt pueden obtenerse a partir de velocidades
iniciales especificadas:
                             1
1° paso de tiempo: 𝑢(𝑖)𝑗 = 2 (𝑢(𝑖 + 1)0 + 𝑢(𝑖 − 1)0 ) + 𝑔(𝑥)∆𝑡

Luego: 𝑢(𝑖) 𝑗+1 = 𝑢(𝑖 + 1)𝑗 + 𝑢(𝑖 − 1)𝑗 − 𝑢(𝑖)𝑗+1

---

<!-- Page 35 -->

APROXIMACION DE FUNCIONES E INTEGRALES

Dada una función discreta (puntos dato), se desea obtener una función contínua que aproxime a la
primera, de acuerdo a un cierto criterio de aproximación.

*Funciones aproximantes: si la función f(x) que deseamos aproximar tiene la propiedad de ser
continua en un intervalo finito, puede ser aproximada convenientemente con un polinomio como lo
establece el teorema de Weirstrass, debido a que el polinomio también es continuo.

Sea el conjunto S tal que: S={f(x) tal que f(x) pueda expresarse exactamente como combinación
lineal (o no) de ciertas funciones coordenadas {hk(x)}, k=1, 2, …, m}.

Se selecciona un conjunto apropiado de funciones coordenadas g0(x), g 1(x),…, gn(x).

Sea el conjunto Sn tal que: Sn = {p(x) tal que p(x) pueda ser expresada exactamente como
combinación lineal (o no) de funciones coordenadas {gk(x)}, k=0, 1, 2,..., n}.

Sn= {pn(x) tal que pn(x) pueda expresarse exactamente como combinación lineal de 1, x, x2,…, xn}.
En este caso gk(x) = xk, k=0, 1, 2, …, n. Y las componentes p n (x) del conjunto Sn son polinomios
de grado menor o igual a n.

Si el objetivo es aproximar una cierta f(x) ∈ S, se selecciona en Sn una función p(x) cuyas
propiedades se acerquen lo más posible a las propiedades conocidas de f(x).

En general, una función aproximante lineal, tendrá la forma:

                            f(x) ≈ p(x) = aogo(x) + a1g1(x) + … + angn(x)

*Criterios de aproximación: criterio que se debe utilizar para determinar constantes en la función
aproximada  4 criterios: interpolación, spline cubico, cuadrados minimos y error minimo.

Aproximacion por polinomio de Taylor

Encuentra un polinomio de grado n que esta lo suficientemente cerca de la función dada, alrededor
del punto. (Esto de: “lo suficientemente cerca” cuando la función dad coincide con el polinomio en
el punto y también lo hace en k derivadas).

                                             p(x0) = f(x0)

                                   pn(xo)k= fk (xo) para k=1,2,3,...

Expresando el desarrollo de Taylor de f(x) alrededor del punto xo, tenemos:

                                                        (x − xo)2                (𝑥 − 𝑥𝑜)𝑛
       p(x) = f(xo) + f ′( xo )( x − xo ) + f ′′(xo )             + ⋯ + f(n)(𝑥𝑜)
                                                            2!                       𝑛!
                                          𝑓𝑛+1 (𝜀(𝑥𝑥))(𝑥−𝑥𝑜)𝑛
Cuyo error es: 𝑝(𝑥) − 𝑓(𝑥) = 𝑅𝑛(𝑥) =             (𝑛+1)!

---

<!-- Page 36 -->

Criterios de interpolación usando polinomios

*Polinomio interpolante: para encontrar pn(x) debemos calcular los coeficientes del polinomio:

                                 Pn(x)= ao + a1x + a2x2 +…+ anxn.

Para estimarlo se lo especializa en los puntos donde se los quiere hacer pasar y se resuelve el
sistema de ecuaciones obteniéndose los coeficientes. Pero si n es grande, el sistema de ecuaciones
se transforma en mal condicionado. Por lo tanto no es un buen camino para hallar ai.

Si se disponen de n+1 puntos de la función f(x), el polinomio interpolante que pasa por ellos es
único. Si hubiera dos polinomios, la diferencia entre ellos seria un polinomio de grado n a lo sumo.
Pero como coinciden en los n+1 puntos, ese polinomio de grado n tiene n+1 raices distintas, lo cual
es imposible a menos que sea el polinomio nulo, en cuyo caso no habira dos polinomios
aproximantes.

Unicidad del polinomio interpolante: Dados n+1 puntos de la función f(x), el polinomio interpolante
que pasa por todos ellos es único.

*Polinomio de Lagrange:

-nodos equiespaciados o no:
                                       𝑛     𝑛
                                                     (𝑥 − 𝑥𝑖)
                                      ∑ ∏                     𝑦𝑘
                                                    (𝑥𝑘 − 𝑥𝑖)
                                      𝑘=0 𝑖=0,𝑖≠𝑘

                   Xi: datos conocidos, k:numero de términos (puntos sumados)

-nodos equiespaciados:

                                                          𝑛        𝑛
                                 (−1)𝑛                      (−1)𝑘 ( )
                         𝑝𝑛(𝑥) =       𝑠(𝑠 − 1) … (𝑠 − 𝑛) ∑        𝑘 𝑦𝑘
                                   𝑛!                         𝑠−𝑘
                                                             𝑘=0

              Siendo (s-1), (s-2), …, (s-n) el polinomio de Wilkinson que es inestable.

*Error de interpolación:

                                                                   𝑓 𝑛+1 (𝜀)
                           𝐸(𝑥) = (𝑥 − 𝑥𝑜)(𝑥 − 𝑥1) … (𝑥 − 𝑥𝑛)
                                                                   (𝑛 + 1)!

En los nodos el error es cero porque el polinomio pasa por el punto conocido (asi se calculo).

La formula del error es un resultado teorico importante ya que los polinomios de Lagrange se usan
para métodos numéricos de derivación e integración.

Las cotas de error para esas técnicas surgen de la formula de error de Lagrange. Sin embargo, su
uso esta restringido a funciones cuyas derivadas tengas cotas conocidas como las logarítmicas o
trigonométricas.

---

<!-- Page 37 -->

Si los puntos son equiespaciados: (x=xo+sh)

                                                                ℎ𝑛+1 𝑓 𝑛+1 (𝜀)
                                𝐸𝑟𝑟𝑜𝑟 = 𝑠(𝑠 − 1) … (𝑠 − 𝑛)
                                                                  (𝑛 + 1)!

La aproximación hecha dentro del intervalo de trabajo [a,b] con el polinomio pn(x) constituye la
interpolación, mientras que la estimación fuera de [a,b] con el mismo polinomio se llama
exrapolacion.

*Interpolacion con diferencias finitas:

-puntos equiespaciados únicamente y utilizando diferencias ascendentes.

Si f(x) es un polinomio de grado n, ladiferencia de orden n es una constante, y la de orden n+1 es
cero en todos sus valores. Cuando la función tabulada se comporta como un polinomio, podemos
aproximarlapor un polinomio el cual parace imitar. Una manera fácil de hallarlo es el polinomio
interpolante de Newton con diferencias ascendentes:

                                           𝑠(𝑠 − 1) 2         𝑠(𝑠 − 1) … (𝑠 − 𝑛) 𝑛
                𝑝𝑛(𝑥) = 𝑦𝑜 + 𝑠𝛥𝑦𝑜 +                ∆ 𝑦𝑜 + ⋯ +                   ∆ 𝑦𝑜
                                              2!                      𝑛!
Siendo Δn =Δ(Δn+1f(x))  incremente de la función (resta entre puntos).

-puntos no equiespaciados: se usa el polinomio interpolante de Newton con diferencias divididas.

                    Pn(x)= yo + (x-xo)(x-x1)D2 yo +…+ (x-xo)(x-x1)…(x-xn)Dn yo

                                               𝐷 𝑛−1 𝑓(𝑥𝑖 + 1) − 𝐷 𝑛−1 𝑓(𝑥𝑖)
                                 𝐷 𝑛 𝑓(𝑥𝑖) =
                                                      𝑥(𝑖 + 𝑛) − 𝑥(𝑖)

Interpolacion cubica de spline

La interpolación anterior en polinomios de grado alto, con naturaleza oscilatoria, le hace perder
efectividad. Conviene usar aproximación polinómica segmentaria, dividir el intervalo de
aproximación y contruir un polinomio diferente en cada subintervalo.

*Polinomio interpolante: Dada una función f definida en [a, b] y un conjunto de números, llamados
nodos, a = x0 < x1 < x2 <…< xn = b, un polinomio interpolante cúbico spline S, para f, es una
función que satisface las siguientes condiciones:

a) S es un polinomio cúbico denotado Sj en el subintervalo [x j, x j+1], para cada j=0, 1,..., n-1.

b) S(xj) = f(x j ), para cada j=0, 1,..., n.

c) Sj+1 (x j+1) = Sj (x j+1), para cada j=0, 1,..., n-2.

d) S' j+1 (x j+1) = S' j (x j+1 ), para cada j=0, 1,..., n-2.

e) S''j+1(x j+1) = S''j (x j+1), para cada j=0, 1,..., n-2.

---

<!-- Page 38 -->

Además dicha función debe satisfacer alguna de las siguientes condiciones de frontera:

                              i. FRONTERA LIBRE S''(x0) = S''(xn) = 0

                       ii. FRONTERA SUJETA S'(x0) = f '(x0) y S'(xn) = f '(xn)

La forma general de un polinomio cubico de Spline:

                             Sj(x)=aj+bj( x−x j)+ cj( x−x j )2 +dj(x−x j)3

Aplicando la condición: S(xj) = f(xj) Sj(xj)=aj=f(xj)

Para completar el sistema de ecuaciones (tenemos n+1 incognitas) y el sistema esta deifiido para
j=1,…, n-1, por lio tanto usando las condiciones de frontera libre o sujeta se encuentran las n+1
ecuaciones.

Si la curva no tiene derivada continua en sus puntos, deben usarsespline distintos (trazadores).
Dentro de cada trazado se cumple el criterio cubico de spline. Cuando alguna de las restricciones
del criterio falla, da origen a otro trazado.

*Procedimiento de calculo:

1) Los valores de aj y hj se obtienen a partir de los datos y con ellos se arma el sistema.

2) Resolviendo el sistema tridiagonal planteado, se obtienen los valores de cj.

3) Con los valores de aj y cj se calculan los valores de bj.

4) Con los valores de cj y hj se calculan los valores de dj.

*Aplicaciones:

Se utilizan cuando es necesario que la/las funciones de interpolación pasen no solamente por los
puntos dato, sino que además, copien fielmente la forma enmarcada por los mismos. Por esta razón
son ampliamente utilizados en programas de dibujo y sistemas de Diseño Asistido por Computadora
(CAD).

Su principal ventaja es que los polinomios resultantes son de grado bajo.

La desventaja es que se trata de un tipo de interpolación segmentada.

Aproximacion por minimos cuadrados

Se utiliza un polinomio de grado n como función aproximante.

Para determinar los coeficientes del polinomio, se establece como criterio de aproximación, que la
diferencia entre los valores de la función y los del polinomio evaluado en cada uno de los puntos
dato debe ser mínima.

El grado del polinomio se elige y no está determinado por la cantidad de puntos dato.

---

<!-- Page 39 -->

Se busca minimizar la función:
                                                                        2
Pn(x)= ao + a1x + a2x2 +…+ anxn  F(ao,a1,…,an) = ∑𝑀                  𝑀
                                                   𝑘=1(𝑦𝑘 − 𝑃(𝑥𝑘)) = ∑𝑘=1 𝜀𝑘
                                                                             2


Para obtener el minimo, calculamos las derivadas de F, con respecto a cada coeficiente, y las
igualamos a cero:

                                  ∂F/∂ai = 0, para i= 0, 1, 2,…, n.

Finalmente se obtiene el siguiente sistema normal:

                      ∑𝑛𝑗=0 𝑎𝑗( ∑𝑀
                                 𝑘=1(𝑥𝑘)
                                         𝑗+1
                                             ) = ∑𝑀       𝑖
                                                  𝑘=1 𝑦𝑘𝑥𝑘 , i = 0, 1, …, n

Habra tantos sistemas normales como polinomios aproximantes se desee. Para cada n tenemos
distintos polinomios y en consecuencia: disponemos de varios polinomios aproximantes usando el
criterio de cuadrados minimos.

Además puede usarse una función peso w(x):
                                    𝑀                   𝑀

                                   ∑ 𝑤(𝑥𝑘 )[𝑦𝑘 − ∑ 𝑎𝑗𝑥 𝑘 ]2
                                   𝑘=1                  𝑗=0

Como hay varios polinomios aproximantes, utilizamos un criterio para elegir el mejor:

-aproximacion por graficos: estimación gruesa.

-varianza minima:

                                                     ∑𝑀
                                                      𝑘=1 𝜀𝑘
                                                             2
                                         𝜎 2 (𝑛) =
                                                     𝑀−𝑛−1
Mide cuanto se aproxima el polinomo a los datos y el esfuerzo computacional involucrados.

-valor medio cuadrático (RMS):

                                                ∑𝑀 (𝜀𝑘 2 )
                                         𝑅𝑀𝑆 = √ 𝑘=1
                                                   𝑀

Mide el ajuste del polinomio con respecto a los datos, únicamente.



*Aplicaciones

Sirven para aproximar grandes conjuntos de puntos, pudiendo elegir el grado del polinomio
aproximante. Esto permite obtener un modelo matemático simplificado del fenómeno representado
por los datos.

---

<!-- Page 40 -->

Como el criterio de aproximación del método se basa en minimizar el error entre los datos y el
aproximante, es posible que dicho polinomio, no coincida exactamente con ninguno de los puntos
dato.

Cada vez que cambiamos el polinomio aproximante, se debe resolver un sistema normal.

El sistema normal se hace inestable para n grandes. Pasa subsanar el inconveniente utilizan
polinomios interpolantes ortogonales.

Aproximacion por error minimo

 Se llama aproximación minimax y se trata de reducir al minimo la magnitud máxima de la
diferencia entre función aproximada y aproximante en [a,b]:

                                   Min [max a< x< b |f(x)- P(x)|]

---

<!-- Page 41 -->

INTEGRACION NUMERICA

La integracion numérica se encarga cuando la integral no tiene deriva explicita, cuya antiderivada
tiene valores que no son fácilmente obtenibles o la función está expresada en forma discreta.

El método básico de resolución se llama cuadrática numérica y se usa la formula:
                     𝑛                          𝑏            𝑛

                    ∑ 𝑀𝑖𝑓(𝑥𝑖) → 𝐼(𝑓) = ∫ 𝑓(𝑥) 𝑑𝑥 = ∑ 𝑀𝑖𝑓(𝑥𝑖) + 𝐸𝑅𝑅𝑂𝑅
                    𝑖=0                         𝑎           𝑖=0

Si se conocen los valores de las abscisas xi con i=0,1,..., n y éstos son equiespaciados, se utilizarán
las fórmulas de Newton Cotes para hallar los valores de Mi.

Si no se conocen los valores de xi y de Mi se utilizarán las fórmulas Gaussianas.

Otra forma consiste en hallar la Serie de Taylor e integrar el polinomio resultante al truncar la
misma.

Metodo de Newton-Cotes

Consiste en aproximar por un polinomio interpolante los puntos de la función f(x) y luego integrar
dicho polinomo. Si se considera el error de interpolación, se obtiene:
                                    𝑏                   𝑏           𝑏
                          𝐼(𝑓) = ∫ 𝑓(𝑥) 𝑑𝑥 = ∫ 𝑃𝑛(𝑥) 𝑑𝑥 + ∫ 𝐸(𝑥) 𝑑𝑥
                                    𝑎                   𝑎          𝑎

                                𝑏                   𝑏
                                                  𝑠(𝑠 − 1) … (𝑠 − 𝑛) 𝑛+1 𝑛+1
                 𝐸𝑅𝑅𝑂𝑅 = ∫ 𝐸(𝑥) 𝑑𝑥 = ∫                              ℎ 𝑓      (𝜀)𝑑𝑥
                                𝑎               𝑎      (𝑛 + 1)!

El rango de ajuste del polinomoi no tiene que coincidir necesariamente con el de integración (puede
ser menor, mayor o igual). Aquellas formulas donde los extramos de integración coinciden con el
intervalo de interpolación donde se trabajo el polinomio se llaman formulas cerradas de Newton-
Cotes. Las otras se llaman formulas abiertas.

Las fórmulas de Newton-Cotes más utilizadas son aquellas que poseen mejor ajuste y menor error
de redondeo, es decir, aquellas que utilizan un polinomio de interpolación de grado bajo.




-Trapecios simples: dados dos puntos, se hace pasar un polinomo interpolante de grado 1.
                           𝑥1              𝑥1
                                                                  ℎ
                          ∫ 𝑓(𝑥) 𝑑𝑥 ≈ ∫ (𝑦𝑜 + 𝑠𝛥𝑦𝑜) 𝑑𝑥 =            [ y1 − yo]
                          𝑥0              𝑥0                      2

---

<!-- Page 42 -->

𝑥1                   𝑥1
                                                  𝑠(𝑠 − 1) 𝑛+1 𝑛+1           ℎ3
            𝐸𝑅𝑅𝑂𝑅 = ∫ 𝐸(𝑥) 𝑑𝑥 = ∫                         ℎ   𝑓    (𝜀)𝑑𝑥 = −    f ′′(ε1)
                         𝑥0                    𝑥𝑜    2!                      12

                                               Donde xo< ε1< x1

-Trapecios compuestos: dado el intervalo [a,b] se pueden obtener subintervalos equiespaciados o no
y aplicar la regla de trapecios a cada uno de esos subintervalos. La integral se aproxima por la suma
del área de cada trapecio

b-a= nh, n=numero de subintervalos, n+1= cantidad de puntos, h=amplitud.
                                      𝑥(𝑖+1)
                                                          ℎ
                                    ∫       𝑓(𝑥) 𝑑𝑥 ≈       [ y(i + 1) − yi]
                                     𝑥𝑖                   2

Por lo tanto, si extendemos esta expresión para calcular la integral aproximada dentro del
intervalo [a, b] y considerando n puntos equiespaciados, tenemos:

                                        𝑏           𝑛−1
                                                 ℎ
                                    ∫ 𝑓(𝑥) 𝑑𝑥 ≈ ∑ [ y(i + 1) − yi]
                                     𝑎           2
                                                    𝑖=0

                      ℎ3                           (𝑎 − 𝑏)ℎ2
𝐸𝑅𝑅𝑂𝑅 𝐿𝑂𝐶𝐴𝐿 = −          f ′′(ε1), 𝐸𝑅𝑅𝑂𝑅 𝐿𝑂𝐶𝐴𝐿 = −           f ′′(ε) → suma errores locales
                      12                              12
Cuantos mas trapecios se tomen, mejor será la estimación. Pero se debe tener cuidado con la
acumulación de errores provocados por la cantidad de cálculos. Se debe buscar un criterio
apropiado buscando un balance entre precisión y propagación de errores.

Es sencillo, sirve para cualquier cantidad de puntos, no integra con demasiada exactitud a menos
que la distancia entre puntos sea pequeña.

-Regla de Simpson 1/3

Se espera que la integración sea exacta cuando f(x) es un polinomio de segundo grado o menor.
Pero, sin embargo, la regla de Simpson es exacta cuando f(x) es un polinomio de tercer grado o
menor  mismo error si se usa un polinomio cubico o cuadrático.

Simple
             𝑥2                𝑥2
                                                    𝑠(𝑠 − 1) 2        ℎ
           ∫ 𝑓(𝑥) 𝑑𝑥 ≈ ∫            (𝑦𝑜 + 𝑠𝛥𝑦𝑜 +            𝛥 𝑦𝑜) 𝑑𝑥 = [ yo + 4y1 + y2]
            𝑥0                 𝑥0                       2             3

Para estimar el error de truncamiento del método, utilizaremos el desarrollo en Serie de Taylor del
valor aproximado de la integral, obtenida por 1/3 de Simpson.

                                                      ℎ                     1
              𝐸𝑅𝑅𝑂𝑅 𝐷𝐸 𝑇𝑅𝑈𝑁𝐶𝐴𝑀𝐼𝐸𝑁𝑇𝑂 =                   [ yo + 4y1 + y2] = − ℎ5 𝑦𝑜 (𝑣)
                                                      3                     90

---

<!-- Page 43 -->

ℎ4            2
                            𝐸𝑅𝑅𝑂𝑅 =      f ′′′(ε) ∫ 𝑠(𝑠 − 1)(𝑠 − 2) 𝑑𝑥 = 0
                                      3!           0

Para un polinomio de cuarto grado:

                        ℎ5 (iv)    2
                                                                 ℎ5 (iv)
                𝐸𝑅𝑅𝑂𝑅 =    f (ε) ∫ 𝑠(𝑠 − 1)(𝑠 − 2)(𝑠 − 3) 𝑑𝑥 = −    f (ε)
                        4!        0                              90

Sencillo, cantidad impar de puntos, error de integración pequeño.

Compuesta

Si tenemos un número impar de puntos equiespaciados dentro de nuestro intervalo de integración,
podemos aplicar la regla de 1/3 de Simpson en forma repetida, y si luego sumamos las áreas,
obtenemos:
         𝑏
                      ℎ
      ∫ 𝑓(𝑥) 𝑑𝑥 =       [ yo + 4y1 + 2y2 + 4y3 + ⋯ + 4y(n − 1) + yn] + ERROR GLOBAL
         𝑎            3

Sumando los errores locales de cada uno de los arcos de paráb

ola, obtenemos una expresión para el error global.

                                 ℎ5 (iv)                    n       (𝑏 − 𝑎)ℎ4 (iv)
             𝐸𝑅𝑅𝑂𝑅 𝐺𝐿𝑂𝐵𝐴𝐿 = −       [f (ε1) + ⋯ + f (iv) (ε( )) = −           f (ε)
                                 4!                         2          180
-Regla de Simpson 3/8

Simple

Está basado en la integral de una aproximación polinomica de 3er. Grado:
                       𝑥3             𝑥3
                                                     3ℎ
                     ∫ 𝑓(𝑥) 𝑑𝑥 ≈ ∫ 𝑝3(𝑥) 𝑑𝑥 =           [ yo + 3y1 + 3y2 + y3]
                      𝑥0              𝑥0              8

                                                          3ℎ5 (v)
                                𝐸𝑅𝑅𝑂𝑅 𝐿𝑂𝐶𝐴𝐿 = −               f (ε)
                                                          80

                                           Donde xo≤ ε ≤ x3

Compuesta

El intervalo [a,b] debe subdividirse en un numero de subintervalos múltiplo de 3:
                                      𝑥3             𝑥3
                                     ∫ 𝑓(𝑥) 𝑑𝑥 ≈ ∫ 𝑝3(𝑥) 𝑑𝑥
                                      𝑥0             𝑥0

             3ℎ
                [ yo + 3y1 + 3y2 + ⋯ + 2y(n − 2) + 3y(n − 1) + yn] + 𝐸𝑅𝑅𝑂𝑅 𝐺𝐿𝑂𝐵𝐴𝐿
              8

---

<!-- Page 44 -->

(𝑏 − 𝑎)ℎ4 (v)
                             𝐸𝑅𝑅𝑂𝑅 𝐺𝐿𝑂𝐵𝐴𝐿 = −                     f (ε)
                                                           80

                                            Donde xo≤ ε ≤ xn

Es mas complicado que Simpson 1/3, cantidad de puntos: 3n+1 (siendo n el nuermor de arcos),
error un poco mayor que 1/3 de Simpson.

Formulas abiertas

Emplean puntos equiespaciados pero no requieren valores funcionales en uno o ambos de los
extremos de integración.
                                    𝑏              𝑏
                                  ∫ 𝑓(𝑥) 𝑑𝑥 ≈ ∫ 𝑝(𝑛 − 2)(𝑥) 𝑑𝑥
                                   𝑎              𝑎

P(n-2)(x) puede se dada por polinomios interpolantes de Newton con diferencias finitas. Esto da lugar
a una familia de fomulas de integración.

*Metodo de Romberg

La integración de Romberg es un método que utiliza inicialmente los valores obtenidos por el
método de los trapecios y posteriormente aplica el proceso conocido como ”extrapolación de
Richardson” para obtener correcciones a las aproximaciones anteriores.

Sean n1 y n2 dos cantidades de trapecios distintas. Y sea I* el verdadero valor de la integral y In el
valor de la integral aproximada por n trapecios.

                                           I*=In1+En1=In2+En2

Siendo n1 y n2 diferente cantidad de trapecios

                                             (𝑏 − 𝑎)ℎ2
                                        𝐸𝑛2            f ′′(ε2)
                                            = 12𝑛2 2
                                        𝐸𝑛1 (𝑏 − 𝑎)ℎ
                                               12𝑛1    f ′′(ε1)

                               Donde ξ 1 y ξ 2 se encuentran en (a, b)

Asumiendo f ′′(ε2) = f ′′(ε1) se llega a:

                                                       𝐼 𝑛2 − 𝐼 𝑛1
                                        𝐼 ∗ = 𝐼 𝑛1 +
                                                             𝑛1 2
                                                       1−[      ]
                                                             𝑛2
                                               4     1
                                          𝐼 ∗ = 𝐼𝑛2 − 𝐼𝑛1
                                               3     3
Sistematizando este proceso denominado Extrapolación de Richardson, obtenemos el método de
integración de Romberg.

---

<!-- Page 45 -->

(4𝑗−1 𝑇 (𝑛 + 1, 𝑗 − 1) − 𝑇 (𝑛 , 𝑗 − 1))
                        𝑇(𝑛 , )𝑗 =
                                                   4𝑗−1 − 1
Donde j es el grado del polinomio aproximante y 2 N es la cantidad de Trapecios utilizados para
obtener dicha aproximación.

El método de Romberg se aplica construyendo una tabla de valores como la siguiente:

<!-- Source: Ejercicios resueltos de analisis numerico.pdf -->

<!-- Page 1 -->

Preguntas y respuestas de parciales de
               Análisis numérico para ingeniería

                          Sacado de parciales (2018, 2017, 2016)
                                            Martin Casas
                              Última actualización: 03/12/2018




                                 Primeros parciales
NOTA: saqué los ejercicios resueltos que implican funciones Fortran (suma de series, derivadas,
polinomios e integrales) porque la solución y la eficiencia de la solución es subjetiva. Cualquier
cosa consultar conmigo.



Indicar verdadero o falso justificar las falsas.

    1) El error global de los métodos de resolución de EDO-PVI supera a su error local en
       aproximadamente dos órdenes de magnitud.

    FALSO. El orden del error local es O(ℎ𝑛+1 ) y el del error global es O(ℎ𝑛 ).

    2) Para un mismo valor de paso h, el método de Euler mejorado permite obtener una
       solución más exacta que el de Euler modificado.

    FALSO. Ambos tienen un error local de O(h3 ) por lo que su exactitud depende del problema a
    resolver.

    3) El método de Gauss-Seidel calcula los valores de la iteración k utilizando los valores de la
       iteración k+1.

    FALSO. Usa las iteraciones k y k+1 para calcular la iteración k+1.

---

<!-- Page 2 -->

4) El método de Jacobi no converge si la matriz no es estrictamente diagonalmente
   dominante.

FALSO. El teorema dice que es condición SUFICIENTE PERO NO NECESARIA que la matriz sea
estrictamente diagonalmente dominante para que los métodos de Jacobi y Gauss-Seidel
converjan.

5) Si se perturba solo el vector de términos independientes de un sistema, el error relativo
   de la solución resulta proporcional a la norma de la inversa de la matriz del mismo.

VERDADERO.



6) Los métodos de sobrerelajación SOR se utilizan para acelerar la convergencia.

VERDADERO. Se desarrollaron para acelerar la convergencia de Gauss-Seidel.

7) El método de Gauss-Jordan puede no converger si la matriz no es estrictamente
   diagonalmente dominante.

FALSO. No se puede analizar la convergencia de Gauss-Jordan porque no es un método
iterativo. Que la matriz sea diagonalmente dominante es condición suficiente pero no
necesaria para que converjan los métodos de Jacobi y Gauss-Seidel.

8) El método de refinamiento iterativo se aplica para mejorar los resultados obtenidos por
   Gauss-Seidel.

FALSO. Se aplica a métodos no iterativos como Gauss-Jordan.

9) La inestabilidad de un sistema es directamente proporcional a las normas de la matriz y de
   su inversa.

VERDADERO. Cond(A)=||A||*||𝐴−1 ||

10) El método de Thomas es una adaptación particular del método de Gauss-Jordan.

VERDADERO. Es una adaptación que permite resolver matrices tridiagonales.



a) Exprese en base decimal el valor positivo más próximo al 1024 que puede representarse
   con 32 bits según norma IEEE-754. Es decir, utilizando un bit de signo, 8 para el exponente
   y 23 para la mantisa.

102410 =0|10001001|00000000000000000000000

---

<!-- Page 3 -->

b) Explique en detalle en qué consisten las estrategias de ajuste del paso h para los métodos
   de resolución de EDO-PVI ¿en qué casos utilizaría cada una?

Estrategia 1:
Calculo el error como la diferencia entre el valor calculado mediante un paso h y el calculado
con dos pasos h/2.
Si error>tolerancia => h=h/2
Si error<tolerancia/2 => h =2h
Se usa en Euler (simple, mejorado y modificado) y Runge-Kutta de 4to orden porque no tienen
una forma de calcular el error.

Estrategia 2:
Si error>tolerancia => 𝛼 =0.22
Si error<tolerancia => 𝛼 =0.2
En ambos casos h=h*|𝑡𝑜𝑙/𝑒𝑟𝑟𝑜𝑟| 𝛼
Se usa en Runge-Kutta de 6to orden que calcula el error automáticamente
c) Muestre en forma escrita y grafica las diferencias entre el método de Euler modificado y el
     de Euler mejorado.

Euler modificado:




   Siendo n la iteracion anterior y n+1 la actual, para la iteracion actual se considera un
   promedio entre la derivada y’ en el paso anterior y la derivada en el paso actual calculada
   mediante euler simple.

---

<!-- Page 4 -->

Euler mejorado:




       𝑦̃𝑛+1 es una estimación de valor de y en el punto central del intervalo entre 𝑥𝑛 y 𝑥𝑛+1 ,
       calculado mediante Euler Simple. Luego con este valor se calcula la derivada (pendiente)
       en el medio del intervalo, que se supone como una pendiente promedio valida en el
       intervalo.




Diferencias: aunque ambos trabajan con diferentes derivadas en una misma iteraciones, Euler
Mod. Hace un promedio entre dos derivadas y Euler Mej. Toma como estimación la derivada en el
centro del intervalo.




a) Exprese el número decimal 0.1 en el formato IEEE-754 correspondiente a una variable
REAL(4)

0.110 = 0|01111011|10011001100110011001100

b) Exprese el valor decimal correspondiente a la representación anterior como una suma
de potencias de 2

0.0999999940410 =0.0001100110011001100112

---

<!-- Page 5 -->

c) Un sistema antimisil almacena el valor de una décima de segundo en una variable REAL(4) por
lo que el valor decimal representado es igual a 0.0999999940. Para calcular el tiempo transcurrido,
se multiplica ese valor por el de un contador de décimas de segundo. ¿Cuál es el error en la
determinación del tiempo si el contador ya lleva acumuladas 100 hs? ¿Qué error en la
determinación de la distancia se producirá si el misil viaja a una velocidad de 1676m/s?

En 100 horas hay 6000 minutos, 360000 segundos o 3.6 millones de décimas de segundo.
Entonces el tiempo que mide el contador es t=0.0999999940s*3.6 millones de décimas de
segundo = 359999.9784s = 5999.99964 min = 99.999994 hs. El error en el tiempo es el tiempo real
(100 horas) menos el tiempo medido (99.999994 horas) => 𝑒𝑡𝑖𝑒𝑚𝑝𝑜 =6x10 -6 horas.
La distancia recorrida por el misil es d=360000seg * 1676m/s =603360km
La calculada por el sistema es 𝑑calc = 359999.9784seg * 1676m/s=603359.9638km
El error es 𝑒dist =0.0362016 km =36,2016 metros




    a) Diferencias entre el método de RK4 y RKF

El método de RK4 calcula la pendiente como el promedio ponderado de 4 pendientes: la del punto
inicial del paso, la del punto final y dos intermedias. No posee estimación del error incluida en el
método. El error es O(ℎ4 ).
El método de RKF calcula la pendiente como el promedio ponderado de 6 pendientes.
Además tiene incluida una estimación del error que permite ajustar el paso. Su error es O((ℎ6 ).

    b) Suponga que desea resolver un sistema de 6 EDO, por medio del método de RKF. Explique
        cómo ajustaría el paso h para mantener los errores locales de todas las variables
        involucradas por debajo de una cota establecida.
Estrategia 2 explicada arriba.




                              Segundos parciales
Indicar verdadero o falso. Justificar las falsas.
    1) El método de Newton-Raphson permite hallar raíces complejas de polinomios.

        VERDADERO. (En cambio, bisección no permite determinar raíces complejas)

    2) El método de Punto Fijo Sistemático no converge si |g’(x)|>1.

        FALSO. El método de Punto Fijo Sistemático siempre converge ya que fuerza la
        convergencia a partir de un g(x) que tiene la forma g(x)= x- λ f(x) siendo λ= 1/f’(x)max
        El valor de λ está ajustado para que |g’(x)|<1 (condición de convergencia de punto fijo).

---

<!-- Page 6 -->

3) El método de Bisección permite hallar cualquier tipo de raíces múltiples siempre
   que sean reales.

   FALSO. El método de Bisección no permite hallar raíces de multiplicidad par, ya
   que no es posible determinar el cambio de signo de la función (teorema de
   Bolzano). Un contraejemplo valido seria y= x^2

4) Para aplicar el método de Romberg se necesita conocer f(x) para generar los puntos
   a integrar.

   FALSO. No se necesita conocer la función a integrar, solo una cantidad de 2^n+1
   puntos, siendo 2^n la cantidad de trapecios. Esa cantidad de puntos son un dato,
   aunque se pueden generar mediante la función original.

5) El error de integración del método de 1/3 de Simpson es menor al de Trapecios en
   un orden de magnitud.
   FALSO. Suponiendo que se refiere al método de trapecios COMPUESTOS: es
   menor al de trapecios compuestos en dos órdenes de magnitud.


6) El error de integración del método de 1/3 de Simpson es del mismo orden que el de
   3/8 de Simpson

   VERDADERO.

7) El error de interpolación de Lagrange es igual al obtenido al aproximar la función
   por la serie de Taylor.

   FALSO. La forma de error para el polinomio de Lagrange es muy similar a la del
   polinomio de Taylor, pero el polinomio de Taylor de grado n concentra en x0 toda
   la información conocida alrededor de x0. Lagrange de grado n utiliza la información
   de los valores x0,x1,…,xn en vez de (x-x0)^(n+1) y su fórmula de error contiene
   una productoria de n+1 términos.

8) El primer valor de la solución de una EDDP Hiperbólica se puede calcular siempre
   que la velocidad inicial sea diferente de cero.

   FALSO. A partir de la expresión para el instante inicial se ve claramente que si se
   anula queda: u(i,1)= (u(i+1,0) + u(i-1,0))/2

---

<!-- Page 7 -->

9) La inestabilidad en la resolución de las EDDP Parabólicas por el método de las
   Diferencias Finitas, es debida a que los términos de error de dichas diferencias no
   son del mismo orden.

   VERDADERO.

10) No es posible hallar la solución de una ecuación no lineal por medio del método de
   Bisección, si en algún momento durante el proceso se verifica que f((a+b)/2)=0.


   FALSO. Si bien el algoritmo como esta dado en esta materia no incluye una
   excepción para este problema particular, se puede implementar el programa de
   forma que en f((a+b)/2)=0 o en f(a)=0 el programa no fallara y salga del ciclo DO,
   tomando como raíz (a+b)/2 o f(a) según corresponda.




   Algoritmo de Bisección SIN caso particular.


11) Una de las condiciones para determinar los coeficientes de los polinomios
    aproximantes de Spline Cúbicos es que se cumpla que S0’’(x0)=f ‘’ (x0) y
    Sn’’(xn)=f ‘’ (xn).


   FALSO. Para el cálculo de los coeficientes se pueden usar SOLO DOS distintas
   condiciones de frontera, siendo la más común “frontera libre”: S0’’(x0)=0 y
   Sn’’(xn)=0 y la otra “frontera sujeta”: S0’(x0)=f ‘ (x0) y Sn’(xn)= f ‘ (xn).

---

<!-- Page 8 -->

12) El grado del polinomio aproximante del método de aproximación por mínimos
    cuadrados está determinado por la cantidad de puntos dato.

   FALSO. El grado del polinomio se elige y no está determinado por la cantidad de
   puntos dato. Se puede tener un polinomio lineal obtenido por mínimos cuadrados
   que sea representativo de un conjunto de 20 datos. A partir del sistema de
   ecuaciones lineales obtenido mediante la deducción del método:




   Siendo M la cantidad de puntos y n el grado del polinomio aproximante. Viendo
   finalmente que a diferentes valores de n (elegidos) se obtienen diferentes grados.

13) Un valor de r=1/6 en el método explicito para resolver EDPP permite minimizar el
    error de truncamiento.

   VERDADERO.

14) Para resolver una EDDP Hiperbólica es necesario calcular un valor anterior al
    instante inicial.


   VERDADERO.


15) El error global de la integral obtenida por el método de 3/8 de Simpson es mayor
    que el correspondiente al método de 1/3 de Simpson.


   VERDADERO.
16) No es posible calcular el valor de la integral numérica de un conjunto de 25 puntos,
    utilizando únicamente el método de Romberg.


   FALSO. No indica que se deba hacer en un tramo solo: si se tomaran de a 2^2
   trapecios (5 puntos), se podrían calcular por Romberg 6 tramos individuales y
   sumarlos. En caso de ser menos puntos no sería posible: en caso de tener 10 puntos
   se harían dos tramos y sobrarían dos puntos, ya que el tramo siguiente usa el último
   punto del tramo anterior, quedando así los dos últimos puntos para calcular por el

---

<!-- Page 9 -->

método de Trapecios simple. En el caso de 25 puntos estos puntos sobrantes se
        acumulan hasta llegar a ser 5, pudiendo así hacer 6 tramos.




Compare el método explicito con el método implícito.


Método explícito:
VENTAJAS: Los valores próximos en el tiempo solo dependen de los anteriores, por lo que
el algoritmo es más simple y conlleva un menor costo computacional y es más simple de
implementar.
DESVENTAJAS: Al reemplazar las derivadas por diferencias con distinto orden de error
(Δx^2 contra Δt) se genera inestabilidad en el método. Por ende, solo se puede usar con valores de
r<=1/2 . Esto limita las opciones para elegir Δx y/o Δt. Además, es menos exacto que el implícito.
Puede ser que el Δx y/o Δt que permita r<=1/2 no sea representativo para la evolución del
sistema/problema.

Metodo implícito:

VENTAJAS: al reemplazar las derivadas por diferencias con órdenes de error iguales (Δt/2)^2 y
(Δx^2) el método es estable para cualquier valor de r, por lo que hay mayor libertad para elegir Δx
y Δt. Además, es más exacto que el explícito.

DESVENTAJAS: Los valores próximos en el tiempo no solo dependen de los anteriores, sino que
dependen de los adyacentes para ese tiempo próximo. Esto genera que se debe resolver un
sistema de ecuaciones lineales (tridiagonal) en cada iteración, por lo que se genera un mayor costo
computacional y es más complicado de implementar.




Explique cómo haría para determinar el grado óptimo de una aproximación minimo-
cuadratica, ¿Qué sucede cuando el grado de la aproximación se acerca a la cantidad de
puntos dato?


En el caso de aproximar una función por mínimos cuadrados, el grado del polinomio
aproximante es independiente de la cantidad de puntos datos que se obtienen.

---

<!-- Page 10 -->

Para encontrar el polinomio de grado óptimo se analiza la varianza, cuando sea mínima
entonces este será el grado óptimo. Otro criterio es que en cierto punto la varianza
comenzara a aumentar permanentemente, siendo el polinomio optimo el anterior al
polinomio que comienza con la tendencia de aumento. En cualquiera de los dos casos, si el
error no varía mucho y el denominador disminuye puede ocurrir que para mayores grados
de polinomio la varianza sea mayor.
Con respecto a la segunda pregunta, viendo que el denominador de la varianza es (M-n-1)
se ve que el grado del polinomio no puede ser igual que la cantidad de puntos menos uno,
ya que generaría una indeterminación. Si pasara esto último no se obtendría un polinomio
aproximante sino interpolante.




Suponga que tiene un conjunto de 17 puntos los cuales provienen de la evaluación exacta
de un polinomio cuadrático. Explique cuál es la diferencia entre el valor de la integral de
¼ de Simpson compuesto para ese conjunto de datos y el valor de la integral del polinomio
aproximante obtenido a partir de dichos datos.


Con el método de 1/3 de Simpson se obtienen arcos de parábola mediante ternas de puntos,
obteniendo un polinomio que se ajusta más a la forma real del polinomio. Con un
polinomio aproximante se podría estar obteniendo una forma que es totalmente ajena a la
original. Por ejemplo:




Sabiendo que la integral es el área bajo la curva, usar una función aproximante (mínimos
cuadrados es el único método aproximante visto) no sirve para este caso. En el caso de usar
un polinomio interpolante en el mismo intervalo, seria valido usar 1/3 o el interpolante para
integrar.

---

<!-- Page 11 -->

Dados los puntos de la tabla::
   a) Cuál es el mayor grado del polinomio interpolante de Diferencias Divididas que
      puede obtenerse a partir del siguiente conjunto de datos? Realice los cálculos
      necesarios para justificar su respuesta.
   b) Explique en que difieren los polinomios obtenidos por el método de Lagrange y el
      obtenido por el método de los coeficientes indeterminados. ¿Qué método utilizaría
      en este caso? Justifique.
   c) Dado un conjunto de puntos equiespaciados. En que difiere el polinomio P(s)
      obtenido por diferencias ascendentes y el polinomio P(x) obtenido por diferencias
      divididas.

        x             -0.96         0.58          0.82           2.48          7.24
        f(x)          -0.24         0.145         0.205          0.62          1.81




   a) Haciendo la tabla de diferencias:
       X     F(x) D1 D2 D3 D4
       -0.96 -0.24
                      0.25
       0.58 0.145            0
                      0.25        0
       0.82 0.205            0          0
                      0.25        0
       2.48 0.62             0
                      0.25
       7.24 1.81

       Al tener 5 pares (x,y) pareciera que se podría armar un polinomio interpolante de
       grado 4, pero como se observa en la tabla, las diferencias de orden 2 se anulan. Esto
       implica que se puede armar un polinomio de grado 1 como máximo.


   b) Mediante coeficientes indeterminados, el polinomio obtenido será de la forma:

       Pn(x)= a0 + a1*x+a2*x^2+…+ an*x^n

---

<!-- Page 12 -->

Utilizando el criterio de interpolación (Pn(xi)=f(xi)=yi) se armará un sistema de
   ecuaciones lineales al especializar Pn en los pares (x,y) dato, para despejar los “ai”
   con i=0,…,n siendo n el grado de Pn(x) y n+1 la cantidad de puntos.

   En el polinomio de Lagrange se cumple la condición de interpolación, pero la forma
   es:




   Por la unicidad del polinomio interpolante, por ambos métodos se llegara al mismo
   polinomio si se trabajara algebraicamente, por lo que usaría cualquiera de los dos
   métodos (aunque si la matriz para el primer método fuera grande se volvería
   inestable, pero en este caso no hay problema).

c) En el caso de Newton ascendente se obtiene un polinomio de la forma:




En cambio, para diferencias divididas se obtiene:




Para Newton ascendente, los puntos deben estar equiespaciados, mientras que para el de
diferencias divididas funciona además para puntos NO equiespaciados.

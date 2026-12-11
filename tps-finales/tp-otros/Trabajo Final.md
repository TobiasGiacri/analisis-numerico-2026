<!-- Source: Trabajo Final.odt -->

Trabajo Final – Análisis Numérico

Métodos Multipaso para Resolución de EDO

Integrantes:

García, Luciano Andrés.

Lanzillotta, Franco.

Troncoso, Luciano Gabriel.

Fecha de entrega: 30/11/2016

Introducción:

Una ecuación diferencial ordinaria (EDO) es una ecuación que contiene derivadas de una función con respecto a una sola variable independiente. Muchos problemas de Ingeniería se modelan con EDO, por lo que es de gran importancia hallar su solución. Algunos métodos generales de resolución de EDO permiten encontrar soluciones analíticas. Sin embargo, muchas EDO son muy difíciles o casi imposibles de resolver analíticamente, por lo que resulta necesario recurrir a métodos que, dados los valores iniciales para x e y, hallen valores numéricos aproximados de la solución, lo que se conoce como solución numérica.

Analizaremos dos tipos de métodos numéricos para la resolución de EDO: los unipaso y los multipaso. Estos difieren en que los primeros calculan el siguiente valor de la solución utilizando únicamente el valor anterior. En cambio, los segundos guardan varios valores previos, los cuales son utilizados para el cálculo del próximo valor. Estos poseen fórmulas para aproximar los primeros valores, y luego, la que se utiliza para obtener todos los posteriores.

Entre los métodos unipaso más conocidos, podemos mencionar: Euler Simple, Euler Modificado, Euler Mejorado, Runge–Kutta de 4° orden, Runge–Kutta–Fehlberg (ver Apéndice – Fórmulas 1 a 5).

Los métodos multipaso se dividen en dos grupos: los explícitos y los implícitos. La principal diferencia entre ellos radica en que los últimos utilizan, además de los valores previos, una aproximación del siguiente valor para luego hallar un valor más refinado. De los métodos explícitos, veremos el de Adams–Bashforth, y de los implícitos veremos el de Adams–Moulton (ver Apéndice – Fórmulas 6 y 7).

Las soluciones encontradas por estos métodos prometen tener una mayor exactitud que las de los métodos unipaso. Es por esto que se propuso realizar la implementación de ambos tipos de métodos, para así poder realizar un análisis en el que se ponga a prueba dicha afirmación.

Procedimiento:

En primera instancia, se realizó la implementación de cada uno de los métodos mencionados en Fortran 90. Dicha implementación almacena tanto los valores obtenidos numéricamente, así como los valores de la solución analítica, y también el error en cada valor, el cual resulta ser la diferencia entre los valores numéricos y analíticos.

Luego, se seleccionó un lote de pruebas de ecuaciones diferenciales, cuyas soluciones analíticas son conocidas (ver Apéndice – Tabla 1). Para todas ellas, se calcularon los valores de y para x desde el valor inicial hasta 10, con pasos de h=0.1, h=0.05, h=0.025 y h=0.01, con cada uno de los métodos implementados. En todos los casos se obtuvieron los errores máximos, los cuales se graficaron en función del paso h, para cada uno de los métodos, y para todas las ecuaciones diferenciales analizadas (ver Apéndice – Gráficos 1 a 17). No se incluyeron los errores de Euler Simple, ya que son notoriamente mayores a los de todos los otros métodos, por lo que su inclusión en los gráficos no permitía ver tan claramente el resto de los errores.

Análisis de los datos:

Podemos observar que en la gran mayoría de los casos, Adams–Bashforth resulta ser el que posee un error mayor. Incluso, en varios casos, se vuelve inestable mientras mayor sea el paso h, llegando a valores de error inaceptables. Esto puede verse en varios ejemplos a lo largo del análisis (ver Apéndice – Gráficos 18 a 22).

Por otro lado, Adams–Moulton tiene un comportamiento similar al de los métodos de Euler Modificado y de Euler Mejorado, siendo cercanos los errores en la mayoría de los casos, sin poder encontrar un método que se destaque notablemente entre estos tres. Sin embargo, en uno de los casos, Adams–Moulton se volvió muy inestable, al contrario de los otros dos métodos, que siguieron manteniendo un error máximo aceptable (ver Apéndice – Gráfico 23).

Conclusión:

En vista de los resultados obtenidos, podemos concluir que Adams–Bashforth no resulta ser ni siquiera un buena opción a la hora de resolver una EDO. Aunque en la mayoría de los casos, el error se encuentra dentro de un margen aceptable, este es casi siempre mayor que los obtenidos en Euler Modificado y Euler Mejorado, los cuales poseen un gasto computacional menor, tanto en memoria como en procesamiento. Además, estos dos últimos no presentan inestabilidad en ninguno de los casos analizados, como sí lo hace Adams–Bashforth.

Por otro lado, Adams–Moulton posee errores comparables a los de Euler Modificado y Euler Mejorado, siendo estable en casi todos los casos, salvo uno. Sin embargo, nos encontramos con una conclusión similar a la de Adams–Bashforth en cuanto al gasto computacional, por lo que este método tampoco resulta muy recomendable.

Finalmente, podemos decir que si lo que se busca es una solución mucho más exacta, la mejor opción parece ser recurrir a Runge–Kutta de 4° orden y Runge–Kutta–Fehlberg, ya que estos poseen errores muy bajos, los cuales casi no son apreciables en los gráficos, y tampoco presentaron inestabilidad alguna en ninguno de los casos analizados.

Apéndice:

Fórmula 1: Euler Simple:

fórmula

Fórmula 2: Euler Modificado:

fórmula

fórmula

Fórmula 3: Euler Mejorado:

fórmula

fórmula

Fórmula 4: Runge-Kutta de 4° orden:

fórmula

fórmula

fórmula

fórmula

fórmula

Fórmula 5: Runge-Kutta-Fehlberg:

fórmula

fórmula

fórmula

fórmula

fórmula

fórmula

fórmula

Fórmula 6: Adams–Bashforth:

fórmula

fórmula

fórmulafórmulafórmula

Fórmula 7: Adams–Moulton:

fórmula

fórmula

fórmula

fórmula

fórmula

Tabla 1

Ecuación diferencial

Solución analítica

Condición inicial

1

2

3

4

fórmula

5

fórmula

fórmula

fórmula

6

fórmula

fórmula

fórmula

7

fórmula

fórmula

8

fórmula

fórmula

fórmula

9

fórmula

fórmula

fórmula

10

fórmula

fórmula

fórmula

11

fórmula

fórmula

fórmula

12

fórmula

fórmula

fórmula

13

fórmula

fórmula

fórmula

14

fórmula

fórmula

fórmula

15

fórmula

fórmula

fórmula

16

fórmula

fórmula

fórmula

17

*

fórmula

fórmula

*fórmula

Gráfico 1: Ecuación diferencial 1 – Errores máximos en función de hGráfico 2: Ecuación diferencial 2 – Errores máximos en función de h

Gráfico 1: Ecuación diferencial 1 – Errores máximos en función de h

Gráfico 2: Ecuación diferencial 2 – Errores máximos en función de h

Gráfico 3: Ecuación diferencial 3 – Errores máximos en función de hGráfico 4: Ecuación diferencial 4 – Errores máximos en función de h

Gráfico 3: Ecuación diferencial 3 – Errores máximos en función de h

Gráfico 4: Ecuación diferencial 4 – Errores máximos en función de h

Gráfico 5: Ecuación diferencial 5 – Errores máximos en función de hGráfico 6: Ecuación diferencial 6 – Errores máximos en función de h

Gráfico 5: Ecuación diferencial 5 – Errores máximos en función de h

Gráfico 6: Ecuación diferencial 6 – Errores máximos en función de h

Gráfico 7: Ecuación diferencial 7 – Errores máximos en función de hGráfico 8: Ecuación diferencial 8 – Errores máximos en función de h

Gráfico 7: Ecuación diferencial 7 – Errores máximos en función de h

Gráfico 8: Ecuación diferencial 8 – Errores máximos en función de h

Gráfico 9: Ecuación diferencial 9 – Errores máximos en función de hGráfico 10: Ecuación diferencial 10 – Errores máximos en función de h

Gráfico 9: Ecuación diferencial 9 – Errores máximos en función de h

Gráfico 10: Ecuación diferencial 10 – Errores máximos en función de h

Gráfico 11: Ecuación diferencial 11 – Errores máximos en función de hGráfico 12: Ecuación diferencial 12 – Errores máximos en función de h

Gráfico 11: Ecuación diferencial 11 – Errores máximos en función de h

Gráfico 12: Ecuación diferencial 12 – Errores máximos en función de h

Gráfico 13: Ecuación diferencial 13 – Errores máximos en función de hGráfico 14: Ecuación diferencial 14 – Errores máximos en función de h

Gráfico 13: Ecuación diferencial 13 – Errores máximos en función de h

Gráfico 14: Ecuación diferencial 14 – Errores máximos en función de h

Gráfico 15: Ecuación diferencial 15 – Errores máximos en función de hGráfico 16: Ecuación diferencial 16 – Errores máximos en función de h

Gráfico 15: Ecuación diferencial 15 – Errores máximos en función de h

Gráfico 16: Ecuación diferencial 16 – Errores máximos en función de h

Gráfico 17: Ecuación diferencial 17 – Errores máximos en función de hGráfico 18: Ecuación diferencial 7 – Adams–Bashforth con h=0.05

Gráfico 17: Ecuación diferencial 17 – Errores máximos en función de h

Gráfico 18: Ecuación diferencial 7 – Adams–Bashforth con h=0.05

Gráfico 19: Ecuación diferencial 7 – Adams–Bashforth con h=0.1Gráfico 20: Ecuación diferencial 10 – Adams–Bashforth con h=0.1

Gráfico 19: Ecuación diferencial 7 – Adams–Bashforth con h=0.1

Gráfico 20: Ecuación diferencial 10 – Adams–Bashforth con h=0.1

Gráfico 21: Ecuación diferencial 14 – Adams–Bashforth con h=0.01Gráfico 22: Ecuación diferencial 15 – Adams–Bashforth con h=0.1

Gráfico 21: Ecuación diferencial 14 – Adams–Bashforth con h=0.01

Gráfico 22: Ecuación diferencial 15 – Adams–Bashforth con h=0.1

Gráfico 23: Ecuación diferencial 14 – Adams–Moulton con h=0.1

Gráfico 23: Ecuación diferencial 14 – Adams–Moulton con h=0.1

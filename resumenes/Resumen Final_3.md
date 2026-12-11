<!-- Source: Resumen Final_3.pdf -->

<!-- Page 1 -->

Resumen Análisis Numérico para Ingeniería
Introducción

     Objetivo: Elegir el método numérico más adecuado para resolver un problema en
      particular con la exactitud requerida. Permite abordar problemas extremadamente
      complejos de resolver de forma analítica.
     Precisión: Un valor es preciso cuando tiene baja dispersión respecto de valores
      similares.
     Exactitud: Un valor es exacto cuando su diferencia con el valor real es
      prácticamente nula.
     Errores:
          o Error de representación numérica
          o Error de redondeo o truncamiento
          o Error de formulación del modelo matemático
          o Error inherente al algoritmo
          o Error de las operaciones

     Error Absoluto: X número aproximado, x número exacto.


     Error Relativo: X número aproximado, x número exacto. Independiente de la
      magnitud de los valores.



     Truncar: Reemplazar los dígitos a la derecha del digito d por ceros.
     Redondear: Truncar el valor                    . Si x < 0, el valor queda como
     Cifras Significativas:
          o Digito más significativo: El digito no nulo mas a la izquierda de su expansión
              decimal. Incluso los ceros a la derecha de este digito son significativos. Los
              ceros a la izquierda no son significativos.
          o Digito menos significativo: El ultimo digito desplegado a la derecha que no
              es nulo. Los ceros a la derecha no son significativos.
     Dígitos exactos: X aproxima a x hasta el k-ésimo dígito significativo. X posee k
      dígitos significativos exactos. Puede expresarse en función del error relativo.
     Error de representación: No siempre se puede almacenar valores exactos en una
      computadora. Esta representación almacenada se denomina números de máquina.
      La diferencia entre el valor exacto y el almacenado se lo llama error de
      representación.

---

<!-- Page 2 -->

   Representación numérica: Los números reales se almacenan en forma binaria
    como números de punto flotante. Estos están compuestos por un signo, una
    mantisa y un exponente.
   Conversión de decimal a binario:
        o |x| > 1: Dividir por 2. De derecha a izquierda, usar la ultima división y los
            restos para determinar los dígitos binarios de izquierda a derecha.
        o |x| < 1: Multiplicar por 2 y escribir el digito en la parte entera. Continuar
            con la parte fraccionaria si no es nula una vez que supera a 1. Es posible
            que no pueda convertirse por este método al no terminar nunca.
   Representación IEEE-754:
        o Compuesta por Signo, Mantisa y Exponente.
        o Infinito se representa con la mantisa nula y el exponente en su valor
            máximo.
        o NaN se representa con el máximo exponente y al menos un bit de la
            mantisa distinto de cero. Provocado por alguna operación en la que al
            menos un operador es un NaN, una indeterminación o una operación con
            números reales con un valor complejo como resultado (raíz cuadrada
            negativa, logaritmo de número negativo, inverso de seno o coseno fuera de
            -1 y 1).
   Error en la adición: Adición insignificante si ambos valores son de magnitudes muy
    diferentes.
   Error en la sustracción: Resta resulta en 0 si ambos valores son muy similares.
   Error en la multiplicación y el cociente: La multiplicación por un número de
    magnitud mucho mayor amplifica el error existente en el primero. El cociente por
    un número de magnitud mucho menor también amplifica el error. El error de
    representación aumenta.
   El resultado de una operación en punto flotante no es siempre igual al resultado
    de la misma operación en valores exactos.
   Error en cálculo de función: El cálculo del valor de una función está bien
    condicionado si la exactitud hallada en f(x) es igual a la de x. En caso contrario,
    está mal condicionado.
   Número de Condición: El error relativo de la función es proporcional al error
    relativo de la variable. Permite responder cuál será la variación porcentual del
    valor de la función respecto del cambio en la variable x.

---

<!-- Page 3 -->

   FORTRAN: Lenguaje de programación adaptado para el cálculo numérico y la
    computación científica.
       o Tipos de datos:
                INTEGER (4 Bytes)
                REAL (4 Bytes), REAL(8) para doble precisión.
                COMPLEX (Números complejos)
                LOGICAL (.FALSE o .TRUE)
                CHARACTER (Para letras o palabras. Si no se especifica tamaño, es
                  un carácter)
       o Operadores:
                + - * / **
                .EQ. .NE. .GT. .GE. .LT. .LE.
       o IF (condicion) THEN
       o SELECT CASE (val)
       o DO val = 1, maxVal, incremento
       o DO WHILE (condicion)
       o Estructura:
                PROGRAM nombre_de_programa
                sección de especificación
                sección ejecutable
                sección de sub-programas
                END PROGRAM nombre_de_programa
       o Arreglo: TIPO nombre(Cantidad o Ran:go, mas dimensiones...) (Acceso con
          (), no con [])
       o Arreglo Dinámico: TIPO, ALLOCATABLE :: A(:, mas dimensiones...)
       o ALLOCATE, DEALLOCATE para operar con arreglos dinámicos.
       o DO-Implicito
       o OPEN, READ, WRITE, CLOSE.
       o SUBROUTINE.
       o FUNCTION. (No usa return igual que Pascal)
       o INTENT (IN, OUT, INOUT) (especifica el uso deseado de los parámetros)
       o USE nombre_de_modulo
       o !comentarios
       o CALL SYSTEM("comando") (util para llamar script de gnuplot)

---

<!-- Page 4 -->

Ecuaciones Diferenciales Ordinarias (EDOs)

      Se conoce la derivada de una función desconocida y(x).
      Se conoce el valor de la función desconocida en un punto determinado.
      Una ecuación diferencial ordinaria contiene derivadas respecto de una sola
       variable independiente.
      Se busca resolver mediante solución numérica. (Una solución analítica ejemplo
       sería la aproximación por serie de Taylor) Se utiliza cuando no es posible o es muy
       difícil obtener la integral. Se obtiene un conjunto de valores numéricos.
      Una EDO de orden n explícita, siendo n el orden de la máxima derivada, puede ser
       transformada en un sistema de ecuaciones de primer orden.
      La serie de Taylor constituye la base de los métodos de Runge-Kutta.

      Error Local: Error que se produce en cada paso. (Considerando el valor previo
       como un valor exacto)
      Error Global: Error acumulado en n pasos. (Considerando el valor inicial como el
       valor exacto)

      Métodos numéricos:
         o Métodos Unipaso.
                 Euler simple y modificado.
                 Métodos de Runge-Kutta.

          o Métodos Multipaso. (No analizados)

      Método de Euler Simple:
         o Método sencillo a partir de los dos primeros términos de la serie de Taylor.
            Necesita un valor pequeño de h para lograr cierta exactitud. El error global
            aumenta a medida que se aleja del valor inicial. Su exactitud aumenta a
            medida que h disminuye.




      Método de Euler Modificado:
         o A partir de los tres primeros términos de la serie de Taylor. Promedio de las
            pendientes que pasan por ambos extremos del intervalo.

---

<!-- Page 5 -->

   Métodos de Runge-Kutta (2do orden):
      o Se escribe el incremento ponderado con coeficientes K1 y K2.
      o Se obtiene un sistema de ecuaciones con variables a, b, α y β. Al determinar
         arbitrariamente uno de los valores, se obtiene el resto.
      o Euler modificado resulta de elegir a = 1/2, b = 1/2 y α = β = 1




   Euler mejorado:
       o b = 1, a = 0 y α = β = 1/2




   Métodos de Runge-Kutta (4to orden):
      o A medida que aumenta el orden, aumenta la complejidad matemática.
         Deben elegirse más valores arbitrariamente.
      o Error local de orden y error global de orden .

---

<!-- Page 6 -->

   Métodos de Runge-Kutta-Fehlberg (6to orden):
        o Incluye una fórmula para la estimación del error en cada paso.
        o La diferencia entre las estimaciones de métodos de distinto orden puede
           utilizarse para la estimación del error de la función de un orden menor.
   Sistemas de EDOs de 1er orden:
        o Sistemas de ecuaciones diferenciales relacionadas entre sí.
        o Las ecuaciones de orden n pueden transformarse en sistemas de
           ecuaciones de primer orden. Se sustituye cada derivada por una variable
           nueva y se resuelve cada sistema con los métodos conocidos.
        o La implementación mediante vectores simplifica la resolución de sistemas
           de ecuaciones diferenciales.
   Estrategia de ajuste de paso h:
        o La exactitud de los métodos depende fuertemente del paso h elegido.
        o Existen estrategias para el ajuste automático del paso h de forma que el
           error de la solución se mantenga debajo de una cierta tolerancia.
        o Ajuste de h a la mitad o por dos (Estrategia 1):
                 Calculo del valor         utilizando h y dos pasos h/2.
                 Si el valor absoluto de la diferencia entre ambos valores es mayor a
                    la tolerancia, se establece h/2 como el nuevo h y se vuelve al primer
                    paso.
                 Si el valor absoluto de la diferencia es menor a la mitad de la
                    tolerancia, entonces se establece 2.h como el nuevo h y se vuelve al
                    primer paso.
        o Ajuste por estimación de error (Estrategia 2):
                 A partir de la estimación del error de un método como el de Runge-
                    Kutta-Fehlberg, se ajusta h en cada paso. α se ajusta en base a la
                    relación entre el valor de error estimado y la tolerancia elegida.




                  Si la tolerancia es mayor o igual que el error, se utiliza α=0.2. En
                   caso contrario, se utiliza α=0.22.

---

<!-- Page 7 -->

Sistemas de Ecuaciones Lineales

   Matriz densa: Matriz con pocos elementos nulos.
   Matriz rala: Matriz que la mayoría de sus valores son nulos.
   Sistema triangular inferior: Su solución se obtiene por sustitución progresiva.




   Sistema triangular superior: Su solución se obtiene por sustitución regresiva.




   Sistema diagonal: Su solución es la división del resultado y el coeficiente en cada
     fila.
   Notación matricial: Coeficientes  en primera matriz multiplicado por        en una
     columna equivale a una columna de . i = 1, 2, ..., n
   Métodos Directos:
      o Métodos de Resolución:
              Triangulación de Gauss
              Diagonalización de Gauss-Jordan
              Método de Thomas
      o Métodos de Factorización:
              Factorización de Crout
              Factorización de Doolittle (no se ve en el curso)
              Factorización de Choleski (no se ve en el curso)
   Matriz ampliada: Matriz que contiene los elementos de la matriz original junto con
     los términos independientes    , colocados en columnas adicionales a la derecha.
   Resolución simultánea de sistemas: Los métodos mencionados pueden ser
     utilizados para resolver n sistemas de forma simultánea. Sólo se agregan más
     columnas de términos independientes a la matriz ampliada.
   Tácticas de pivoteo: El pivoteo se emplea para evitar que se amplifiquen los
     errores producidos de trabajar con aritmética finita. Se busca que los elementos de
     mayor valor absoluto se encuentren en los pivotes.
         o Pivoteo parcial por filas. (Intercambio de ecuaciones)
         o Pivoteo parcial por columnas. (Intercambio de coeficientes)
         o Pivoteo total. (Intercambio de ambos)

---

<!-- Page 8 -->

Método de Gauss

      Se comienza con la matriz ampliada del sistema original.
      Se divide la fila por el coeficiente de la diagonal de la fila.
      Se resta de las siguientes filas la fila modificada multiplicada por el coeficiente en
       la fila que corresponde a la columna de la fila modificada en el paso anterior. Al ser
       1 uno de los componentes en la fila modificada, se crearán ceros en la nueva fila.
      Se repite el proceso con todas las filas. El resultado es una matriz triangular
       superior que puede ser resuelta por sustitución regresiva.

Método de Gauss-Jordan

      Igual que Gauss, pero se realiza la resta sobre las filas anteriores y las siguientes a
       la vez, no sólo las siguientes.
      El resultado es una matriz con todos 1 en la diagonal. La solución es trivial.

Inversión de una Matriz

      Para hallar la inversa de una matriz mediante Gauss-Jordan, se ingresan tantas
       columnas de versores como el orden de la matriz en las columnas de la matriz
       ampliada y se aplica la resolución simultánea. El resultado es la matriz inversa.
      En otras palabras, se agrega una matriz identidad a la matriz ampliada del mismo
       orden que la matriz original.

Refinamiento iterativo

      Queremos minimizar el residuo r producido por la aritmética finita. Siendo x el
       vector de ecuaciones, A la matriz de coeficientes y b los términos independientes
       del sistema.
      Pasos:
           o Calculamos x* resolviendo A . x* = b (Resolución de sistema de ecuaciones)
           o Calculamos r como r = A . x* - b (La solución exacta equivale a 0)
           o Si el valor absoluto de r es menor o igual que la tolerancia ε, finalizamos. En
               caso contrario, seguimos.
           o Calculamos Δx resolviendo A . Δx = r
           o Calculamos un nuevo x* = x* - Δx
           o Volvemos al 2do paso.

---

<!-- Page 9 -->

Método de Thomas

      Optimización del método de Gauss para resolver sistemas de matrices tri-
       diagonales. (Matrices con componentes no nulos sólo en la diagonal y sus
       adyacentes)
      Se representa la matriz mediante tres vectores u (superior), d (principal) y l
       (inferior) del mismo tamaño para simplificar el algoritmo. u y l tienen un
       componente 0 extra al final y al principio respectivamente para que sean del
       mismo tamaño que d.
      El algoritmo codificado es una versión simplificada del algoritmo de Gauss-Jordan
       con los 3 vectores.

Métodos de Factorización Triangular

      La factorización LU o triangular de una matriz consiste en reescribirla como
       producto de dos matrices triangulares L y U, siendo L la inferior y U la superior.
      La matriz y        son matrices triangulares que tienen valores unitarios en la
       diagonal.
      La multiplicación entre ambas matrices resulta en la matriz original A.
      Factorización de Crout (     ):
           o La primera columna de L equivale a la primera columna de coeficientes en
               A. Esto nos permite calcular la primera fila de   (excluyendo el primero
               que es 1) simplemente dividiendo la primera fila de coeficientes a por el
               primer elemento .
           o Se repite el esquema utilizando las relaciones generadas por la
               multiplicación de ambas matrices. Dado que se conoce la primera fila y
               columna, pueden calcularse el resto de elementos de ambas matrices a
               partir de A.
           o Al transformar el sistema A.x = b en L.U1.x = b, podemos considerar (U1.x)
               como c.
           o Al ser L una matriz triangular inferior, calculamos los valores de c mediante
               una sustitución progresiva.
           o Al ser U1 una matriz triangular superior y al quedarnos el sistema U1.x = C,
               podemos obtener los valores de x mediante una sustitución regresiva.

---

<!-- Page 10 -->

Normas vectoriales

      Una norma vectorial debe cumplir con las siguientes condiciones:
          o
          o
          o
          o
      Norma Infinito o Norma M (vectorial):




      Norma Euclidiana o Norma E (vectorial):




      Una norma matricial debe cumplir con las siguientes condiciones:
          o
          o
          o
          o
          o

      Norma Infinito o Norma M (matricial):




      Norma L (matricial):

---

<!-- Page 11 -->

   Norma de Frobenius (matricial):




      Utilidad de las normas:
           o Es una generalización del concepto de valor absoluto o módulo de un
              número complejo.
           o Nos permiten calcular una magnitud asociada a un vector o una matriz.
           o Al estar constituidos por varios elementos, no es posible comparar de
              forma directa dos vectores o matrices, pero si es posible comparar sus
              normas.

Sensibilidad de sistemas

      Se considera que un sistema de ecuaciones lineales es sensible si la solución varía
       en una proporción mayor que la modificación de alguno de los coeficientes o
       términos independientes.
      Se puede calcular el porcentaje de variación en las matrices o vectores modificados
       utilizando la norma M en sus diferencias y sus valores originales.




      Número de Condición: Representa la sensibilidad del sistema de ecuaciones
       lineales.



      Análisis de Sensibilidad: Se analiza la sensibilidad de un sistema en el cual los
       coeficientes A y b están levemente perturbados por ΔA y Δb. Se espera que la
       norma de la perturbación ΔX sea pequeña. Llegamos a la cota de error relativo de
       la solución.

---

<!-- Page 12 -->

Para que sea válida, debe cumplirse que:




Métodos iterativos

      Método que calcula progresivamente aproximaciones a la solución del problema.
       Cada aplicación del método se lo denomina una iteración, esperando que cada
       solución sea más aproximada que la iteración anterior. Se repite hasta que se
       satisfaga una condición de exactitud del resultado.
      Los métodos iterativos pueden ser interrumpidos una vez que se alcanza la
       exactitud deseada.
      Son utilizados cuando no se conoce un método para obtener la solución de forma
       exacta o requiere mucho esfuerzo de cálculo.
      Se utiliza cuando es suficiente una respuesta aproximada y el número de
       iteraciones es reducido.
      Son métodos auto-correctivos y son mucho menos sensibles a los errores
       acumulativos por redondeo que los métodos directos.

Método iterativo de Jacobi

      El método trabaja sobre el resultado de la iteración anterior. Se puede obtener la
       solución del sistema siempre que el esquema sea convergente.
      El error se calcula como la norma de la diferencia entre la solución actual y la
       iteración anterior. (1ra medida de detención del proceso iterativo es la diferencia
       sobre la norma de la solución para independizar de la magnitud)
      Para asegurar la convergencia en Jacobi, la matriz deberá ser estrictamente
       diagonalmente dominante. En cada fila, los valores absolutos de la diagonal son
       estrictamente mayores que el valor absoluto de los demás componentes de la fila.
       Demostración en diapositivas CLASE_6.

Método iterativo de Gauss-Seidel

      Una mejora del método de Jacobi. Simplemente utiliza los valores de las incógnitas
       correspondientes a la siguiente iteración en lugar de los valores de la iteración
       anterior.
      El x anterior no es considerado y el error es calculado como la norma del residuo.
       (2da medida de detención del proceso iterativo)

---

<!-- Page 13 -->

Método de Relajación (SOR) (Succesive Over Relaxation)

      Creados para acelerar la convergencia de Gauss-Seidel (sobre todo en cálculos
       manuales). O sea, permite llegar a la solución aproximada deseada en menos
       iteraciones.
      Consiste en sumar a la solución el residuo de la solución para la fila dividido por la
       componente diagonal de la fila, afectado por un valor ω elegido arbitrariamente.
           o Si ω > 2, diverge.
           o Si 1 < ω < 2, sobre-relajación.
           o Si ω < 1, sub-relajación.

---

<!-- Page 14 -->

Sistemas de Ecuaciones No Lineales
Introducción

      Encontrar raíces en ecuaciones que en las que la relación con la variable
       independiente no es lineal.
      Teorema de Bolzano: Dada una función f real y continua en un intervalo cerrado
       [a, b] con f(a) y f(b) de signos contrarios, entonces existe al menos un punto c del
       intervalo abierto (a, b) en el que se cumple que f(c) = 0.
      Teorema del Valor Medio: Dada una función f continua en el intervalo [a, b] y
       diferenciable en el intervalo abierto (a, b) entonces existe al menos un punto c en
       el intervalo (a, b) tal que la tangente a la curva en c es paralela a la recta secante
       que une a los puntos (a, f(a)) y (b, f(b)). En otras palabras, existirá un punto c en el
       que f'(c) = 0.




      Función Lipschitziana: Una función satisface la condición de Lipschitz si existe una
       constante L > 0 tal que satisfaga la siguiente ecuación. Toda función Lipschitz es
       uniformemente continua.


Método de Bisección

      Se basa en el Teorema de Bolzano.
      Se puede determinar la cantidad de iteraciones necesarias (n) para calcular una
       raíz con una determinada exactitud en base al error prospectivo (ε):




      El algoritmo consiste en realizar dicha cantidad de iteraciones (redondeando n
       para arriba, FLOOR(n + 0.5)), cambiando el b o a del intervalo por el punto medio
       dependiendo si el signo de la función cambia o no en el punto medio respecto del
       comienzo del intervalo, representado por:

---

<!-- Page 15 -->

Método de Punto Fijo

      Llevar la función f(x) = 0 a la forma x = g(x) para despejar una de las x de la
       ecuación, de forma de aplicar el esquema iterativo                   .
      Este esquema converge hacia la solución deseada si la función g(x) encontrada
       cumple con ciertas condiciones de convergencia. Pueden existir varias formas de
       g(x).
           o 0 < g'(x) < 1: Convergente.
           o g'(x) > 1: Divergente.
           o -1 < g'(x) < 0: Convergente.
           o g'(x) < -1: Divergente.
      La convergencia en punto fijo se demuestra a partir del teorema del valor medio.
      La condición suficiente que garantiza la convergencia si g(x) y g'(x) son continuas
       en el intervalo alrededor la una raíz de la ecuación x = g(x) y se cumple la
       siguiente ecuación para todo el intervalo:




      Dado que es difícil de aplicar, se recurre a comprobar si g(x) es una contracción.
       g(x) es una contracción si g(x) es una función de Lipschitz con L < 1, siendo una
       función de Lipschitz si para todo punto y en el intervalo [a, b] se satisface
       que:



      El error será el valor absoluto de f(x). Se podrá detener las iteraciones si el error se
       encuentra debajo de la tolerancia o se llega a una cantidad máxima de iteraciones
       establecida.

Método de Punto Fijo Sistemático

      Se puede utilizar un método sistemático para calcular g(x) en vez de despejar
       arbitrariamente una variable de la función f(x). Se basa en forzar el cumplimiento
       de la condición suficiente de convergencia de g(x), a través de la función:



      Para que resulte convergente, el valor de λ deberá ser:

---

<!-- Page 16 -->

   Debe codificarse la función para encontrar la derivada máxima en el intervalo [a,
       b].

Método de Newton-Raphson

      Se basa en el siguiente esquema iterativo, despejado del desarrollo de la primera
       serie de Taylor.



      Para que el método tenga convergencia, debe cumplir con las siguientes
       condiciones:
          o Debe existir la raíz en el intervalo [a, b], o sea, f(a) . f(b) < 0.
          o La derivada de f(x) debe ser distinta de cero dentro del intervalo [a, b].
          o La gráfica de la función f(x) en el intervalo [a, b] debe ser cóncava en hacia
              arriba o hacia abajo. Puede verificarse con la segunda derivada:




          o La tangente a la curva en el extremo del intervalo [a, b] en el cual f'(x) sea
            mínima debe tener al menos una intersección con el eje x dentro del
            intervalo [a, b]. Esto nos asegura que la sucesión de valores de x se
            encontrara dentro del intervalo.




      Expandiendo por la Serie de Taylor, se demuestra que el método de Newton-
       Raphson tiene convergencia cuadrática si se cumplen las condiciones.
       (Demostración en CLASE_7)
      La única diferencia en la codificación del algoritmo con punto fijo es el esquema
       iterativo elegido.

Cálculo de Raíces de Polinomios y Análisis de Sensibilidad

      Deflación: Encontrar alguna raíz y dividir el polinomio con el método de Ruffini
       para calcular el resto de las raíces.
      Sensibilidad de polinomios: Los coeficientes de los polinomios suelen ser valores
       inexactos debidos a provenir de datos empíricos o ser el resultado de cálculos que

---

<!-- Page 17 -->

pueden haber introducido errores. Nos interesa saber cómo se ven afectadas las
       raíces debido a la imprecisión de los coeficientes.
      Léete como demuestra este bodrio de la CLASE_8 si te interesa.
      Se introducen perturbaciones en los coeficientes y puede apreciarse como cambia
       la gráfica para analizar la sensibilidad del sistema. Pueden introducirse incluso
       raíces complejas al realizar la perturbación.

Sistemas de Ecuaciones no Lineales

      Se desea encontrar la solución a un sistema de n ecuaciones no lineales con n
       incógnitas. Debe hallarse el vector X de forma que F(X) = 0.
      Método de Punto Fijo: Utilizamos la versión sistemática. El esquema iterativo será
       similar (Λ matriz no singular, matriz Jacobiana F'(x) es no singular).




      Teorema de Punto Fijo: Sea Ω un dominio cerrado en        y dada una función F que
       este definida y sea continua en todo Ω, para cada punto X que pertenece a Ω, F(x)
       también está en Ω, y existe una constante L<1 tal que se verifica la siguiente
       desigualdad.


       Pueden verificarse las siguientes proposiciones:
           X = Φ(X) posee una solución exacta S en Ω.
           Para cualquier punto inicial      perteneciente a Ω, el algoritmo converge
             hacia S.
           Se cumple la desigualdad para k = 1,2,... y L puede aproximarse.




      Matriz Jacobiana: Matriz formada por las derivadas parciales de primer orden de
       una función F. (J) (Función por fila, variable por columna)
      Utilización de librerías para la transformación de la matriz Jacobiana en LU y el
       cálculo de su inversa.

---

<!-- Page 18 -->

   Método de Newton: A partir del desarrollo de las funciones en Serie de Taylor,
    puede transformarse en un sistema de ecuaciones lineales, llevándonos al
    siguiente esquema iterativo:




    Es un método robusto que posee convergencia cuadrática. Requiere de un valor
    inicial cercano de la solución y realiza una gran cantidad de evaluaciones de
    funciones. Si hay muchas variables, se dificulta obtener un valor inicial de forma
    gráfica.

   Método de Newton Modificado: Para un sistema muy grande a resolver, se suelen
    hacer aproximaciones mediante el cociente de la función con una derivada parcial
    de esta.




    Realiza una menor cantidad de operaciones y no necesita resolver un sistema de
    ecuaciones lineales en cada iteración. Sin embargo, converge más lentamente que
    Newton y necesita un punto de partida muy cercano a la solución.

---

<!-- Page 19 -->

Ecuaciones Diferenciales
Introducción

      Utilizadas para modelar fenómenos en más de una dimensión espacial o que varían
       con el tiempo. Contienen derivadas parciales de una o más variables.
      Hay muchos métodos numéricos disponibles para resolverlos. Sólo vemos las que
       están basados en diferencias finitas para resolver problemas sobre dominios
       simples.
      Ecuación de Poisson: Para modelar problemas estacionarios. (Laplace es un caso
       particular con f(x, y) = 0)




      Ecuación de difusión: Para modelar problemas de difusión de calor en medios
       homogéneos, etc. (Unidimensional)




      Ecuación de onda: Para modelar problemas como el de una cuerda que vibra,
       líneas de transmisión de electricidad, etc.




      Condiciones del problema:
          o Condiciones Iniciales
          o Condiciones de Frontera

      Ecuaciones diferenciales en derivadas parciales: Las ecuaciones que usamos son
       de 2do Orden, con la forma general:

---

<!-- Page 20 -->

Los coeficientes A, B y C determinan de que tipo es la ecuación diferencial. (Si los
       coeficientes son en función de otra variable, puede cambiar la clasificación en
       distintos puntos del dominio)
           o Elíptica         si                   E.
           o Parabólica       si                   P.
           o Hiperbólica si                        H.

Método de las Diferencias Finitas (Elípticas)

      Derivadas parciales de posición, no de tiempo.
      Se reemplazan las derivadas por diferencias finitas, convirtiendo la ecuación
       diferencial en una ecuación de diferencias.
      Se divide la región de interés R en una grilla.
      Se escribe la ecuación en diferencias correspondiente a cada punto en las
       intersecciones (nodos) de la grilla, en donde se desconocen los valores de la
       solución.
      Se resuelve el sistema de ecuaciones lineales que resulta para obtener los valores
       en cada nodo. (Aproxima al valor exacto)
      La subdivisión del dominio rectangular R se realiza eligiendo dos valores enteros m
       y n, los cuales determinaran los pasos h y k respectivamente. (a, b, c y d siendo las
       coordenadas que describen a R)




      Del desarrollo de la serie de Taylor, obtenemos la siguiente versión de la ecuación
       de Laplace para diferencias finitas.




       En notación simplificada.




       Y para cuando h = k.

---

<!-- Page 21 -->

   Condiciones de contorno: Se pueden presentar diferentes casos de condiciones.
       o Condiciones de contorno de Dirichlet: Se conocen los valores de la frontera
           de la región R.
       o Condiciones de contorno de Neumann: Se especifican valores de la
           derivada direccional de u(x, y) en la dirección perpendicular del contorno R.
           Dado que no se conocen los valores de u fuera del dominio R, es utiliza una
           aproximación por diferencias centrales de la derivada. (Y el análogo para y)




           Por lo tanto, la ecuación de Laplace en diferencias queda (análogo para el
           resto de las fronteras):




       o Condiciones de contorno Mixtas: Puede haber problemas en que las
         fronteras tengan diferentes condiciones de contorno de alguno de los dos
         casos anteriores al mismo tiempo.

   Las matrices resultantes son matrices de banda, no tri-diagonales. Es conveniente
    el uso de métodos de resolución indirectos como Gauss-Seidel, ya que son
    diagonalmente dominantes. Para la resolución de grandes sistemas, es
    conveniente debido a su tiempo de ejecución reducido.

   Técnica de Sobre-Relajación: Consiste en calcular los valores de los nodos en
    forma iterativa. (Con 1 < ω < 2, factor de Sobre-Relajación, puede calcularse en
    función de m y n de la grilla)




   Para estimar las condiciones iniciales, es importante tener en cuenta que las
    temperaturas en cada punto son un promedio de las temperaturas de los puntos

---

<!-- Page 22 -->

que lo rodean. No puede haber puntos con mayor temperatura que la máxima y
       menor que la mínima del entorno.
      Puede encontrarse los valores iniciales necesarios para la resolución mediante el
       uso de una malla "tosca", consiguiendo una solución rápida de la cual pueden
       usarse los valores obtenidos como los valores iniciales de una malla más "fina".

Ecuaciones Diferenciales Parabólicas

      Derivada de 2do orden de la posición, de 1er orden de tiempo.
      Poseen condiciones iniciales y de borde.
      Dependen del tiempo como una variable.
      Usadas en problemas conducción del calor, comportamiento de fluidos, etc.
      Para resolver una EDP parabólica, pueden utilizarse métodos numéricos de una
       EDP Elíptica como parte de la solución.
      Utilizamos la notación en la que el subíndice indica la posición, y el superíndice el
       tiempo. O() indica el orden del error.
      Diferencia centrada de orden 2:




      Diferencia en avance de orden 1:




      Diferencia centrada de orden 1:




      Métodos de resolución:
         o Método Explícito
         o Método Implícito (Crank-Nicolson)

---

<!-- Page 23 -->

Método Explícito

      Se reemplazan las derivadas parciales por las diferencias centradas en orden 2 y
       en avance en orden 1 en la ecuación del flujo de calor.
      Obtenemos la expresión general:




       Si r < 1/2, se mejorará la exactitud. Puede demostrarse que r = 1/6 tiene una
       ventaja especial que minimiza el error de truncamiento. Si r > 1/2, el método
       puede hacerse inestable. (Es conveniente elegir un r ligeramente debajo de 0.5)

       Para r = 1/2:




Método de Crank-Nicolson

      Obtenemos las diferencias centrales en un tiempo desplazado (Δt/2).
      En la de 1er orden se reemplaza el Δt.
      En la de 2da orden se calcula el promedio entre j y j + 1.
      Se simplifica en el siguiente esquema general con r = 1.
      El método requiere de la solución de un sistema de ecuaciones lineales tri-
       diagonal para cada paso.
      Es estable aún para grandes valores de r.

---

<!-- Page 24 -->

Ecuaciones Diferenciales Hiperbólicas

      Derivadas de 2do orden en posición y tiempo.
      Se reemplazan las derivadas parciales por diferencias finitas centradas de 2do
       orden.
      De forma similar al anterior, se define un r = 1 para obtener la expresión general.
       (Se calcula el siguiente a partir de los laterales y el anterior en el tiempo)




                                        (Cuerda tensionada)

      Y para el cálculo del primero paso (v(x) es conocido, condiciones iniciales):

---

<!-- Page 25 -->

Aproximación de Funciones (Polinomio)
Introducción

      Deseamos obtener una función continua a partir de una discreta, de la cual
       tenemos ciertos datos como puntos, utilizando un criterio de aproximación.
      Debe elegirse una función aproximante, un criterio de aproximación y el intervalo
       de aproximación.
      Se desea aproximar una f(x) Є S. Se selecciona en el conjunto  una función p(x)
       que se acerque lo más posible a las propiedades conocidas de f(x).
      Deben determinarse las constantes de la función aproximante.
      Criterios de aproximación:
           o Aproximación por Taylor
           o Aproximación por Interpolación
           o Aproximación por Splines Cúbicos
           o Aproximación por Mínimos Cuadrados
           o Aproximación por Error Mínimo (minimax)

Aproximación por Taylor

      "Aproxima bien" con un polinomio de grado n alrededor del punto . Significa
       que p(x) coincide con f(x) en y también se cumple para sus k derivadas.
      Simplemente es el desarrollo de la serie de Taylor hasta el grado n deseado.

Polinomios Interpolantes (Aproximación por Interpolación)

      Dados n+1 puntos, los valores del polinomio aproximante              deben coincidir
       con la función f(x) en cada punto .
      El polinomio interpolante que pasa por todos los puntos es único. (Demostración
       en CLASE_11)
      Se obtiene mediante un sistema de ecuaciones en el que cada columna
       corresponde al x del punto elevado a la (j - 1) multiplicado por la columna de los
       coeficientes a, y resulta en los f(x) conocidos. (O sea, la 1ra columna es todos 1) Se
       resuelve el sistema para encontrar los coeficientes. (a comienza de 0 y corresponde
       al grado de x que lo acompaña)

Polinomio de Lagrange

      Se deduce de la combinación de dos polinomios en el que los puntos conocidos
       coinciden con los ceros del polinomio.

---

<!-- Page 26 -->

   Se deduce el polinomio de Lagrange, el cual cumple con la condición que los
       puntos en cada coinciden con los f( ) conocidos:




      El error en la interpolación se define como (demostración en CLASE_11)




      Es un resultado teórico importante muy similar al error del desarrollo de la serie
       de Taylor. Su uso práctico está restringido a funciones que tengan derivadas con
       cotas conocidas, como las trigonométricas o logarítmicas.
      La zona entre los puntos conocidos más a la izquierda y más a la derecha se la
       denomina zona de interpolación. Las otras dos zonas se las conoce como zona de
       extrapolación.

Interpolación con diferencias finitas

      Sólo para puntos equiespaciados.
      Se arma una tabla de diferencias entre los valores de     , con cada Δ
       correspondiendo a la diferencia entre los Δ de un grado anterior.

---

<!-- Page 27 -->

   A partir de dicha expresión, podemos obtener el polinomio interpolante de
    Newton con diferencias ascendentes y descendentes, utilizando los valores
    superiores o inferiores de la tabla de diferencias respectivamente.




                                      (Ascendentes)




                                      (Descendentes)

   Para puntos no equiespaciados, pueden utilizarse diferencias divididas. (Divide la
    diferencia entre los valores de la columna anterior por la diferencia entre los de
    los que provienen)

---

<!-- Page 28 -->

Lo que nos permite expresar el polinomio interpolante de Newton con diferencias
       divididas de la siguiente forma:




Aproximación por Splines Cúbicos

      Un polinomio interpolante cúbico S para f(x) está compuesto por varios polinomios
         para cada intervalo entre los puntos conocidos, en los cuales los valores de los
       polinomios deben coincidir entre sí en los mismos puntos, igual que sus primeras
       y segundas derivadas. Si existen n puntos, resultará en n-1 polinomios.
      Son utilizados cuando es necesario que copien fielmente la forma de los puntos
       dato, por lo que son usados frecuentemente en aplicaciones de dibujo como CAD.
       Los polinomios resultantes son de grado bajo, pero se trata de interpolación
       segmentada, teniendo un segmento entre cada punto dato.
      La función debe satisfacer alguna de las condiciones de frontera:
           o Frontera libre:                         (La segunda derivada debe ser nula
               en los extremos)
           o Frontera sujeta:                                       (Las derivadas en los
               extremos deben coincidir con la derivada de la función aproximada)

      La forma general es:




      Basados en las condiciones, despejando y derivando la forma general, llegamos al
       siguiente sistema de ecuaciones. (




      Se arma una matriz tri-diagonal y se resuelve el sistema de ecuaciones.
      Procedimiento de cálculo:
           o Obtener los valores de y a partir de los datos.
           o Resolver el sistema tri-diagonal para obtener los valores de .

          o Calcular los valores de                                        .

          o Calcular los valores de                  .

---

<!-- Page 29 -->

Aproximación por Mínimos Cuadrados

      Polinomio de grado n como función aproximante. Para determinar sus
       coeficientes, se establece como criterio que la diferencia entre los valores de la
       función y la del polinomio en cada uno de los puntos sea mínima. (M cantidad de
       puntos dato)
      El grado del polinomio se elige arbitrariamente. No lo determina la cantidad de
       puntos. Sirven para aproximar grandes conjuntos de puntos.
      No es necesario que el polinomio coincida exactamente con los puntos dato
       debido al criterio de aproximación.
      La función aproximante será de la forma, y se debe minimizar la función F:




      Derivando e igualando a 0 y reordenando algebraicamente, se obtiene el siguiente
       sistema de ecuaciones lineales (para i = 0, 1, 2, ..., n), el cual puede ser resuelto
       con uno de los métodos ya vistos:

---

<!-- Page 30 -->

   Valor medio cuadrático (RMS): Mide el "ajuste" del polinomio con referencia a los
    datos de forma única.




   Varianza al cuadrado: No sólo mide cuanto aproxima los datos, sino también el
    esfuerzo computacional involucrado.

---

<!-- Page 31 -->

Aproximación de Funciones (Integral)
Introducción

      Utilizado cuando la función a integrar no tiene una anti-derivada explícita, es muy
       complicada de calcular o esta expresada en forma discreta.
      El método básico para obtener el valor se denomina cuadratura numérica, basado
       en la siguiente fórmula:




Métodos de Newton-Cotes

      Utilizamos estos métodos si las abscisas x son equiespaciadas para encontrar los
       valores de H.
      Consiste en aproximar los puntos de f(x) y luego integrar el polinomio resultante.
      El rango de ajuste del polinomio no necesariamente coincide con el intervalo de
       integración. Si los extremos coinciden con el intervalo de interpolación, se llaman
       fórmulas cerradas de Newton-Cotes. En caso contrario, fórmulas abiertas.
      Las más utilizadas son las de grado bajo, ya que poseen el mejor ajuste y el menor
       error de redondeo. Las fórmulas de Newton-Cotes cerradas utilizadas son:
           o Trapecios (n = 1)
           o 1/3 de Simpson (n = 2)
           o 3/8 de Simpson (n = 3)

Método de Trapecios Compuestos

      Dado dos puntos, puede aproximarse por un polinomio interpolante de Newton
       de grado 1. (Una línea)
      Es sencillo de aplicar.
      Puede utilizarse con cualquier cantidad de puntos.
      La distancia entre los puntos debe ser muy pequeña para que integre con mejor
       exactitud.
      Teorema del valor medio: Dada una función f continua en [a, b], existe un número
       z tal que:

---

<!-- Page 32 -->

   Si subdividimos el intervalo [a, b] en sub-intervalos (equiespaciados o no), la
       integral aproximada será la suma de las áreas de los trapecios de cada sub-
       intervalo.




Método de 1/3 de Simpson

      Aproxima con la integración de un polinomio de 2do grado. (Necesita de 3 puntos)



      La integración de 1/3 de Simpson resulta exacta para un polinomio de grado 3 o
       menor.
      El error de integración es muy pequeño.
      Se necesita una cantidad de puntos impar (3 + 2k) para poder realizar el método
       compuesto:




Método de 3/8 de Simpson

      Aproxima con la integración de un polinomio de 3er grado. (Necesita de 4 puntos)



      Desarrollo similar a los anteriores para el método compuesto. Se necesita una
       cantidad de puntos 4 + 3k. (O 3n + 1, siendo n el número de arcos)
      Tiene un error ligeramente mayor que el de 1/3 de Simpson.

Errores globales

      Trapecios Compuestos         =

      1/3 Simpson Compuestos       =

      3/8 Simpson Compuestos       =

---

<!-- Page 33 -->

Método de Romberg

     Aplica la "extrapolación de Richardson" sobre los valores obtenidos por el método
      de los trapecios para obtener correcciones a las aproximaciones anteriores.
     El error de integración es muy pequeño.
     Sólo puede utilizarse con una cantidad de puntos          , siendo n el número de
      trapecios.
     Aplicamos el siguiente esquema, donde j es el grado del polinomio aproximante y
          es la cantidad de trapecios utilizados para obtener la aproximación. (Primer
      subíndice comienza en 0, el segundo en 1)

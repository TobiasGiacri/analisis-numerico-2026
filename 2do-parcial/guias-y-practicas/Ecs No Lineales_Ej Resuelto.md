<!-- Source: Ecs No Lineales_Ej Resuelto.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                   Ejercicio Propuesto– c1_2020

Tema: ECUACIONES NO LINEALES. Método de Bisección. Método de Newton-Raphson.

Ejercicio Propuesto

La ecuación
                                           cos(𝑥) = 2−𝑥

tiene infinitas soluciones positivas que llamaremos ri, donde r1 < r2 < r3 <…< rn < rn+1<…

   a) Calcule la raíz r1 perteneciente al intervalo [0,5;1,5] mediante el método de bisección, con una
      tolerancia de 0,5 × 10−2 . ¿Cuántas iteraciones son suficientes? ¿Cuál es el valor de la cota de
      error de la aproximación?
   b) Halle la raíz aproximada r3 partiendo de la aproximación inicial x0=5,5, aplicando el método
      de Newton-Raphson. Iterar hasta que se verifique |𝑥𝑖 − 𝑥𝑖−1 | ≤ 0,5 × 10−2 .

Resolución

Repasar previamente lo visto en teoría sobre resolución de ecuaciones no lineales y los métodos de
Bisección y Newton-Raphson.

Siendo
                                     f(x) = cos(𝑥) − 2−𝑥 = 0

Gráficamente




Ing. Carla D. Di Monno                                     Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                       Ejercicio Propuesto– c1_2020

   a) Método de Bisección

       El número de iteraciones n para una cota de error de 0,005 en el intervalo indicado se
       obtiene a partir de la expresión del error prospectivo.

       Error prospectivo

                                                    (𝑏 − 𝑎)
                                      |𝑥 − 𝑥𝑛 | ≤           = 𝜀
                                                      2𝑛

       Despejando n resulta:
                                                      (𝑏 − 𝑎)
                                               log
                                          𝑛≥             𝜀
                                                     log 2
       Reemplazando se obtiene:

                                                   (1,5 − 0,5)
                                             log
                                                      0,005
                                        𝑛≥
                                                    log 2

                                            𝑛 ≥ 7,64386

        Entonces, la cantidad de iteraciones suficientes para hallar r1 son n=8.
        Aplicando el código FORTRAN del método de bisección, presentado en las filminas de
teoría, se obtiene los valores que se presentan en la siguiente tabla de datos:

                     Iteración       ai          bi            mi             f(ri)
                         1       0,500000     1,500000      1,000000       0,040302
                         2       1,000000     1,500000      1,250000      -0,105126
                         3       1,000000     1,250000      1,125000      -0,027326
                         4       1,000000     1,125000      1,062500       0,007888
                         5       1,062500     1,125000      1,093750      -0,009385
                         6       1,062500     1,093750      1,078125      -0,000663
                         7       1,062500     1,078125      1,070313       0,003634
                         8       1,070313     1,078125      1,074219       0,001491

       La raíz aproximada en la iteración 8 es:

                                        𝑟1 ≅ 𝑚8 = 1,07422

       La cota del error de la aproximación de la primera raíz es:

                                   |𝑏1 − 𝑎1 | |1,5 − 0,5|
                         𝑒𝑟𝑟𝑜𝑟 =             =            = 0,00390625
                                       2𝑖         28




Ing. Carla D. Di Monno                                          Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 3 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                        Ejercicio Propuesto– c1_2020

   b) Método de Newton-Raphson

         Esquema iterativo para i>=1
                                                          𝑓(𝑥𝑖 )
                                          𝑥𝑖+1 = 𝑥𝑖 −
                                                          𝑓′(𝑥𝑖 )

         Donde la derivada de la función de la que se desea obtener la raíz es:

                                                         ln 2
                                           𝑓 ′ (𝑥𝑖 ) =        − 𝑠𝑒𝑛(𝑥)
                                                          2𝑥

        Aplicando el código FORTRAN del método de Newton-Raphson, cuyo núcleo principal es
presentado en las filminas de teoría, se pueden obtener los valores que se presentan en la siguiente
tabla de datos:

                      Iteración        xi          f(xi)         f'(xi)     |xi-xi-1|
                          0        5,500000     0,6865727      0,720857
                          1        4,547560    -0,2068446      1,016086    0,952440
                          2        4,751130     0,0015977      1,024989    0,203570
                          3        4,749571    -0,0000003      1,025076    0,001559

         Cortamos el cálculo en la tercera iteración porque se verifica que |𝑥3 − 𝑥2 | = 0,001559 <
0,005.
         La raíz aproximada es:
                                         𝑟3 ≅ 𝑥3 = 4,749571




Ing. Carla D. Di Monno                                          Facultad de Ingeniería – UNMdP - 2020

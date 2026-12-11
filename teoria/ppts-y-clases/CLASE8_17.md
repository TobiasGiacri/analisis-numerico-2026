<!-- Source: CLASE8_17.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 8

---

<!-- Page 2 -->

Sistemas de Ecuaciones No Lineales
Temas a tratar:
      Cálculo de Raíces de Polinomios.

      Análisis de Sensibilidad.

      Generalización para Sistemas de Ecuaciones.
            Método de Punto Fijo Sistemático
            Método de Newton
            Método de Newton Modificado (Quasi-Newton)
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   2

---

<!-- Page 3 -->

Cálculo de Ráices de Polinomios
Existen métodos especialmente diseñados para hallar
raices de polinomios.
     Uno de ellos es el método de QD (Quotient Difference)
     (No lo veremos en este curso, pero si alguien está interesado,
     puede verlo en http://www3.fi.mdp.edu.ar/analisis/temas/polinomios/qd.htm)
     Este método calcula las raíces reales y los factores cuadráticos.
     Combinado con el método de Bairstow permite calcular también
     las raíces complejas.

Deflación
     Otra forma consiste en calcular alguna raíz por cualquiera de los
     métodos vistos y dividir el polinomio con el método de Ruffini,
     para calcular las raíces restantes.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   3

---

<!-- Page 4 -->

Aplicaciones en Ingeniería

      En general, los problemas de Ingeniería se
      suelen expresar explícita o implícitamente, en
      forma    parámetrica, de forma tal que la
      solución propuesta mantenga su validez, aún
      ante una variación de dichos parámetros.


      Es decir, no se expresa la solución para un
      ”único valor” sino para un rango de valores.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   4

---

<!-- Page 5 -->

Sensibilidad de Polinomios
      Los coeficientes que conforman los polinomios
      son en general valores inexactos, debido a que:
            Provienen de datos empíricos.
            Son el resultado de extensos y complicados
            cálculos que pueden haber introducido errores, ya
            sean de representación, de redondeo ó propios del
            algoritmo utilizado.


      Por lo tanto, nos interesa saber:
            Cómo se ven afectados los valores de las raíces
            debido a la imprecisión de los coeficientes.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   5

---

<!-- Page 6 -->

Análisis de Sensibilidad
Supongamos que tenemos un polinomio cuyos coeficientes son ”exactos”

                         p n  x=a n x na n−1 x n−1⋯a1 xa0
 Al cuál dividimos por an, es decir, lo hacemos mónico.
                                    n                n−1
                         p n  x =x  n−1 x                 ⋯1 x 0
  Ahora consideremos un polinomio perturbado
                          *        *       n    *            n−1           *       *
                        p  x =a x a
                          n        n            n−1      x         ⋯a xa1       0



  Al cuál dividimos por a*n,
                              *        n       *         n−1          *        *
                         p  x =x 
                              n                n−1   x         ⋯ x
                                                                      1        0


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017               6

---

<!-- Page 7 -->

Análisis de Sensibilidad
 Sea
                                                     *              *
                                   Δ ai=ai−a ⇒ ai=a + Δ ai
                                                     i              i



 Por lo tanto:
                                   *                 *
          Δ α i=α i−α i ⇒ α i=α i + Δ αi para i=0, 1, 2,..., n-1


 Y sea Z el cero verdadero y Z* el cero del polinomio perturbado,
 entonces el error en Z será:

                                                     *                         *
                                   Δ Z=Z−Z =ε ⇒ Z=Z + ε

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017       7

---

<!-- Page 8 -->

Análisis de Sensibilidad
 De esta forma, podemos expresar el polinomio perturbado evaluado en
 una de sus raíces como:

                       *     *         *n       *         * n-1          *     *   *
                    p ( z )=z +α
                       n                        n−1   z           +⋯+α z +α =0
                                                                         1         0



 Por lo tanto, podemos expresar el polinomio exacto como:

                                   *        n      *                           *   n−1
                p( z)=(z + ε) + [(α + Δ α n−1)( z + ε)
                                                   n−1                                   ]+
                      *                   n−1      *
                +[(α n−2+ Δ α n−2 )(z + ε) ]+⋯+
                      *          *
                +[(α1 + Δ α1 )( z + ε)]+
                    *
                +(α0 + Δ α 0 )=0
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017                  8

---

<!-- Page 9 -->

Análisis de Sensibilidad
 Ahora bien, el Binomio de Newton responde a la siguiente expresión:


                              Binomio de Newton
    (a+b) =a + n a        ()             b+ n a
                                             ()           b+ n a
                                                              ()                    n a b n−1 +b n
                                                                                   ( )
               n      n            n−1              n−2   2          n−3    3
                                                                           b +⋯+
               1                            2                3                     n−1


   Donde cada coeficiente binomial se calcula de la forma:


                                                  n=     n!
                                                ()k k !⋅(n−k )!

Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2017                       9

---

<!-- Page 10 -->

Análisis de Sensibilidad
                                   *      n          *                         *   n−1
                  p( z)=(z + ε) + [(α n−1+ Δ α n−1)( z + ε)                              ]+
                        *              *    n−1
                  +[(α n−2+ Δ α n−2 )(z + ε) ]+⋯+
                        *          *
                  +[(α1 + Δ α1 )( z + ε)]+
                      *
                  +(α0 + Δ α 0 )=0

   Por lo tanto, podemos expandir la expresión anterior, por medio del
   binomio de Newton.


                              Binomio de Newton
    (a+b)n =a n + n a n−1 b+ n a n−2 b 2 + n a n−3 b 3 +⋯+ n a b n−1 +b n
                  1       () 2             ()
                                           3                ()
                                                          n−1                      ( )
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017                  10

---

<!-- Page 11 -->

Análisis de Sensibilidad

                                                      ε+ n z ε +⋯+ε ]+
                                                              ()
                               *   *       *n        * n-1            * n-2 2   n
                p(z)− p ( z )=[ z +n z
                                                         2
                    * n-1 *                  * n-2    *       n−1 *
                +[ z α n−1 +(n−1) z ε αn−1 +⋯+ε αn−1 ]+
                    * n-1                       * n-2              n−1
                +[ z Δ α n−1 +(n−1) z ε Δ α n−1 +⋯+ε Δ αn−1 ]+
                    * n-2 *                  * n-3    *       n−2 *
                +[ z α n−2 +(n−2) z ε α n−2 +⋯+ε αn−2 ]+
                    * n-2                       * n-3    *         n−2
                +[ z Δ α n−2 +(n−2) z ε Δ αn−2 +⋯+ε Δ α n−2 ]+
                + ⋯⋯⋯⋯⋯ +                                            Y despreciando
                    * *         *     *
                +[ z α1 +ε α1 + z Δ α1 +ε Δ α1 ]+                    los términos de
                     *                                               Ɛ2 y superiores
                +[α0 +Δ α0 ]-
                −[ z * n +α*n−1 z * n-1 +⋯+α*1 z * +α*0 ]≈
                         * n-1            * n-2 *           *
                ≈[n⋅z +(n−1)⋅z α n−1 +⋯+α1 ]⋅ε +
                + Δ α n−1 z * n-1 + Δ αn−2 z * n-2 +⋯+Δ α 1 z * + Δ α0 ≈0

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017           11

---

<!-- Page 12 -->

Análisis de Sensibilidad

   Por lo tanto podemos escribir que:

                                                                        n−1
                                   *   *             *     *                        *k
                  p( z)− p ( z ) ≈ p ' ( z )⋅ε + ∑ Δ α k z ≈0
                                                                        k=0




     Y reordenando, obtenemos:
                                                                n−1
                                           *   *                               *k
                                       p ' (z )⋅ε ≈ −∑ Δ α k z
                                                                k=0



Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017             12

---

<!-- Page 13 -->

Análisis de Sensibilidad

                                                           n−1
                                                                                *k
                                                       −∑ Δ α k z
                                                           k=0
                                   Δz = ε ≈
                                                               p ' * (z * )


  Por lo que tomando valor absoluto, obtenemos:
                                                            n−1



                                   ∣Δ z∣ = ∣ε∣ ≈
                                                           ∣∑ k
                                                             Δ
                                                            k=0
                                                               α z *k


                                                                     *      *
                                                                                     ∣
                                                               ∣p ' ( z )∣

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2017                13

---

<!-- Page 14 -->

Análisis de Sensibilidad
    Si acotamos a cada coeficiente, como:

                                           ∣Δ α k∣≤Δ



     Y si resulta válida la aproximación lineal, tenemos:


                                                     *       *2            * n−1
                                         1+∣z ∣+∣z ∣  +⋯+   ∣z ∣
                          ∣Δ z∣máx =∣ε∣≈            *   *
                                                                               ⋅Δ
                                                ∣p ' ( z )∣

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017            14

---

<!-- Page 15 -->

Análisis de Sensibilidad
    La sumatoria de la serie de potencias es :

                                                                    n−1                    *n
                                   *2                * n−1              ∣z ∣ −1
                        *
              1+∣z ∣+∣z ∣ +⋯+∣z ∣                             = ∑ ∣z ∣ = *   *k

                                                                k=0     ∣z ∣−1


     Y si resulta válida la aproximación lineal, tenemos:


                                        *         *2              * n−1                    *n
                  1+∣z ∣+∣z  ∣  +⋯+      ∣z ∣                                             ∣z ∣ −1
   ∣Δ z∣máx =∣ε∣≈                                                        ⋅Δ≈                            ⋅Δ
                         ∣p ' * ( z * )∣                                              *         *   *
                                                                                    (∣z ∣−1)⋅∣p ' (z )∣

Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2017                         15

---

<!-- Page 16 -->

Ejemplo de raíces de polinomios
  Se desea calcular las raíces del siguiente polinomio exacto.
   6            5                  4                  3                  2
  s −7.121 s +20.360142 s −29.66350899 s +22.9241445 s −8.720335761 s+1.227726208


                                       Graficando el intervalo de interés




Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017    16

---

<!-- Page 17 -->

Valores de las Raíces
  Vemos que todas las raíces obtenidas son reales

  Raíz                             x                                       abs(f(x)

     1                1.84300015693992                        2.45220369184118x10-10

     2                1.58299919931362                        5.49853478720719x10-12

     3                1.30346879703518                         4.14609359409950x10-9

     4                1.30251184663557                         5.67852189857672x10-9

     5          7.65000053167659x10-1                         2.16840434497101x10-19

     6          3.23999998139993x10-1                                         0
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017               17

---

<!-- Page 18 -->

Ejemplo de Raíces de Polinomios
  Repetimos el procedimiento, pero perturbando uno de sus coeficientes.

     1.001s6 −7.121 s 5 +20.360142 s 4 −29.66350899 s3 +22.9241445 s 2−8.720335761 s+1.227726208


                                           Graficando el intervalo de interés


     Perturbación




                                                                                 Raíces
                                                                                Complejas




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                           18

---

<!-- Page 19 -->

Ejemplo de Raíces de Polinomios
 Repetimos el procedimiento, pero perturbando uno de sus coeficientes.

     0.999s6 −7.121 s5 +20.360142 s 4 −29.66350899 s 3 +22.9241445 s2−8.720335761 s+1.227726208


                                              Graficando el intervalo de interés


        Perturbación




                                                               Raíces
                                                              Complejas

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                          19

---

<!-- Page 20 -->

Sistema de Ecuaciones No Lineales
     Encontrar la solución de un sistema de n ecuaciones no lineales
     con n incógnitas.


                                   f 1 x 1, x 2, x 3, , x n−1 , x n =0
                                   f 2  x 1, x 2, x 3, , x n−1 , x n =0
                                   f 3  x 1, x 2, x 3, , x n−1 , x n =0
                                   ⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯
                                   f n  x 1, x 2, x 3, , x n−1 , x n =0


       Esto significa hallar el vector:

                        X = x 1, x 2, x 3, , x n−1 , x n  tal que F  X =0

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2017      20

---

<!-- Page 21 -->

Ejemplo de un Sistema de 2 ecuaciones




                                                                           Raíz
                                         Raíz




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017          21

---

<!-- Page 22 -->

Método de Punto Fijo
 En el caso multidimensional, utilizaremos la versión sistemática
 del método de Punto Fijo, por lo tanto construiremos un esquema
 iterativo similar al visto en el caso de una sola variable.


  Partimos del sistema:

                                             F  X =0


  Y lo reescribimos como:

                                     X =X −⋅F  X =0

   Siendo Λ una matriz no singular.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   22

---

<!-- Page 23 -->

Método de Punto Fijo
  De esta forma, podemos denominar:

                                       Φ( X )= X−Λ⋅F ( X )


  Si la función vectorial F(X) tiene derivada contínua en todo el dominio Ω:

                                       Φ ' ( X )=I −Λ⋅F ' ( X )


  Es posible definir el siguiente proceso iterativo:

                                   X k +1=Φ( X k )          para (k=1, 2, 3, ... )


Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2017            23

---

<!-- Page 24 -->

Método de Punto Fijo

                               X k +1=Φ( X k )           para (k=1, 2, 3, ... )



 Este esquema iterativo converge rápidamente si Φ'(X) resulta pequeña
 en norma, para todo punto del dominio, por lo tanto, elegiremos la matriz
 Ʌ de forma tal que, dado un conjunto de valores iniciales X0:

                                   Φ ' ( X 0 )=I−Λ⋅F ' ( X 0 )=0


 De esta forma, si la matriz Jacobiana F '(X) es no singular, tenemos:

                                                                   −1
                                          =[ F '  X 0 ]

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2017       24

---

<!-- Page 25 -->

Método de Punto Fijo

                                                             −1
                                    =[ F '  X 0 ]


Si en el proceso de cálculo de Ʌ resultara que F'(X0) es singular, deberá
elegirse un nuevo valor para X0, de forma tal que se verifique que el
determinante de Ʌ es distinto de cero.



                                                               −1
  X k1=X k −⋅F  X k = X k −[ F '  X 0 ] ⋅F  X k                    para (k=1, 2, 3, ... )



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                            25

---

<!-- Page 26 -->

Teorema de Punto Fijo
      Sea Ω un dominio cerrado en Rn y dada una función
      F que satisfaga las siguientes condiciones.
      F está definida y es contínua en todo Ω.


     Para cada punto X que pertenece a Ω, el punto F(X)
   también cae dentro de Ω.


    Existe una constante L<1 tal que dados dos puntos X, Y
   que pertenezcan a Ω, se verifica la siguiente desigualdad.

                                   ∥F  X −F Y ∥ ≤ L⋅∥X−Y∥

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2017   26

---

<!-- Page 27 -->

Teorema de Punto Fijo
 Entonces se verifican las siguientes proposiciones:
 La ecuación vectorial X = Φ(X) posee exactamente
una solución S en Ω.

  Para cualquier elección del punto inicial X0 que
pertenece a Ω, la sucesión definida por el algoritmo de
aproximaciones sucesivas converge hacia la solución S.

 Para k=1,2,... se cumple la siguiente desigualdad.

                                               L
                                   ∥X k −S∥ ≤    ⋅∥X k −X k−1∥
                                              1−L
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2017   27

---

<!-- Page 28 -->

Teorema de Punto Fijo
En consecuencia, tenemos que:
                                                      k
                                           L
                               ∥X k −S∥ ≤    ⋅∥X 1− X 0∥
                                          1−L



Donde L puede ser aproximada por:

                                                   k1        k 
                                       ∥X      −X ∥
                                   L ≈
                                       ∥X k − X k−1∥

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   28

---

<!-- Page 29 -->

Ejemplo de un Sistema de 2 ecuaciones

    Sistema de
    Ecuaciones


     {
                             2     2
         f 1 x , y =x  y −4
                        x
         f 2  x , y =e  y−1




Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017   29

---

<!-- Page 30 -->

Función con n variables


              FUNCTION v_func(v, cant_ec )
              ! Calcula el vector de funciones evaluado en V
              ! V es un vector de cant_ec variables
              INTEGER cant_ec
              REAL(8) v(cant_ec), v_func(cant_ec)

              v_func(1) = 4 - v(1)*v(1) - v(2)*v(2)
              v_func(2) = 1 - exp(v(1)) - v(2)

              END FUNCTION



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   30

---

<!-- Page 31 -->

Matriz Jacobiana
     La matriz jacobiana



                                                                    [                                      ]
                                                                  f 1  x 1, x 2, x 3, , x n−1 , x n 
     F'(X), ó J(X), es una                                        f 2  x 1, x 2, x 3, , x n−1 , x n 
     matriz formada por las                              F  X = f 3  x 1, x 2, x 3, , x n−1 , x n 
     derivadas parciales de                                       ⋯⋯⋯⋯⋯⋯⋯⋯⋯
     primer orden de una                                          f n  x 1, x 2, x 3,  , x n−1 , x n 
     función F.




                                                                            [ ]
                                                                          ∂f1           ∂f 1                   ∂f1
                                                                                                  ⋯
                                                                          ∂ x1          ∂ x2                   ∂ xn
          Matriz                                                          ∂f2
                                                  J  x 1, x 2, , x n = ∂ x 1
                                                                                        ∂f 2
                                                                                        ∂ x2
                                                                                                  ⋯
                                                                                                               ∂f2
                                                                                                               ∂ xn
        Jacobiana                                                          ⋯
                                                                          ∂fn
                                                                                         ⋯
                                                                                        ∂f n
                                                                                                   ⋱            ⋮
                                                                                                               ∂f n
                                                                                                  ⋯
                                                                          ∂ x1          ∂ x2                   ∂ xn

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                                              31

---

<!-- Page 32 -->

Matriz Jacobiana


             FUNCTION m_jacob(V, cant_ec )
             ! Calcula la matriz jacobiana evaluada en V
             ! V es un vector de n variables
             INTEGER cant_ec,i,j
             REAL(8) V(cant_ec), m_jacob(cant_ec, cant_ec)

               m_jacob(1,1) = -2*V(1)
               m_jacob(1,2) = -2*V(2)
               m_jacob(2,1) = -exp(V(1))
               m_jacob(2,2) = -1

             END FUNCTION



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   32

---

<!-- Page 33 -->

Método de Punto Fijo                                             (Sistemas)

     SUBROUTINE p_fijo_sist(V_inic, cant_ec, tol, max_iter, formato)
     INTEGER iter, max_iter, pivote(cant_ec), info, cant_ec,i,k
     REAL(8) V_inic(cant_ec), V(cant_ec), DV(cant_ec), J(cant_ec, cant_ec), tol, error
     CHARACTER*15 formato

     iter=0
     error=2*tol
     V=V_inic

      WRITE (*, formato) iter, V

     ! Calcula la matriz Jacobiana
       J = m_jacob(V, cant_ec)

      ! Transforma la matriz Jacobiana en una matriz LU
       CALL DGETRF( cant_ec, cant_ec, J, cant_ec, pivote, info )

      ! Calcula la inversa de la matriz Jacobiana
                                                                             Sique en la
       CALL DGETRI( cant_ec, J, cant_ec, pivote, DV, cant_ec, info )
                                                                           próxima página

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                    33

---

<!-- Page 34 -->

Método de Punto Fijo                                             (Sistemas)
           DO WHILE ((error > tol) .AND. (iter < max_iter))

            ! Evalúa las funciones en el punto actual
              DV = v_func(V, cant_ec)

            ! Calcula los nuevos valores
              V = V - MATMUL(J, DV)

            ! Calcula el error
              error = normaM_v(DV)

              iter = iter + 1

           ! Imprime los valores calculados
              WRITE (*, formato) iter, V

           ENDDO

           END SUBROUTINE
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017      34

---

<!-- Page 35 -->

Utilización de Librerías




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   35

---

<!-- Page 36 -->

Librería LAPACK                                                  ( DGETRF )
            file dgetrf.f dgetrf.f plus dependencies
            prec double
            for Computes an LU factorization of a general matrix,
            using partial,pivoting with row interchanges.
            gams (General Algebraic Modeling System)

            file dgetri.f dgetri.f plus dependencies
            prec double
            for Computes the inverse of a general matrix, using
            the LU factorization, computed by DGETRF.
            gams (General Algebraic Modeling System)

            file dgetrs.f dgetrs.f plus dependencies
            prec double
            for Solves a general system of linear equations AX=B,
            A**T X=B,or A**H X=B, using the LU factorization
            computed by DGETRF.
            gams (General Algebraic Modeling System)


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017      36

---

<!-- Page 37 -->

Librería LAPACK                                                  ( DGETRF )




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017      37

---

<!-- Page 38 -->

Librería LAPACK                                                  ( DGESV )

           SUBROUTINE DGESV( N, NRHS, A, LDA, IPIV, B, LDB, INFO )
           *
           * -- LAPACK driver routine (version 3.2) --
           * -- LAPACK is a software package provided by Univ. Of
           *       Tennessee,    --
           * -- Univ. of California Berkeley, Univ. of Colorado
           *       Denver and NAG Ltd..--
           *       November 2006
           *
           *       .. Scalar Arguments ..
                   INTEGER            INFO, LDA, LDB, N, NRHS
           *       ..
           *       .. Array Arguments ..
                   INTEGER            IPIV( * )
                   DOUBLE PRECISION   A( LDA, * ), B( LDB, * )
           *    ..




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017     38

---

<!-- Page 39 -->

Librería LAPACK                                                  ( DGESV )


         *    =======
         *    Purpose
         *    =======
         *
         *    DGESV computes the solution to a real system of linear equations
         *       A * X = B,
         *    where A is an N-by-N matrix and X and B are N-by-NRHS matrices.
         *
         *    The LU decomposition with partial pivoting and row interchanges
         *    is used to factor A as
         *       A = P * L * U,
         *    where P is a permutation matrix, L is unit lower triangular, and
         *    U is upper triangular. The factored form of A is then used to
         *    solve the system of equations A * X = B.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017         39

---

<!-- Page 40 -->

Librería LAPACK                                                           ( DGESV )
 *   =========
 *   Arguments
 *   =========
 *
 *   N       (input) INTEGER
 *           The number of linear equations, i.e., the order of the matrix A.   N >= 0.
 *
 *   NRHS    (input) INTEGER
 *           The number of right hand sides, i.e., the number of columns of the matrix B. NRHS >= 0.
 *
 *   A       (input/output) DOUBLE PRECISION array, dimension (LDA,N)
 *           On entry, the N-by-N coefficient matrix A.
 *           On exit, the factors L and U from the factorization
 *           A = P*L*U; the unit diagonal elements of L are not stored.
 *
 *   LDA     (input) INTEGER
 *           The leading dimension of the array A.   LDA >= max(1,N).
 *
 *   IPIV    (output) INTEGER array, dimension (N)
 *           The pivot indices that define the permutation matrix P;
 *           row i of the matrix was interchanged with row IPIV(i).
 *
 *   B       (input/output) DOUBLE PRECISION array, dimension (LDB,NRHS)
 *           On entry, the N-by-NRHS matrix of right hand side matrix B.
 *           On exit, if INFO = 0, the N-by-NRHS solution matrix X.
 *
 *   LDB     (input) INTEGER
 *           The leading dimension of the array B.   LDB >= max(1,N).
 *
 *   INFO    (output) INTEGER
 *           = 0: successful exit
 *           < 0: if INFO = -i, the i-th argument had an illegal value
 *           > 0: if INFO = i, U(i,i) is exactly zero. The factorization has been
 *                 completed, but the factor U is exactly singular, so the solution could not be computed.


Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2017                                  40

---

<!-- Page 41 -->

Método de Newton
Si tomamos un sistema de ecuaciones no lineales y desarrollamos
las funciones en Serie de Taylor, y nos quedamos con el primer
término, obtenemos:



                        ∂f 1            ∂f1            ∂f1
                0=f 1 +      (s− x 0 )+     (t− y 0 )+     (r−z 0 )+⋯
                        ∂x              ∂y             ∂z
                        ∂f2             ∂f2            ∂f2
                0=f 2 +      (s−x 0 )+      (t− y 0 )+     (r−z 0 )+⋯
                        ∂x              ∂y             ∂z
                ⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯⋯
                        ∂fn             ∂fn            ∂fn
                0=f n +      (s−x 0 )+      (t− y 0 )+     (r− z 0 )+⋯
                        ∂x              ∂y             ∂z

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   41

---

<!-- Page 42 -->

Método de Newton
Como se puede apreciar, cada función es evaluada en la raíz
aproximada (x0, y0, z0, …), por lo tanto, hemos transformado un
sistema de n ecuaciones no lineales, en un sistema de
ecuaciones lineales.


                                      [J  X ]⋅ X 0 −S≈F  X 



 Lo cual nos conduce al siguiente esquema iterativo:

                                   X  k1= X  k −[J  X  k  ]−1⋅F  X  k  


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017               42

---

<!-- Page 43 -->

Ventajas del Método de Newton
     Se trata de un método robusto.

     Posee convergencia cuadrática.

     Necesita de un valor inicial cercano a la solución.

     Realiza una elevada cantidad de evaluaciones de
     funciones.

     Si la cantidad de variables es elevada, se dificulta
     la obtención de un valor inicial.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   43

---

<!-- Page 44 -->

Método de Newton                                          (Sistemas)

     SUBROUTINE newton_sist(V_inic, cant_ec, tol, max_iter, formato)
     INTEGER iter, max_iter, pivote(cant_ec), info, cant_ec
     REAL(8) V_inic(cant_ec), V(cant_ec), DV(cant_ec), J(cant_ec, cant_ec)
     REAL(8) tol, error
     CHARACTER*15 formato

     iter=0

     error=2*tol

     V=V_inic

      WRITE (*, formato) iter, V
                                                                             Sique en la
                                                                           próxima página

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                    44

---

<!-- Page 45 -->

Método de Newton                                          (Sistemas)

         DO WHILE ((error > tol) .AND. (iter < max_iter))

             J = m_jacob(V, cant_ec) ! Calcula la matriz Jacobiana

             DV = v_func(V, cant_ec) ! Evalúa las funciones en el punto actual

          ! Calcula el nuevo incremento DV
            CALL DGESV(cant_ec, 1, J, cant_ec, pivote, DV, cant_ec, info)

             V = V - DV ! Calcula los nuevos valores

             error = normaM_v(DV) ! Calcula el error

           iter = iter+1
           WRITE (*, formato) iter, V
         ENDDO

         END SUBROUTINE
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017         45

---

<!-- Page 46 -->

Método de Newton Modificado
   Si el sistema a resolver es muy grande, se suelen hacer
   ciertas aproximaciones. Así surgen variantes conocidas
   como métodos de Newton Modificado ó Cuasi-Newton.

                                                 f 1( X0)
                                     (s− x 0 )=
                                                ∂ f 1 (X 0 )
                                                    ∂x
                                                 f 2 ( X 0)
                                     (t− y 0 )=
                                                ∂ f 2 ( X 0)
                                                    ∂y
                                     ⋯⋯⋯⋯⋯⋯⋯⋯⋯
                                                 f n( X0)
                                     (r−z 0 )=
                                                ∂ f n ( X 0)
                                                    ∂z
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   46

---

<!-- Page 47 -->

Método de Newton Modificado


    SUBROUTINE newton_mod_sist(V_inic, cant_ec, tol, max_iter, formato)
    INTEGER iter, max_iter, cant_ec
    REAL(8) V_inic(cant_ec), V(cant_ec), DV(cant_ec), tol, error
    CHARACTER*15 formato

    iter=0

    error=2*tol

    V=V_inic

      WRITE (*, formato) iter, V

                                                                             Sique en la
                                                                           próxima página
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                    47

---

<!-- Page 48 -->

Método de Newton Modificado
        DO WHILE ((error > tol) .AND. (iter < max_iter))

        ! Calcula los incrementos
          DV = v_func(V, cant_ec)/v_deriv(V, cant_ec)

        ! Calcula los nuevos valores
          V = V - DV

        ! Calcula el error
          error = normaM_v(DV)

          iter = iter+1

          WRITE (*, formato) iter, V

        ENDDO

        END SUBROUTINE

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   48

---

<!-- Page 49 -->

Método de Newton Modificado

       Realiza menor cantidad de operaciones.

       No necesita resolver un sistema de ecuaciones
       lineales en cada iteración.

       Obtiene los incrementos de las variables por
       medio de simples cocientes.

       Converge más lentamente que Newton.

       Necesita de un punto de partida muy cercano a la
       solución.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   49

---

<!-- Page 50 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   50

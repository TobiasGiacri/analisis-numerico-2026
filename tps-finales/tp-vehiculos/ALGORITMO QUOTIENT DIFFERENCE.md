<!-- Source: ALGORITMO QUOTIENT DIFFERENCE.pdf -->

<!-- Page 1 -->

ALGORITMO QUOTIENT DIFFERENCE
                              GRUPO 12
INTEGRANTES: AGÜERO MARCOS, ALEJANDRO OLAVE MIKEL, CORTEZ CAMILA BELEN,
                        PEREA ROBERTO AGUSTIN

---

<!-- Page 2 -->

ALGORITMO QUOTIENT DIFFERENCE
Sirve para aproximar todos los factores lineales y cuadráticos, en los cuales se puede
expresar un polinomio de grado n; se necesita que todos los coeficientes de dicho
polinomio sean diferentes a cero. De esta forma es posible calcular las raíces del
polinomio.

                                               Los valores de la columna qi se van
                                               a ir acercando a los valores de las
                                               raíces, y la columna ei va a ir
                                               tendiendo a cero hasta que el error
                                               alcance una tolerancia determinada
                                               o se llegue a una cantidad
                                               determinada de iteraciones.

---

<!-- Page 3 -->

EJEMPLO
P(x) = - 2x4 + 14x3 - 10x2 - 32x + 23

Raíces halladas
x 1 = 5.68929
x 2 = 2.03045
x 3 = -1.42051
x 4 = 0.70077




                                        Últimas 6 iteraciones




           Primeras 6 iteraciones

---

<!-- Page 4 -->

MÉTODO BAIRSTOW
Se usa cuando los valores de la columna ei fluctúan, lo que indica que las raíces del
polinomio son co-modulares.

Permite refinar el factor cuadrático de un polinomio, es decir aquel que contiene
raíces de igual módulo, ya sean complejas o reales.



       x2 - u*x - v

                                    u = qi(m) +qi+1(m)
                                    v     =    qi(m-1)
                                    *qi+1(m)

---

<!-- Page 5 -->

EJEMPLO
P(x) = x3 - 2x2 - 16x + 32

 Raíces halladas
 x 1 = 4.000
                 |X1| = |X2|
 x 2 = - 4.000
 x 3 = 2.000



                               Los valores de la columna ei fluctúan
                                                ⬇
                                    RAÍCES CO-MODULARES
                                                ⬇
                                     MÉTODO DE BAIRSTOW

---

<!-- Page 6 -->

EJEMPLO
P(x) = 10x5 - 7x4 + 2x3 + 8x2 + 6x - 11
Raíces halladas
x 1 = 0.71552 + 1.00789 i
                             |X1| = |X2|
x 2 = 0.71552 - 1.00789 i
x 3 = -0.75928 + 0.58114 i   |X3| = |X4|
x 4 = -0.75928 - 0.58114 i
x 5 = 0.78752

                                           Los valores de la columna ei
                                                     fluctúan
                                                        ⬇
                                            RAÍCES CO-MODULARES
                                                        ⬇
                                            MÉTODO DE BAIRSTOW

---

<!-- Page 7 -->

PREPROCESAMIENTO DE POLINOMIOS
●   Homotecia sobre un polinomio: P(x) → c P(x) = Q(x) (c ≠ 0)
     ○ crea polinomios mónicos

●   Homotecia sobre la indeterminada: P(x) → P(cx) = Q(x) (c ≠ 0)
     ○ permite considerar polinomios con raíces positivas

●   Traslación sobre la indeterminada: P(x) → P(c + x) = Q(x)
     ○ completa un polinomio

●   Transformación recíproca: P(x) → xn p(1/x)
     ○ lleva las raíces de un polinomio a su complemento

---

<!-- Page 8 -->

EJEMPLO
P(x) = 14x3 - 18x2 + 3
c=2
Q(x) = 14x3 + 66x2 + 96x + 43

Raíces halladas
x 1 = - 2.36093 ⇾ -0.36093
x 2 = - 1.46604 ⇾ 0.53396
x 3 = - 0.88732 ⇾ 1.11268




                                ⇨

---

<!-- Page 9 -->

Variación de parámetros y comparación con
Newton-Raphson

 ●   Se decidió variar la tolerancia al error de un polinomio el cual tiene sus 4
     raíces a una distancia cercana.
 ●   También se hizo una comparación con el valor obtenido por Newton -
     Raphson
 ●   Esta última no fue buena, ya que suponemos que que se requiere un error
     todavía más pequeño.

---

<!-- Page 10 -->

EJEMPLO
P(x) = x⁴ − 4.11x³ + 6.331x² − 4.332x + 1.111

 Tolerancia: 0,01         Tolerancia: 0,001

 Iteraciones: 17          Iteraciones: 57

 x1=    1.19778           x1=    1.10805
 x2=    1.07141           x2=    1.04082
 x3=    0.96553           x3=    0.99891
 x4=    0.87528           x4=    0.96223

Newton-Raphson

Tolerancia 0,1          Tolerancia 1*10^-20
Iteraciones: 200        Iteraciones: 900
x1: -0.46892            x1: -0.46866

---

<!-- Page 11 -->

CONCLUSIONES

✓   Método sencillo
✓   Múltiples raíces de forma simultánea
✓   Raíces reales y complejas
✓   Eficiencia Computacional


ⅹ   Limitado a polinomios completos (requiere preprocesamiento)
ⅹ   Convergencia lenta

---

<!-- Page 12 -->

MUCHAS GRACIAS POR SU ATENCIÓN

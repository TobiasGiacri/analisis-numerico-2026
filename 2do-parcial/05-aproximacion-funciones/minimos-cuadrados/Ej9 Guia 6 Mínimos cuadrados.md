<!-- Source: Ej9 Guia 6 Mínimos cuadrados.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                Guía 6 de Trabajos Prácticos –c1_2020

Tema: Aproximación de Funciones e Integración Numérica

Ejercicio 9

(Resuelto por Ayud. Alumno Ignacio Jozami)

Para determinar una relación funcional entre el coeficiente de atenuación y el grosor de una
muestra de taconite V.P. Singh ajustó una colección de datos de un polinomio de mínimos
cuadrados lineal. Este autor, ¿eligió el mejor polinomio de mínimos cuadrados?




Resolución

        En busca de evaluar si un polinomio lineal de mínimos cuadrados es la mejor elección
se calcula un polinomio para cada grado (siempre menor a la cantidad de puntos -1, para no
obtener un polinomio interpolante) y se observa que la varianza y el RMS sean los menores.
        Dado que son 17 puntos, obtener un polinomio por mínimos cuadrados de grado 16 es
incorrecto, ya que sería el Polinomio interpolante. Se calculan los polinomios de grado 1
hasta grado 15. Para ello puede utilizar el código FORTRAN visto en las filminas de teoría.

       Se obtiene:

        Tabla 1: Valores de RMS y varianza obtenidos para cada polinomio de mínimos cuadrados.

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                 Guía 6 de Trabajos Prácticos –c1_2020




       En la Tabla 1, se observa que el polinomio aproximante que presenta la menor
varianza, bajo RMS y ajusta de mejor manera a los puntos datos es el polinomio de grado 8.
El mismo presenta la siguiente ecuación:
                                       2      3       4     5      6       7      8
                 P( x )=a+b . x +c . x +d . x +e . x +f . x +g . x +h . x +i. x

Donde: a = -7598.11911                            f = 106864581901.79869
       b = 774748.20027                           g = -597174210203.89478
       c = -33415895.91315                        h = 1869930789614.75806
       d = 801028554.58249                        i = -2515839189895.13379
       e = -11700268062.09716




            Figura 1. Aproximación de polinomio mínimos cuadrados grado 8 a puntos dato.

<!-- Source: slides_spline_cúbico_emmanuel_luján_v2.pdf -->

<!-- Page 1 -->

Análisis Numérico para
               Ingeniería
     Interpolación mediante SPLINE CÚBICO
         (Interpolación Segmentaria Cúbica)

                    Departamento de Matemáticas
                        Facultad de Ingeniería
                Universidad Nacional de Mar del Plata
                               Argentina
                                 2013


Ing. Emmanuel Luján | Info@emmanuellujan.com.ar | ww.emmanuellujan.com.ar

---

<!-- Page 2 -->

Imagen por Resonancia
   Magnética (IRM)

---

<!-- Page 3 -->

Detección de Tumores
●   Cáncer: enfermedad
    provocada por un grupo de
    células que proliferan sin
    control y se multiplican de
    manera autónoma,
    invadiendo localmente y a
    distancia otros tejidos.
●   Más de 200 tipos diferentes
●   Segunda causa de muerte
    en el mundo
                                  Tumor de Plexo Coroideo
●   Causa cerca del 13% de
    todas las muertes
●   7,6 millones de personas
    murieron de cáncer en el
    mundo durante 2007

---

<!-- Page 4 -->

Breve repaso de
    Interpolación Cúbica Spline
●   El grado del polinomio interpolante siempre es menor
    o igual a n cuando tenemos (n+1) puntos.
         – ¿Qué sucede si n=1000000?
●   La interpolación de funciones arbitrarias en intervalos
    cerrados usando polinomios es apropiada en muchos
    casos. Pero la naturaleza oscilatoria de los polinomios
    de grado alto le hace perder efectividad.
         – Sistema de Ecuaciones mal condicionados

●   Alternativa: dividir el intervalo de aproximación y
    construir un polinomio diferente (en general) en cada
    intervalo
         – Más usada: Interpolación Cúbica Spline

---

<!-- Page 5 -->

Breve repaso de
Interpolación Cúbica Spline

---

<!-- Page 6 -->

Breve repaso de
    Interpolación Cúbica Spline
●   Dada una función f definida en [a,b], y un grupo de nodos
    a = x0 < x1 < ... < xn = b , se denomina Polinomio Cúbico Interpolante Spline
    S, a la función que satisface las siguientes condiciones:
    (a) S es un polinomio cúbico, denotado Sj, en el subintervalo [xj ,xj+1], para
    cada j=0, 1, … n-1.

             –   Sj(x) = aj + bj (x - xj) + cj (x – xj)2 + dj (x - xj)3

    (b) S(xj) = f(xj)                    j=0, 1, …, n

    (c) Sj+1(xj+1) = Sj(xj+1)            j=0, 1, …, n-2

    (d) S'j+1(xj+1) = S'j(xj+1)          j=0, 1, …, n-2

    (e) S''j+1(xj+1) = S''j(xj+1)        j=0, 1, …, n-2

    (f) Se satisface para las fronteras:
             –   S''(x0) = S''(xn) = 0                  Frontera Libre,

                                ó bien
             –   S'(x0) = f'(x0) y S'(xn) = f'(xn) Frontera Sujeta

---

<!-- Page 7 -->

Condiciones: Continuidad

           (b) S(xj) = f(xj)           j=0, 1, …, n

           (c) Sj+1(xj+1) = Sj(xj+1)   j=0, 1, …, n-2

---

<!-- Page 8 -->

Condiciones: Igual Pendiente

             (d) S'j+1(xj+1) = S'j(xj+1)   j=0, 1, …, n-2

---

<!-- Page 9 -->

Condiciones:
Igual Concavidad

       (e) S''j+1(xj+1) = S''j(xj+1)   j=0, 1, …, n-2

---

<!-- Page 10 -->

Condiciones de Borde
●   (f) Se satisface para las fronteras:
            –   S''(x0) = S''(xn) = 0           Frontera Libre,

                           ó bien
            –   S'(x0) = f'(x0) y S'(xn) = f'(xn) Frontera Sujeta

---

<!-- Page 11 -->

Sistema de Ecuaciones




●   Ejemplo:
         –     Nro. intervalos: 3 => Nro. incógnitas: 12
         –     Nro nodos internos: 2 => Nro. ecuaciones: 8
         –     Nro. nodos frontera: 2 => Nro. ecuaciones: 4

---

<!-- Page 12 -->

Sistema de Ecuaciones
●   Quiero obtener: Sj(x) = aj + bj (x - xj) + cj (x – xj)2 + dj (x - xj)3
           –   Sj(xj) = aj = f(xj) => aj es dato

           –   hj= xj+1- xj => hj es dato

●   Álgebra de por medio, en base las condiciones anteriores,
    deberemos calcular el siguiente sistema de ecuaciones:




●   En base a los valores cj obtenidos se calculan los bj y dj

           –   bj = (1/hj) (aj+1 - aj) – (hj/3) (2 cj + cj+1) j=0, 1, …, n-1

           –   dj = (cj+1- cj)/(3 hj) j=0, 1, …, n-1

---

<!-- Page 13 -->

Código ejemplo

---

<!-- Page 14 -->

Tumor de Plexo Coroideo

---

<!-- Page 15 -->

Simulación de la
obtención de puntos

---

<!-- Page 16 -->

Interpolación Spline Cúbico

---

<!-- Page 17 -->

Bibliografía

●   www3.fi.mdp.edu.ar/analisis

●   National Geographic

● http://www.lookfordiagnosis.com/mesh_info.php?
term=Choroid+Plexus+Neoplasms&lang=1

●http://ckw.phys.ncku.edu.tw/public/pub/Notes/
ComputationalPhysics/Pang/Text/Code/F90/Chap2/spline.f90

●   http://users.dsic.upv.es/asignaturas/eui/cnu/libro/tema7/tema77.htm

---

<!-- Page 18 -->

Gracias :-)

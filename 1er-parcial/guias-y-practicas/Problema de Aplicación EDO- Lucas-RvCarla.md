<!-- Source: Problema de Aplicación EDO- Lucas-RvCarla.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Problema de Aplicación                               Problema de Aplicación EDO-PVI – c1_2020

Temas: EDO-PVI. Método de Euler. Método de Runke-Kutta 4to orden. Errores. Estrategias de
paso h.

Problema de Aplicación

El avance de especies virósicas puede modelarse a partir del siguiente sistema de ecuaciones
diferenciales:

  dS
     =−α1 . S . A−α2 . S . I
  dt
  dE
     =α 1 . S . A+α2 . S . I −β1 . E−β2 . E
  dt
  dA
     =β1 . E−ω1 . A
  dt
  dI
     =β2 . E−ω2 . I
  dt
  dR
     =ω1 . A−ω 2 . I
  dt

Donde S es la población sana, E los que están incubando quienes pueden pasar a la etapa de
infección (I) o de infección asintomática (A) y R son los recuperados.
Parámetros:
α1: parámetro relacionado con la infectividad de los individuos asintomáticos hacia los susceptibles.
Valor = 3.4E-6 días-1.
α2: parámetro relacionado con la infectividad de los individuos enfermos hacia los susceptibles.
Valor =3.4E-7 días-1, un orden de magnitud menor a α1, ya que alguien con síntomas debería estar
mas aislado que uno asintomático.
β1: flujo del compartimento de infectados al de asintomáticos, relacionado con el tiempo de
diferenciación de infectado a asintomático. Valor = 0.25 días-1.
β2: flujo del compartimento de infectados al de enfermos, relacionado con el tiempo de
diferenciación de infectado a enfermo. Valor = 0.25 días-1.
ω1: flujo del compartimento de asintomáticos al de recuperados, relacionado con el tiempo de
recuperación de los individuos asintomáticos. Valor = 1/6 días-1.
ω2: flujo del compartimento de enfermos al de recuperados, relacionado con el tiempo de
recuperación de los individuos enfermos. Valor = 1/7 días-1.

a) Evalúe como cambia el numero de infectados finales al modificar la cantidad total de la
población.
b) Calcule en cuanto tiempo desaparece el virus si contamos con una población de 600000.
c) Calcule como varía el tiempo en el cual la curva de asintomáticos llega al máximo como función
de la población inicial. Este valor puede considerarse como tiempo máximo de respuesta ante una
epidemia.
d) Evalúe el efecto en el tiempo máximo de respuesta e infectados totales que se produce al
modificar de a pares α1 y α2 ;β1 y β2 , que representan la velocidad de contagio y la velocidad de
recuperación.



Dr. Ing. Lucas Sánchez Fellay                              Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Problema de Aplicación                               Problema de Aplicación EDO-PVI – c1_2020

Introducción

La solución de un problema de EDO, resulta incompleta si uno no reporta el error con el que se
obtuvo dicha solución. Como vimos anteriormente, la función primitiva es lo que estamos
buscando, por lo que al no conocerla, tenemos que buscar una forma de estimar el error. Hay una
gran diferencia entre el error y una estimación de error. En el primer caso tenemos un valor correcto
y uno aproximado, simplemente la diferencia entre ellos es el error. Por otro lado, si no conocemos
el valor correcto, procedemos a estimar de alguna manera el error. Para la resolución de EDO por
métodos numéricos (métodos de Euler, modificado, mejorado ó RK4) la forma en la que
estimaremos el error esta relacionada con la estabilidad. Vamos a considerar que si al cambiar h, la
solución cambia poco, es una solución con error aceptable.




En el gráfico anterior, vemos la solución del problema en línea roja (recuerden que esta curva no la
tenemos). Además se observa en punto inicial (x0,y0) y luego están los elementos para calcular el
punto (x1,y1) de dos maneras diferente: la que usualmente venimos utilizando con el método de
Euler (tangente azul) y una alternativa que consiste en calcular dos pasos con Euler cada cada uno
utilizando un h=h/2 (en este caso utilizamos ambas tangentes, la azul para el primer paso de h/2 y la
de color verde para el segundo paso de h/2). Obviamente al final del intervalo estamos en el mismo
valor de x1=x0+h, pero obtenemos dos valores diferentes de la función: y1h e y12h2. El estimador del
error que obtenemos es simplemente la diferencia entre estos dos valores, Eestimado= |y1h – y12h2|.

Una vez obtenida la estimación del error, se procede con un esquema iterativo siguiendo la
Estrategia 1. Se calcula la estimación de error, si es mayor que la tolerancia (la cual dependerá del
caso en particular, puede ser por ejemplo la precisión en algún valor, por ejemplo, en la medida de
un eje, con cuantos dígitos conocemos ese valor), el intervalo vuelve a dividirse en dos, y ahora
calculamos la funcion en un solo paso de h/2 y en dos pasos con h/4. El proceso vuelve a repetirse
hasta que la estimación del error sea menor a la tolerancia.




Dr. Ing. Lucas Sánchez Fellay                              Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 3 -->

Análisis Numérico para Ingeniería
Problema de Aplicación                                 Problema de Aplicación EDO-PVI – c1_2020

En el caso de RKF, se procede con la siguiente Estrategia 2, la cual aprovecha el hecho de que el
método tiene una ecuación para calcular el error (ERKF).


              | |
                     α
                   tol
  hcorregido =h∗
                  E RKF
donde hcorregido es el nuevo valor de h que asegura un error menor a tol. E RKF es el error calculado por
el método de RKF, h es el paso aleatorio utilizado y α vale 0.22 si ERKF > tol, sino vale 0.2
Al tener esta fórmula, la forma de proceder es otra. En cada paso, se hace un cálculo de RKF con un
paso h aleatorio. Luego, a partir de los valores obtenidos se calcula un nuevo h, y se calcula y 1 con
ese h. Este proceso se repite en cada paso, y se obtiene el menor valor de h que asegura el error en
todo el intervalo en el cual se realizó el cálculo. El inconveniente que suele aparecer utilizando esta
estrategia, es que el valor final cae en un valor de x aleatorio. Para poder controlar en que valor de
la variable independiente finaliza el cálculo, se utiliza un h menor al calculado pero que a su vez es
divisor del valor final. Por ejemplo, si quiero calcular la primitiva entre 0 y 1, y el valor de h óptimo
calculado por la estrategia 2 resulta 0.2342, puedo recalcular utilizando un valor de h=0.2 constante,
y de esta manera aseguro un error aún menor que el pedido y además finalizo el cálculo en 1.


Resolución

Para realizar cualquiera de los dos cálculos pedidos en el problema, primero tenemos que elegir
método y paso h óptimo. Para esto resolveremos el inciso a) por Euler y por RK4, ambos con
corrección de paso utilizando la Estrategia 1.

Al resolverlo con una población inicial de 500000, obtenemos los siguientes resultados:




En los gráficos previos, podemos observar que los cálculos realizados por Euler o RK4 arrojan la
misma curva. Sin embargo, se encuentra una gran diferencia en el valor de h utilizado con cada
método aplicando la Estrategia 1. El paso h y el tiempo de cálculo para Euler fueron 1.4E-4 días y



Dr. Ing. Lucas Sánchez Fellay                                Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 4 -->

Análisis Numérico para Ingeniería
Problema de Aplicación                                               Problema de Aplicación EDO-PVI – c1_2020

2,7 segundos respectivamente y para RK4 7.8E-2 días y 4E-3 segundos. Podemos concluir que con
RK4 el método resulta más eficiente.

Ahora que decidimos utilizar RK4, procedemos a realizar los cálculos solicitados. Para el inciso a)
tenemos que realizar simulaciones con distinta cantidad de población inicial, y analizar cuánta gente
se infecta.

Los resultados obtenidos se resumen en la siguiente tabla:
            Población                Sanos        Infectados       % sanos     % infectados
              100000                    76626         23373           76.626      23.373
              200000                    28290         171710          14.145      85.855
              300000                    11179         288821           3.726      96.274
              400000                     4418         395582           1.105      98.896
              500000                     1714         498286           0.343      99.657
              600000                      650         599319           0.108      99.887

Observamos que a medida que la población inicial aumenta, la cantidad de infectados finales
aumenta. En el siguiente gráfico se observa un quiebre en el comportamiento de la curva en

                           120.000


                           100.000


                            80.000
              Porcentaje




                            60.000
                                                                                               % sanos
                            40.000                                                             % infectados


                            20.000


                             0.000
                                     0   100000 200000 300000 400000 500000 600000 700000
                                                     Poblacion inicial


aproximadamente 150000 habitantes, valor que podría considerarse la población crítica para esta
cepa de gripe.

b) Para calcular el tiempo en el que desaparece la gripe en una población de 600000 habitantes se
obtuvo el siguiente gráfico:




Dr. Ing. Lucas Sánchez Fellay                                             Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 5 -->

Análisis Numérico para Ingeniería
Problema de Aplicación                            Problema de Aplicación EDO-PVI – c1_2020




Donde podemos ver que con 600000 habitantes, la gripe desaparece en dos meses
aproximadamente, luego de haber contagiado a prácticamente toda la población.

Los incisos c) y d) del presente problema de aplicación se dejan como ejercicios propuestos para
que los resuelva el alumno.


Anexo 1

Código FORTRAN de la función vp

function vp(v,n)
integer n
real(8) vp(n),v(n)

vp(1) = 1.
vp(2) = -a1*v(2)*v(4) - a2*v(2)*v(5)
vp(3) = a1*v(2)*v(4) + a2*v(2)*v(5) - b1*v(3) - b2*v(3)
vp(4) = b1*v(3) - w1*v(4)
vp(5) = b2*v(3) - w2*v(5)
vp(6) = w1*v(4) + w2*v(5)

end function vp



Dr. Ing. Lucas Sánchez Fellay                             Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 6 -->

Análisis Numérico para Ingeniería
Problema de Aplicación                          Problema de Aplicación EDO-PVI – c1_2020

Código de Euler y RK4 con corrección de paso

Euler

function Eulerh(v,h,tol)
real(8) Eulerh(n),v(n),h,tol,v1(n),v2(n),erro

 erro = 2*tol
 i=1
 do while(erro.gt.tol)
  v1 = Euler(v,h)
  v2 = Euler(v,h/2)
  v2 = v2 + Euler(v+v2,h/2)
  erro = abs(v1(2)-v2(2))
  if (erro.gt.tol) then
     h = h/2.
  endif
 end do

 Eulerh = v1
end function Eulerh

RK4

function RK4h(v,h,tol)
real(8) RK4h(n),v(n),h,tol,v1(n),v2(n),erro

 erro = 2*tol
 do while(erro.gt.tol)
  v1 = RK4(v,h)
  v2 = RK4(v,h/2)
  v2 = v2 + RK4(v+v2,h/2)
  erro = abs(v1(2)-v2(2))
  if (erro.gt.tol) then
     h = h/2.
  endif
 end do

 RK4h = v1
end function RK4h




Dr. Ing. Lucas Sánchez Fellay                        Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 7 -->

Análisis Numérico para Ingeniería
Problema de Aplicación                                 Problema de Aplicación EDO-PVI – c1_2020

Anexo 2

Gráficos utilizados en el inciso a) para construir la tabla




Dr. Ing. Lucas Sánchez Fellay                                 Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 8 -->

Análisis Numérico para Ingeniería
Problema de Aplicación              Problema de Aplicación EDO-PVI – c1_2020




Dr. Ing. Lucas Sánchez Fellay            Facultad de Ingeniería – UNMdP - 2020

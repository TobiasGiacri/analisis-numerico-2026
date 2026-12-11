<!-- Source: Resolución Ej14G2- Carla.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                         Guía 2 de Trabajos Prácticos – c1_2020
Tema: EDO-PVI. EDO de orden superior. Método de Runge-Kutta Felhberg

Ejercicio 14

Resuelva el siguiente PVI:

y'''+2y''-y'-2y=et    y(0)= 1        y'(0)= 2       y''(0)= 0

Utilice el método de Runge-Kutta Felhberg y h=0,2.


Resolución

Breve Introducción

    •   Retomemos los conceptos vistos en la explicación del Ejercicio 3)a de la Guía 2 sobre EDOs
        y la implementación del método de Euler Simple vectorizado. Repasemos lo visto en teoría.

    •   Las EDOs de orden n se transforman en sistemas de n ecuaciones de primer orden para
        poder resolverlas con los métodos vistos en teoría. Esto se logra realizando un cambio de
        variables, es decir, cada derivada de y desde el orden 1 al (n-1) se reemplaza por una nueva
        variable.

Método de Runge-Kutta Felhberg

El método de Runge-Kutta-Fehlberg o Runge-Kutta de 6to orden, realiza 6 evaluaciones
funcionales por iteración e incorpora una fórmula para la estimación del error en cada paso.




Con estas ecuaciones podemos obtener numéricamente la función desconocida que resuelve la
ecuación diferencial planteada. Para lo cual necesitamos xn, yn, h y las derivadas n-ésimas-1 en (xn,
yn).

Para implementar este método en la resolución de un sistema de ecuaciones diferenciales en un
programa en lenguaje FORTRAN90 es conveniente trabajar en forma vectorizada, dado que
simplifica el programa y nos permite trabajar en una forma compacta. Entonces definimos los
siguientes vectores para nuestro problema:


Ing. Carla D. Di Monno                                     Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                          Guía 2 de Trabajos Prácticos – c1_2020

   •   vector de variables   v=[v(0),v(1),v(2),v(3)]=[t,y,p,q]=[t,y,y',y'']

   •   vector de derivadas   vd=[vd(0),vd(1),vd(2),vd(3)]=[1.,y',p',q']=[1.,y',y'',y''']
                                   =[1.,v(2),v(3), ev(0)+2*v(1)+v(2)-2*v(3)]

Cabe aclarar que vd(0)=1. siempre porque es la derivada de una variable independiente como x.

A continuación se muestran partes del código FORTRAN90 que implementa lo explicado
anteriormente.

Función FORTRAN90 que representa el problema a resolver

FUNCTION vd(v)
REAL(8), DIMENSION (0:cant_ec) :: vd, v
  vd(0)=1.0! SIEMPRE porque es la derivada de la variable independiente
  vd(1)=v(2)
  vd(2)=v(3)
  v(3)=exp(v(0))+2*v(1)+v(2)-2*v(3)
END FUNCTION

!cant_ec es una variable definida como parámetro en el programa principal que representa el
!orden de la ecuación diferencial.
!v(0) representa a la variable independiente x y v(1) a la variable dependiente y

Subrutina FORTRAN90 que implementa el método de Runge-Kutta Felhberg en forma vectorizada

SUBROUTINE RungeKuttaFehlberg(v, h, e)
REAL(8), DIMENSION (0:cant_ec) :: v, k1, k2, k3, k4, k5, k6, e
REAL(8) h
  k1=h*vd(v)
  k2=h*vd(v+k1/4.0)
  k3=h*vd(v+(3*k1+9*k2)/32.0)
  k4=h*vd(v+(1932*k1-7200*k2+7296*k3)/2197.0)
  k5=h*vd(v+(439*k1/216.0-8.0*k2+3680*k3/513.0-845*k4/4104.0))
  k6=h*vd(v-(8*k1/27.0+2.0*k2-3544*k3/2565.0+1859*k4/4104.0-11*k5/40.0))
  v=v+(25*k1/216.0+1408*k3/2565.0+2197*k4/4104.0-k5/5.)
  e=k1/360.0-128*k3/4275.0-2197*k4/75240.0+k5/50.+2.*k6/55.0
END SUBROUTINE RungeKuttaFehlberg

!Es una subrutina interna que se llama desde el código principal en un ciclo DO


Finalmente se ejecuta el programa desarrollado para resolver el ejercicio con el valor de h propuesto
(h=0.2).




Ing. Carla D. Di Monno                                      Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 3 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                        Guía 2 de Trabajos Prácticos – c1_2020




En el gráfico se observan la solución aproximada de y por RKF y sus correspondientes derivadas
primera y segunda.


Bonus 1

Podríamos también requerir que nos grafique como evoluciona el error con el valor de x en cada
paso, obtendríamos el siguiente gráfico:




Aclaración: El método de RKF nos permite realizar el cálculo de la estimación del error y este es un
vector, donde cada componente es el error en dicha variable. Es decir que la primer componente
corresponde al error en x (será nulo siempre), la segunda componente al error en y(x) y así


Ing. Carla D. Di Monno                                    Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 4 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                       Guía 2 de Trabajos Prácticos – c1_2020
sucesivamente según la cantidad de derivadas y por ende de componentes que tengamos.

Para pensar: En el gráfico se representa el máximo error en valor absoluto, por qué? Qué
conclusión se puede extraer de este gráfico?

Bonus 2

Qué pasaría si usaramos un h más grande con este método? Por ejemplo, usando h=0.5 y h=1.
obtenemos los siguientes gráficos:




Para pensar: Qué conclusiones puede obtener?


Bonus 3

Comparemos los resultados obtenidos mediante RKF con los distintos h con los obtenidos por otros
métodos de menor orden, como por ejemplo ES y RK4 (ver Anexo 1) .




Ing. Carla D. Di Monno                                   Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 5 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                       Guía 2 de Trabajos Prácticos – c1_2020




Para pensar: Analizando todos los gráficos mostrados, qué conclusiones puede obtener?


Anexo 1

Subrutina FORTRAN90 que implementa el método de Runge de 4to orden en forma vectorizada

SUBROUTINE RK4(v, h)
REAL(8), DIMENSION (0:cant_ec) :: v, k1, k2, k3, k4
REAL(8) h
  k1=h*vd(v)
  k2=h*vd(v+k1/2.0)
  k3=h*vd(v+k2/2.0)
  k4=h*vd(v+k3)
  v=v+(k1+2.0*k2+2.0*k3+k4)/6.0
END SUBROUTINE RK4

!Es una subrutina interna que se llama desde el código principal en un ciclo DO



Ing. Carla D. Di Monno                                   Facultad de Ingeniería – UNMdP - 2020

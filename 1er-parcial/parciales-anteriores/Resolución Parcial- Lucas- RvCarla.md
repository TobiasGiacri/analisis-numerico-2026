<!-- Source: Resolución Parcial- Lucas- RvCarla.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                         Ejemplo Parcial – c1_2020

Temas: EDO-PVI. EDO de orden superior. Método de Euler. Método de Runke-Kutta 4to orden.

Ejercicio Ejemplo Parcial

La ecuación que describe un tiro vertical con rozamiento es la siguiente:
    d2 y          dy 2
 m 2 =−mg+r
    dt             dt             ( )
Donde m=100kg, r=1kg/s y g=9.8m/s2.

b) Encuentre el valor de la velocidad terminal de la masa en caída libre.
c) Calcule la altura a la cual llega la masa si se la dispara con una velocidad inicial de 20m/s.

Resolución

Lo primero que nos llama la atención es que la ecuación diferencial tiene una derivada de orden 2, y
dijimos que los métodos vistos en la teoría solo pueden integrar ecuaciones de orden 1. La forma de
solucionar el problema es realizando un cambio de variable, para pasar de una ecuación de orden 2
a dos ecuaciones de orden 1. Se introduce una nueva variable A, y se la iguala a y’, de esta manera,
solo aparecen derivadas primeras. El sistema resultante es el siguiente:




     {                                  {
                     dy
               A=
                     dt
          dA        dy
      m      =−mg+r
          dt        dt

Si bien a la vista resulta mas complejo, al plantear las ecuaciones para resolver por Euler resulta
simple:

Ecuaciones 1

  x n+1=x n +h

  y n+1 = y n+ y ' (x , y ) .h
                      n       n




  A n +1=A n + A ' (x , y ) . h
                          n       n




Con estas tres líneas podemos integrar la ecuación diferencial de caída libre. Si las observamos,
vemos que para el primer paso podemos calcular todos los valores n+1, dado que x n, y n, e y’(xn,yn)
son valores iniciales que deben ser dato para que el problema tenga solución (recordar que si la
ecuación es de segundo orden, debemos conocer los valores iniciales hasta las derivadas de un
orden inferior). El valor de h también es conocido y A’ (xn,yn) se puede calcular despejándolo del
sistema de ecuaciones diferenciales:




Dr. Ing. Lucas Sánchez Fellay                                Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                        Ejemplo Parcial – c1_2020

              r
 A '=−g+        y'
              m

Para implementar las Ecuaciones 1, resulta ventajoso utilizar la forma vectorial. La misma consta de
dos vectores que llamaremos v y vp. En el vector v pondremos las variables y en el vector vp las
respectivas derivadas respecto a la variable independiente, en este caso el tiempo. Por lo tanto, los
vectores quedan:

 v =[t , y , A ]

           dt
 vp=[1(       ), y ' , A ' ]
           dt

Y las Ecuaciones 1 se expresan en forma vectorizada de la siguiente manera:

 v =v + vp . h

A continuación se muestra el código FORTRAN de una función vp que representa el problema de la
caída libre:

function vp(v,n)
integer n
real(8) vp(n),v(n)

vp(1) = 1.
vp(2) = v(2)
vp(3) = -g+r/m*(v(2)**2)

end function vp

En esta función, el vector v contiene las variables t en v(1), y en v(2) y A en v(3) y n es la cantidad
de variables.

La función que calcula dy utilizando Euler es la siguiente:

function Euler(v,h)
real(8) Euler(n),v(n),h

 Euler = h*vp(v,n)
end function Euler

Y la que calcula dy para RK4 es la siguiente:

function RK4(v,h)
real(8) RK4(n),v(n),k1(n),k2(n),k3(n),k4(n),h



Dr. Ing. Lucas Sánchez Fellay                                 Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 3 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                          Ejemplo Parcial – c1_2020



 k1 = h*vp(v,n)
 k2 = h*vp(v+k1/2.0,n)
 k3 = h*vp(v+k2/2.0,n)
 k4 = h*vp(v+k3,n)
 RK4 =(k1 + 2.*k2 + 2.*k3 +k4)/6.0
end function RK4

Para calcular el vector v en al código principal se utilizan las siguiente líneas:

select case (op)
 case (1)
  v = v + Euler(v,h)
 case (2)
  v = v + RK4(v,h)
 end select

Si op vale 1 el cálculo se realiza por Euler y si vale 2 por RK4.

Finalmente llegamos al momento de calcular, por fin, la velocidad terminal y la altura máxima. Para
ello debemos realizar un estudio de convergencia y seleccionar el método mas adecuado. A priori
resulta imposible adivinar el valor de h o el método mas adecuado, por lo el cálculo lo haremos para
varios valores de h y utilizaremos dos métodos, el de Euler y el RK4.
En los 4 gráficos siguiente se muestran los resultados obtenidos por RK4 a la izquierda y de Euler a
la derecha, a su vez, a medida que bajamos en la hoja el cálculo se realiza con h mas pequeños.




Dr. Ing. Lucas Sánchez Fellay                                 Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 4 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                     Ejemplo Parcial – c1_2020




Primero tenemos que definir cuando la velocidad es terminal (no cambia con el tiempo). Para ello
utilizamos un ciclo while como se muestra a continuación:

do while (dife>tole)
 vant=v(3);
 !Calculo de un paso por algun método
 dife=abs(vant-v(3));
endwhile

En la variable vant esta el vector v en el paso anterior. Además tenemos que elegir un valor para la
variable tole, que va a definir con que precisión obtenemos el valor de la velocidad terminal. En
este caso se utilizó 1E-5. Al observar los resultados, vemos que la velocidad terminal obtenida por
cada método y con diferentes h no varían demasiado. Sin embargo si varían los tiempo en los cuales
se llega a este resultado y aún mas importante es la oscilación que se observa al utilizar Euler con
un paso h de 3. Finalmente se realizaron dos cálculos más con un paso h=0.01 y vemos que ambos
métodos dan prácticamente el mismo resultado.




Dr. Ing. Lucas Sánchez Fellay                             Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 5 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                      Ejemplo Parcial – c1_2020

Las conclusiones que se obtienen son:

●       El valor de velocidad terminal resulta insensible a variaciones tanto de h como del método
utilizado.

●      El tiempo en el cual la velocidad no cambia es muy dependiente de h y del método utilizado.

●      RK4 es estable aún para valores de h pequeños.


b) Para el cálculo de la altura máxima obtenemos los siguientes resultados:




Con el fin de estudiar la dependencia de los resultados con h, se realiza el cálculo con un h más
grande para RK4 y uno más pequeño para Euler obteniendo:




Vemos que en el caso de RK4, a pesar de haber utilizado un h mas grande, el resultado no cambia.
Luego podemos concluir que un h=0.5 es suficiente para el método de RK4. En el caso de Euler,
obtuvimos un valor muy similar al de RK4 con un h sensiblemente menor, como era de esperar.



Dr. Ing. Lucas Sánchez Fellay                              Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 6 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                   Ejemplo Parcial – c1_2020

Vale aclarar también, que la precisión con la que se calcula el tiempo depende directamente de h,
por lo que si lo que se pretende es calcular el tiempo que se tarda en alcanzar la altura máxima,
debemos utilizar nuestra tolerancia como paso h. Por ejemplo, el tiempo que calculamos por RK4
con h=0.5 es 2.5±0.5 en cambio por Euler con h=0.05 es 2.45±0.05 .




Dr. Ing. Lucas Sánchez Fellay                            Facultad de Ingeniería – UNMdP - 2020

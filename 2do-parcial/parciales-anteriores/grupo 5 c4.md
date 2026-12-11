<!-- Source: grupo 5 c4.pdf -->

<!-- Page 1 -->

Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 5 (C4)




     Comenzado el lunes, 7 de diciembre de 2020, 19:36
             Estado    Finalizado
      Finalizado en    lunes, 7 de diciembre de 2020, 20:46
           Tiempo      1 hora 10 minutos
         empleado
        Calificación   34,00 de 35,00 (97%)

---

<!-- Page 2 -->

Pregunta 1
               Una barra de aluminio de 30 cm, se encuentra a una temperatura homogénea de 25°C.
Finalizado
               Propiedades del aluminio:
Puntúa 19,00
sobre 20,00    d = 2700 kg/m3, k = 247 W/m*K, cp=900 J/kg*k.

               Ecuación de conducción unidireccional:




               Resuelva:
               a) Sabiendo que la temperatura del borde izquierdo se eleva repentinamente hasta 200°C, calcule con una
               precisión 0.5 segundos (dt=0.5s) la temperatura a 1cm de dicho borde en función del tiempo para los primeros 15
               segundos y grafíquelos. Reporte dx,dt y el método utilizado justificando su elección.
               b) Calcule utilizando el método explicito, el tiempo que demora el centro en llegar a 50 grados. Indique con que
               precisión hallo dicho valor, tanto en el tiempo como en la posición.
               c) Luego, uno de los bordes se pone en contacto con un aislante, de modo que se puede considerar que por ese
               borde no se pierde calor. Explique como discretizar dicha condición de borde, si hay mas de un modo explique
               ambos. (no es necesario transcribir el código, aunque si debe explicar como lo incluiría)




               a) Para la resolución del ejercicio tomo un dt=0.5 s como indica la consiga. Dado que quiero analizar respecto a
               1cm del borde que se encuentra a 200°C tomo un dx=0.01m (largo total=0.3m). Con estos valores y considerando
               las constantes Cp, k y d que nos brinda el problema, el r=0.508, lo cual nos indica que no es posible utilizar el
               método explicito. Es por esto, que para la resolución utilizo el método indirecto o de Crank-Nicolson.

               Utilizando una tolerancia de 0.001, los resultados obtenidos de temperatura para la posición de 1cm del borde
               izquierdo en función del tiempo fueron:

                t [s]       T[°C]
               0.00000     25.00000
               0.50000     85.74632
               1.00000 110.55693
               1.50000 124.43294
               2.00000 133.48494
               2.50000 139.95319
               3.00000 144.85989
               3.50000 148.74187
               4.00000 151.91016
               4.50000 154.55854
               5.00000 156.81460

               5.50000 158.76617
               6.00000 160.47589
               6.50000 161.98977
               7.00000 163.34246
               7.50000 164.56062
               8.00000 165.66511
               8.50000 166.67257
               9.00000 167.59637
               9.50000 168.44749
               10.0000 169.23497
               10.5000 169.96635
               11.0000 170.64799
               11.5000 171.28527
               12.0000 171.88280
               12.5000 172.44455
               13.0000 172.97395
               13.5000 173.47398
               14.0000 173.94727
               14.5000 174.39610

               15.0000 174.82253

---

<!-- Page 3 -->

b) Para poder calcularlo con el método explícito los valores de dt y dx deben cambiar. En este caso opto por fijar
el valor de r=1/6 ya que este tiene una ventaja especial que minimiza el error de truncamiento. Para dx voy a
mantener el valor de dx=0.01m. Con estos valores y las constantes de Cp, d y k, se obtiene un valor de
dt=0.16396760889272444.

Teniendo en cuenta todas estas condiciones, el centro de la barra llega a los 50°C a los 51.4848 s
aproximadamente.



c) Al agregarse a un borde un aislante para evitar la pérdida de calor, podríamos considerar para la resolución que
tenemos una pared adiabática. Entonces, para una condición de borde adiabático el calor es cero, por lo tanto
luego de discretizar la derivada primera en x, la condición que nos queda es:
(Tji+1 – Tij)/dx=0 entonces Tji+1=Tij y k dT/dx = q
Esto nos indica que en ese borde hay dos temperaturas iguales (la del borde y la siguiente).
Otra forma de realizarlo es discretizando usando una derivada primera centrada, utilizando un nodo ficticio que
estaría por fuera del dominio, llegando a:
(Tji+1 – Ti-1j)/2dx=0 entonces Tji+1=Tji-1
=> Reemplazando en la ecuación discretizada con la que se calculan los nodos:
−rT j+1i−1+(2+2 r )Ti j+1−rTi+1 j+1=r Ti−1 j +(2−2r )Tij+rTji+1
En el caso que r=1 se llega a:
2Tji-1-4Tij+Tij+1+Tij-1=0

Sea por la primer forma o esta última, hay que agregar la ecuación en la condición de borde que corresponda
para el lado adiabático.




Comentario:
a) bien, el grafico lo envio por mail. 10/10

b) Bien, pero no indica precisión. 4/5

c) Muy bien 5/5

---

<!-- Page 4 -->

Pregunta 2
               Responda con sus palabras:
Finalizado
               a) En el método de resolución de ecuaciones diferenciales hiperbólicas, explique con detalle como se calcula el
Puntúa 15,00
sobre 15,00    primer paso de tiempo.

               b) Discretice la ecuación diferencial elíptica considerando que dx y dy pueden ser diferentes. En que casos
               conviene utilizar dicha discretización?
               c) Compare los método explicito e implícito en cuanto a su precisión, el método implícito es mas exacto? Se
               pueden obtener resultado con buena precisión con el método explícito?


               a) Para calcular el primer valor de una EDDP hiperbólica es necesario conocer la velocidad inicial, ya que es
               necesario cambiar el término uij-1 de la ecuación general por un valor que resulta ui-1=ui1-2 v(x) Δt (se utiliza MRU
               en el primer paso).
               Siendo la ecuación general: Uij+1=uji+1+uji-1-uij-1 (para llegar a esto, en el caso de cuerdas se consideró que T*g*
               (dt^2)/ (w*(dx^2))=1). Lo que permite obtener un avance temporal = dt= dx/(T+g/w)^1/2.

               Ahora, reemplazando el valor de ui-1para el instante inicial j=0, se llega a: ui1=u0i+1+u0i-1-ui1+ 2 v(x) Δt.

               Reordenando se obtiene la expresión que permite realizar el cálculo de los valores correspondientes al primer paso
               del método:

               ui1=(u0i+1+u0i-1)/2 + 2 v(x) Δt

               Esto es necesario realizarlo ya que no se tienen datos de un tiempo anterior a las condiciones iniciales.

               b) Para discretizar la ecuación diferencial elíptica por el método de diferencias finitas, consideramos que durante un
               tramo la derivada no cambia.

               Siendo para las derivadas primeras:

               dT/dx=(Tji+1 – Tij)/dx y dT/dy=(Tj+1i – Tij)/dy

               y para las derivadas segundas:

               d2T/dx2=(Tji+1-2Tij+Tji-1)/dx2    y d2T/dy2=(Tij+1-2Tij+Tij-1)/dy2
               Resultando finalmente:

               (Tji+1-2Tij+Tji-1)/dx2 + (Tij+1-2Tij+Tij-1)/dy2=0

               Esto es útil para los casos donde los espaciamientos de la grilla no se puedan tomar iguales (en geometrías
               complejas)


               c) Al realizar una comparación entre los métodos explícitos e implícitos, se podría decir que:

               El método explícito presenta una ventaja frente al explícito ya que para calcular los valores próximos en el tiempo,
               estos sólo dependen de los anteriores, esto genera que el algoritmo sea más sencillo y más fácil de implementar.
               Pero, este método presenta una gran limitación en su utilización ya que al reemplazar las derivadas por diferencias
               con distinto orden de error (la de la posición es de orden 2 y la del tiempo de orden 1), se torna inestable. Es por
               esto que sólo puede utilizarse en casos unidimensionales cuando r<=0.5 o en casos bidimensionales cuando
               r<=0.25. Esta condición nos limita en la elección de dx y dt. Es por esto que este método es menos exacto que el
               implícito, ya que la exactitud también va a estar limitada por los errores dependientes del tamaño de dx. Con un
               r=1/6 se obtiene una ventaja especial ya que se minimiza el error de truncamiento (permite obtener resultados con
               una buena precisión). De igual manera, en ocasiones el estar limitado por el r<=0.5 o 2>=0.25 (dependiendo las
               dimensiones), puede llevar a que los valores de dx o dt utilizados no sean representativos para la evolución del
               problema.

               Para el caso del método implícito, al reemplazar las derivadas por diferencias centradas en ambos casos, tanto el
               error en el espacio como en el tiempo son de orden 2. Lo que hace que el método sea más estable para cualquier
               valor de r, con más posibilidades para la elección de los valores de dx y dt. Pero, requiere resolver un sistema de
               ecuaciones lineales para cada valor de t ya que los valores próximos en el tiempo no solo dependen de los
               anteriores sino que de los adyacentes para ese tiempo próximo, haciéndolo más complejo para su implementación.



               Comentario:
               Todo muy bien 15/15

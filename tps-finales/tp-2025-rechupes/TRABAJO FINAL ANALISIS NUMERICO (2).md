<!-- Source: TRABAJO FINAL ANALISIS NUMERICO (2).pdf -->

<!-- Page 1 -->

Universidad Nacional de Mar del Plata
                             Facultad de Ingeniería
                             Departamento de Ingeniería Mecánica
                             Asignatura: Análisis numérico para ingeniería




                 Rechupes en piezas inyectadas

Integrantes de la cátedra:

   •   Profesor Asociado: Lizzaralde, Francisco
   •   Profesor Adjunto: Alvares, Francisco
   •   Jefe de Trabajos Prácticos: Di Monno, Carla
   •   Ayudante graduado: Sanchez Fellay, Lucas
   •   Ayudante estudiante: Morales, Victoria

Comisión N° 8

Integrantes:

   •   Hecheme Palauro, Octavio Román
   •   Martin, Rodrigo
   •   Vozza, German Andrés
   •   Zornetta, Exequiel



Fecha de entrega: 07/12/2022

---

<!-- Page 2 -->

•   Introducción
    Una vez que se llena el molde en el proceso de inyección, se produce la transferencia
de calor desde el polímero fundido hacia las paredes del molde, el cual se encuentra a una
temperatura inferior a la del polímero inyectado. De esta forma, se genera una capa sólida
en toda la superficie del molde, y un eventual enfriamiento de toda la pieza desde la
superficie hacia el centro de la misma. El material experimenta una contracción volumétrica
producida por la solidificación la cual debe ser compensada con la inyección de una
cantidad de material fundido extra. Esta etapa es la que se conoce como compactación o
empaquetamiento y su duración se extiende hasta que el canal de inyección se solidifica.
Por lo tanto, la inyectora deja de proveer de material fundido a la cavidad del molde. De
esta manera, el líquido presente experimentará una contracción volumétrica, generando un
hueco dentro o en la superficie de la pieza, lo cual se conoce como rechupe.
    Los rechupes corresponden a uno de los defectos característicos en la inyección de
polímeros termoplásticos, y puede resultar determinante si lo que se busca es una
excelente estabilidad dimensional del producto final. Para evitarlos se pueden modificar
distintas variables de control como lo son: la temperatura del molde, la temperatura del
polímero fundido, la ubicación del punto de inyección, la cantidad de los mismos, la
geometría de la pieza, etc.
    El cálculo por diferencias finitas es una gran herramienta para realizar las
aproximaciones necesarias en análisis térmicos, dando una mayor sencillez de
configuración y rapidez en los resultados cuando la geometría o condiciones de contorno
implican soluciones muy complejas para su evaluación numérica. Esto nos puede permitir
eliminar el problema de los rechupes con un nuevo diseño, mejorando la transferencia
térmica para evitar gradientes de temperatura, optimizar el tiempo de proceso, evaluar de
forma más rápida el uso de distintos materiales, y evitar el llenado incompleto del molde
teniendo en cuenta el cálculo del tiempo de cierre del canal.
    Si en el gráfico de temperatura obtenido con este método se observa que el llenado del
molde no es balanceado, se puede mover la posición del punto de inyección o agregar otros
puntos. Además, se puede observar el tiempo que tarda en cerrarse el canal para realizar
modificaciones en los tiempos del proceso. Se busca una efectividad de la transferencia
térmica con una extracción efectiva de calor y enfriamiento uniforme para descartar los
defectos.
   Para realizar el análisis elegimos como polímero al Polipropileno isotáctico
(homopolímero) del cual se tiene la siguiente curva Volumen Específico VS Temperatura:

---

<!-- Page 3 -->

Figure 1. Isobaric pressure-volume-temperature (pvT) curves of the different iPP grades at different
                          pressures. The cooling rate was about 7 K/min.



Figura 1. Volumen Específico vs Temperatura para el polipropileno isotáctico


        En este caso usamos Diferencias finitas en ecuaciones diferenciales en derivadas
parciales parabólicas, ya que tenemos una variable espacial y otra temporal, tomando como
simplificación que el flujo de calor en la dirección z (perpendicular a X e Y) es despreciable.
        Quedando la ecuación de flujo de calor de la siguiente forma:
                                        ∂2 𝑇 ∂2 𝑇           ∂𝑇
                                   𝑘(      2
                                             + 2 ) = 𝐶𝑝. ρ.
                                        ∂𝑋    ∂𝑦            ∂t



        donde:
        -   k: conductividad térmica
        -   Cp: capacidad calórica
        -   ρ: densidad del material

---

<!-- Page 4 -->

•   Propiedades específicas del material a estudiar:
       - Capacidad calorífica (Cp) = 1675 J/KgK
       - Densidad (⍴) = 946 kg/m3
       - Conductividad térmica= 0.15 W/mK
       - ∆Hcristalización=90000 J/Kg


       Se tuvo que calcular r para determinar qué método utilizar:


                             𝑘.∆t                                     𝑘.∆t
                     𝑅1 = ⍴.Cp.∆x                              𝑅2 = ⍴.Cp.∆y



       r= R1+R2
      Se obtuvo un r=0.2094, y este valor al ser menor a 0.25, es posible resolver
mediante el método explícito garantizando una mejora en la exactitud, en caso contrario el
mismo se volvería inestable y habría que recurrir al método implícito de Crank-Nicholson.

       Discretización de las derivadas parciales para el método explícito:
       Se escriben las ecuaciones considerando solo el orden de error, para las variables
X e Y, quedando en 2 dimensiones, dado que el flujo en la dirección de z fue despreciado:



                    ∂2 𝑇   𝑇(𝑥𝑖−1 , 𝑡𝑞 ) − 2𝑇(𝑥𝑖 , 𝑡𝑞 ) + 𝑇(𝑥𝑖+1 , 𝑡𝑞 )
                         =                                              − 𝑂(ℎ2 )
                    ∂𝑋 2                      ℎ2


                    ∂2 𝑇   𝑇(𝑥𝑗−1 , 𝑡𝑞 ) − 2𝑇(𝑥𝑗 , 𝑡𝑞 ) + 𝑇(𝑥𝑗+1 , 𝑡𝑞 )
                       2
                         =                                              − 𝑂(𝑘 2 )
                    ∂𝑌                        𝑘2


       Luego se escribe la diferencia ascendente para un caso unidimensional, donde los
subíndices hacen referencia a la posición y los supra índices al tiempo:
                                             𝑞+1     𝑞
                                    ∂T 𝑇𝑖,𝑗 − 𝑇𝑖,𝑗
                                       =           − 𝑂(∆t)
                                    ∂t      ∆t
       Estas 3 expresiones se reemplazan en la ecuación del flujo de calor, y denominando
h=∆x y k=∆y se obtiene:


                𝑞        𝑞      𝑞        𝑞          𝑞      𝑞                  𝑞+1   𝑞
             𝑇𝑖+1,𝑗 − 2𝑇𝑖,𝑗 + 𝑇𝑖−1,𝑗 𝑇𝑖,𝑗+1 − 2𝑇𝑖,𝑗 + 𝑇𝑖,𝑗−1             𝑇𝑖,𝑗 − 𝑇𝑖,𝑗
           𝑘(                       +                        ) = 𝐶𝑝. ⍴. (            )
                     (∆x)2                   (∆y)2                            ∆t

---

<!-- Page 5 -->

𝑞+1
       Si se despeja el término 𝑇𝑖,𝑗 :


              𝑞+1           𝑞        𝑞             𝑞        𝑞         𝑞
            𝑇𝑖,𝑗    = 𝑅1 (𝑇𝑖+1,𝑗 + 𝑇𝑖−1,𝑗 ) + 𝑅2 (𝑇𝑖,𝑗+1 + 𝑇𝑖,𝑗−1 ) + 𝑇𝑖,𝑗 (1 − 2𝑅1 − 2𝑅2 )



       Estas ecuaciones diferenciales requieren condiciones iniciales y de borde. Como
condición inicial en t=0 se toma la temperatura la de inyección. Luego se definen los nodos
del contorno en contacto con el molde, es decir sin contar el punto de entrada del polímero
fundido.
       A medida que pase el tiempo, el polímero se irá enfriando dentro del molde.
       Como fue explicado anteriormente, el material sufre una contracción volumétrica en
el momento de la solidificación. Para poder calcular dicha contracción, se realizó el ajuste
de las curvas Volumen específico Vs Temperatura mediante mínimos cuadrados. Este
método resulta útil ya que minimiza el error que puede haber entre la aproximación y los
datos reales y devuelve un modelo matemático simplificado de lo que está ocurriendo.
        La temperatura de cristalización se obtuvo a partir de la Figura 1 con un valor de
Tc=160ºC. Además, a partir de dos conjuntos de puntos datos tomados del mismo gráfico
a P=40 Mpa se realizaron aproximaciones con mínimos cuadrados para las regiones de
T>T Cristalización, y de bajo volumen específico. Para la región de T>T Cristalización se
ajustó el comportamiento con un polinomio de grado=1 (con una varianza de 3.88E-7), con
la siguiente expresión:
                      Pn(x) = 0.000380702186*(X**1) + 0.774950826377
        Para el ajuste del comportamiento en la zona de bajo volumen específico se propuso
un polinomio de grado=3 (con una varianza de 2.619E-7), con la siguiente expresión:
   Pn(x)= 0.000000089386*(T**3) - 0.000009981435*(T**2) + 0.000405854335*(T**1)
                                           + 0.749650201845

---

<!-- Page 6 -->

Figura 2. Esquema pieza cuadrada con punto de inyección en borde derecho.


       Por las dimensiones dadas en el programa se trata de una barra cuadrada de 10
metros de largo y 10 centímetros de lado.



   •    Resultados
   Como variables de procesamiento iniciales se adoptaron los siguientes valores:

        ❏ Ti=503 ºK (Temperatura del fundido)

        ❏ Tm=323 ºK (Temperatura del molde)

        ❏ Longitud X: 0,1 m

        ❏ Longitud Y: 0,1 m

        ❏ Longitud Z: 10 m

        ❏ Volumen de la pieza: 0,1 m3

    Obteniéndose los siguientes resultados:

        - Las iteraciones temporales para el cierre del canal son :157

        - El volumen del rechupe es:0, 004775 m3

        - El volumen porcentual del rechupe en el volumen total de la pieza es: 4,77%

---

<!-- Page 7 -->

Figura 3. Distribución de temperaturas en la pieza



•   Variación T del molde




           Figura 4. Volumen de rechupe porcentual vs T del molde

---

<!-- Page 8 -->

En primer lugar, se analizó cómo se modificó el volumen del rechupe, manteniendo la
temperatura de inyección con respecto a la corrida inicial, pero modificando la temperatura
del molde. Esto modifica la velocidad de extracción de calor, ya que si el molde se encuentra
frío será mayor la velocidad de extracción y lo opuesto si el molde está a una mayor
temperatura. Este efecto compite con el hecho de que, al aumentar la temperatura del
molde, el tiempo para el cual ocurre el cierre del canal aumenta, por lo tanto, la etapa de
compactación y la cantidad de material sobre-inyectado son mayores. Los resultados se
pueden observar en la siguiente tabla:




       Figura 5. Tiempo de cierre del canal de inyección vs Temperatura del molde
       En este gráfico se observa el aumento progresivo del tiempo de cierre del canal de
inyección tras aumentar la temperatura del molde. Este comportamiento se puede asociar
al hecho de que, al estar el molde a una mayor temperatura, el polímero también
permanecerá a una alta temperatura por más tiempo antes de solidificar, por lo que es
coherente que el punto de inyección también se demore en ese proceso.

---

<!-- Page 9 -->

•   Análisis cambio de T de inyección del polímero
   En esta etapa se varió la temperatura de inyección del polipropileno, manteniendo la
geometría y la temperatura del molde con respecto al caso inicial. Se tuvo en cuenta que la
temperatura a la cual el polipropileno se degrada es de aproximadamente 287°C=560K y la
temperatura de cristalización es de 160°C aprox.




              Figura 6. Temperatura de inyección vs Tiempo de cierre de canal

---

<!-- Page 10 -->

Figura 7. Temperatura de inyección Vs. Volumen Porcentual de Rechupe


   Los resultados muestran que, al aumentar la temperatura de inyección del polímero,
aumenta el volumen de rechupe y el tiempo para cierre del canal. En este caso, el aumento
progresivo en el tiempo se debe a que, al aumentar la temperatura, el gradiente de
temperatura se va incrementando, y el polímero tardará más en enfriarse.
    Por otro lado, el volumen de rechupe aumenta ya que, al aumentar la temperatura, el
polímero fundido en la zona del defecto tiene una alta temperatura, y por ende un alto
volumen específico, por lo que la contracción volumétrica es mayor. Considerando que el
volumen de rechupe se calcula como la diferencia entre el volumen del fundido (volumen
específico*masa) y el volumen del sólido a Temperatura ambiente, a mayor volumen del
fundido, es decir a mayor temperatura de inyección, más grande es el tamaño del rechupe.



   •   Análisis cambio en cantidad y disposición puntos de inyección


   En el caso de tener un mayor ancho en el canal de inyección lo que ocurre es que el
canal tarda más tiempo en solidificar (manteniendo el resto de las variables sin modificar),
por lo que continúa inyectando material. El resultado final es un enfriamiento más
homogéneo y menor contenido de líquido en el centro de la pieza al momento del cierre del
canal. Esto lleva a un volumen menor de rechupe.

---

<!-- Page 11 -->

Esto se observa en la siguiente tabla:




                         Figura 8. Única entrada de Inyección

---

<!-- Page 12 -->

Figura 9. Única entrada de Inyección Doble de Ancho




       Figura 10. Doble entrada de Inyección

---

<!-- Page 13 -->

Figura 11. Cuatro entradas de Inyección


    Por otro lado, nos encontramos con una de las limitaciones de nuestro método. Cómo
arrancamos con el molde lleno de fundido en el instante 1, no tiene sentido analizar más de
un punto de inyección, ya que esto serviría por ejemplo para disminuir el t de llenado y de
esta manera evitar llenado incompleto y también disminuir el volumen de rechupe.

   •   Conclusiones
    Se logró calcular el volumen de rechupe de la pieza, tanto en condiciones iniciales,
como al modificar las diferentes variables de procesamiento, tal como temperatura de
inyección, temperatura del molde e incluso la forma de la pieza. Y en base a estos
resultados, es posible conocer la condición ideal para la pieza en cuestión.
   Al analizar el defecto, debería tenerse en cuenta factores económicos, ya que por
ejemplo refrigerar el molde puede no ser rentable. Lo mismo ocurre con el nivel de tolerancia
del volumen de rechupe. Entonces, las condiciones de procesamiento son siempre
dependiendo de la pieza, la aplicación de la misma y las propiedades mecánicas o estéticas
que sean necesarias.
    Se pudo diseñar un programa que permitió modificar las variables de proceso, de forma
clara y sencilla. Además, se logró una buena aproximación de la parte superior de la curva
teórica de volumen específico vs temperatura, utilizando mínimos cuadrados.

---

<!-- Page 14 -->

BIBLIOGRAFÍA
https://pure.tue.nl/ws/files/2094968/200512425.pdf

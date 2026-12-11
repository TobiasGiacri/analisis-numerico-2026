<!-- Source: TP Final Analisis Numerico (1) (1).pdf -->

<!-- Page 1 -->

Universidad Nacional de Mar del Plata
                                Facultad de Ingeniería
                          Análisis Numérico para Ingeniería

           Cálculo de Rechupes en Piezas Inyectadas


Integrantes:

Biscay, Federico Javier
De Santo, Mateo
Hernandez, Julieta
Ochoa Veliz, Lucia Camila

N° de Grupo: 7

Docente a cargo:
Sanchez Fellay, Lucas

Fecha: 2/12/2024

---

<!-- Page 2 -->

Introducción

Los rechupes son marcas superficiales en        forma de huecos o hundimientos, que se
presentan en la pieza de inyección de plástico y son causados en la última fase o etapa del
proceso de inyección, durante el proceso de enfriamiento. Se presentan generalmente en
las áreas más gruesas de la pieza, debido a que estas se enfrían a un ritmo más lento que
las demás, lo que produce un mayor porcentaje de la contracción en esa área local.
Después que el material en el exterior se ha enfriado y solidificado, el material del interior
empieza a enfriar y su contracción tira de la superficie hacia adentro, causando una
depresión superficial.


Los rechupes también se producen cuando el diseño de la pieza no está optimizado.
Algunos de los lineamientos clave para evitar la aparición de los rechupes pueden ser: tratar
de mantener un grosor uniforme, utilizar transiciones graduales entre zonas gruesas y
delgadas, o reducir las zonas más gruesas de la pieza.


A su vez, cuando se utilizan parámetros de inyección inadecuados también se pueden
presentar rechupes en la superficie del producto. Algunos de estos          parámetros son:
temperatura del molde, tiempo de enfriamiento, tiempo de retención, presión de inyección y
presión de sostenimiento.


Algunas otras razones por las que se pueden presentar rechupes en la inyección de
plásticos son: transferencia de calor inadecuada, problemas en el sistema de enfriamiento,
la presencia de esfuerzos residuales o porque la cavidad del molde no se llena
completamente durante la inyección.


Elección del polímero:


La elección del polipropileno isotáctico (homopolímero) como material para el análisis de
rechupes se justifica por varias razones técnicas y prácticas. Este polímero es ampliamente
utilizado en la industria de inyección debido a su bajo costo, versatilidad y facilidad de
procesamiento, lo que lo convierte en un material representativo para estudiar fenómenos
como los rechupes. Sus propiedades térmicas, como una temperatura de fusión moderada
(160-170 °C), baja conductividad térmica y cristalización exotérmica, lo hacen ideal para
modelar el enfriamiento y la generación de calor durante el proceso de solidificación.
Además, su estructura isotáctica favorece la cristalización, permitiendo aplicar el modelo
seleccionado para describir con precisión su comportamiento térmico. Asimismo, su

---

<!-- Page 3 -->

contracción   volumétrica   durante     el   enfriamiento   lo   hace propenso a rechupes,
especialmente en zonas gruesas, proporcionando un caso de estudio relevante. Esta
combinación de características prácticas, térmicas y mecánicas refuerzan su selección
como material adecuado para este tipo de análisis.


Características del material:


   -​   Calor específico (cp): 1675 [J/KgK]​
   -​   Conductividad térmica (K): 0.15 [W/m.K]​ ​         ​
   -​   Densidad en estado de fundido (líquido): 895 [kg/m3]​        ​
   -​   Densidad en estado sólido (sólido): 946 [kg/m3]​   ​
   -​   Calor latente (H): 207000 [J/kg]
   -​   Temperatura de cristalización: 180 grados centígrados ​


Geometría de la pieza


En este caso la pieza elegida es de sección rectangular.


Problema


Para poder resolver este problema hay que conocer dos cosas fundamentales:


   -​   Distribución de temperaturas.
   -​   Funcionalidad del volumen con la temperatura


Distribución de temperaturas


Esta está gobernada por la ecuación de calor en 3 dimensiones con generación de calor:




Donde k,p y cp son constantes del material, siendo k la conductividad térmica, p la densidad
y c el calor específico.


La cual es una ecuación diferencial de derivadas parciales parabólica.

---

<!-- Page 4 -->

Entonces los métodos para resolverla pueden ser:


Método explícito: Este utiliza solamente los valores actuales para calcular el valor futuro.




Método implícito: Para calcular el valor futuro utiliza tanto los valores del tiempo actual como
los valores del tiempo futuro, entonces debe resolverse un sistema de ecuaciones lineales
en este método.




Elección del método:


Para la eleccion del metodo nos basamos en las ventajas y desventajas de cada uno:


                                           Explícito                       Implícito

           Ventajas              Fácil implementación.           Siempre es estable
                                 Bajo costo computacional.
                                 No necesita resolver un
                                 sistema de ecuaciones
                                 lineales.

         Desventajas             Es inestable para valores       Necesita resolver un
                                 grandes de r.                   sistema de ecuaciones
                                                                 lineales en cada paso.
                                                                 Gran cantidad de cálculos.
                                                                 Complejidad para
                                                                 implementación.


Por lo tanto, en base a lo explicado anteriormente, nos decidimos por utilizar el método
explícito ya que el problema de la inestabilidad se puede resolver, pero en cambio el costo
computacional del método implícito no se puede evitar, y más teniendo en consideración
que será una matriz tridimensional la que deberá resolver.

---

<!-- Page 5 -->

Para resolver el problema de la inestabilidad se debe ajustar el paso del tiempo para valores
chicos. Este se maneja asegurando que los factores rx y ry relacionados con el tamaño
del paso temporal y la malla espacial, cumplan con la condición rx + ry < 0.25. Esto
garantiza que el método sea estable y convergente, proporcionando resultados confiables.


                    𝐾. 𝑑𝑡                                          𝐾. 𝑑𝑡
        𝑟𝑥 =        2         (ec. 1)                    𝑟𝑦 =      2         (ec. 2)
                  𝑑𝑥 .𝑝. 𝐶𝑝                                      𝑑𝑦 .𝑝. 𝐶𝑝



En este caso la opción que se decidió para resolver el problema de la inestabilidad fue
asumir valor de rx y ry que aseguren la estabilidad, y en base a ellos calcular el paso
temporal.


Los valores asumidos fueron: rx=0.1 y ry=0.1


Con estos valores se puede calcular el paso temporal que va a asegurar la estabilidad del
método usando las ecuaciones 1 y 2. Un procedimiento para hacer esto podría ser elegir el
mínimo valor obtenido, calculando un deltat con rx y deltaX y otro con ry y deltaY, pero como
en nuestro caso rx=ry y deltaX=deltaY, estos valores serán iguales.


Resultando así un 𝑑𝑡 = 0. 99941673678537513 𝑠𝑒𝑔𝑢𝑛𝑑𝑜𝑠


Implementacion del metodo


Para esto lo primero que se hizo fue simplificar el problema a 2 dimensiones debido a que
se asumio un espesor despreciable en comparación con el largo y alto de la placa, esto
hace que el flujo de calor en la dirección Z sea prácticamente nulo y no se justifique agregar
más cálculos computacionales en una tercera dimensión para algo que no va a afectar.
Entonces queda la siguiente ecuación a discretizar.


                                    2         2
                                    ∂𝑇        ∂𝑇                  ∂𝑇
                               𝑘(       2 +       2   ) = 𝐶𝑝. 𝑝. ∂𝑡 (ec. 3)
                                    ∂𝑋        ∂𝑌




Discretización:

Este proceso consiste en transformar una ecuación diferencial en una ecuación de
diferencias la cual puede ser resuelta numéricamente. Para esto se utiliza el método de las

---

<!-- Page 6 -->

diferencias finitas, el cual consiste en subdividir una grilla en nodos para plantear las
ecuaciones de diferencias en cada nodo.




Luego utilizando la serie de Taylor se discretiza las derivadas parciales, en las cuales se
utilizan los valores de temperatura para el tiempo presente, tanto del nodo presente como
del anterior y posterior, en este caso al estar en dos dimensiones se hace tanto para X
como para Y


                               2
                              ∂𝑇          𝑇(𝑥𝑖−1, 𝑡𝑞) − 2𝑇(𝑥𝑖 , 𝑡𝑞 ) + 𝑇(𝑥𝑖+1, 𝑡𝑞)
                                    2 =                           2                  (ec. 4)
                              ∂𝑋                            ∆𝑋



                                2
                               ∂𝑇         𝑇(𝑥𝑗−1, 𝑡𝑞) − 2𝑇(𝑥𝑗 , 𝑡𝑞 ) + 𝑇(𝑥𝑗+1, 𝑡𝑞)
                                    2 =                           2                  (ec. 5)
                               ∂𝑌                            ∆𝑌



                                                            𝑞+1       𝑞
                                              ∂𝑇          𝑇𝑖,𝑗 −𝑇𝑖,𝑗
                                              ∂𝑡
                                                     =          ∆𝑇
                                                                          (ec. 6)




                                                                                                                  𝑞+1
Reemplazando las ecuaciones 4, 5 y 6 en la ecuación 3 y se despeja el término 𝑇                                           , el
                                                                                                                  𝑖,𝑗
cual representa la temperatura del nodo presente en el instante de tiempo futuro:

 𝑞+1       𝐾. 𝑑𝑡       𝑞       𝑞                𝐾. 𝑑𝑡       𝑞             𝑞          𝑞           𝐾. 𝑑𝑡            𝐾. 𝑑𝑡
𝑇𝑖,𝑗 =     2         (𝑇𝑖+1,𝑗 + 𝑇𝑖−1,𝑗) +         2        (𝑇𝑖,𝑗+1 + 𝑇𝑖,𝑗−1) + 𝑇𝑖,𝑗(1 − 2         2         −2     2         )
         𝑑𝑥 .𝑝. 𝐶𝑝                            𝑑𝑦 .𝑝. 𝐶𝑝                                        𝑑𝑥 .𝑝. 𝐶𝑝        𝑑𝑦 .𝑝. 𝐶𝑝
                                                          (ec. 7)


Se puede observar que depende tanto del nodo presente como de los nodos posteriores y
anteriores.

Reemplazando las ecuaciones 1 y 2 en la ecuación 7,resulta:

---

<!-- Page 7 -->

𝑞+1        𝑞       𝑞               𝑞            𝑞   𝑞
        𝑇𝑖,𝑗 = 𝑟𝑥(𝑇𝑖+1,𝑗 + 𝑇𝑖−1,𝑗) + 𝑟𝑦(𝑇𝑖,𝑗+1 + 𝑇𝑖,𝑗−1) + 𝑇𝑖,𝑗(1 − 2𝑟𝑥 − 2𝑟𝑦) (ec. 8)


Pero en esa ecuación no estamos considerando el calor generado en la cristalización, ya
que al solidificar el sólido libera calor latente y eso hará que el enfriamiento se reduzca.

  𝑞+1          𝑞        𝑞               𝑞                𝑞       𝑞          𝐺
                                                                                         𝑄
𝑇𝑖,𝑗 = 𝑟𝑥(𝑇𝑖+1,𝑗 + 𝑇𝑖−1,𝑗) + 𝑟𝑦(𝑇𝑖,𝑗+1 + 𝑇𝑖,𝑗−1) + 𝑇𝑖,𝑗(1 − 2𝑟𝑥 − 2𝑟𝑦) + 𝑝.𝐶𝑝

                                                (ec.9)


El calor generado se puede calcular como:

                                𝑄𝐺 = 𝐻 * 𝑑𝑥 * 𝑑𝑦 * 𝑧 * 𝑝𝑠ó𝑙𝑖𝑑𝑜


Desarrollo

Como primer paso definimos las variables y parámetros necesarios para el código:




Luego definimos las condiciones iniciales y de borde necesarias para resolver la ecuación
discretizada.

---

<!-- Page 8 -->

Las condiciones iniciales representan la distribución de temperatura al instante cero, en este
caso fueron definidas que todo está a temperatura de líquido ya que ese es nuestro instante
inicial, cuando el molde está lleno de líquido.
Además están las condiciones de borde, las cuales representan la distribución de
temperaturas en los extremos. En este caso se asume que toda la parte exterior se
encuentra a la temperatura del molde la cual asumimos constante, siendo este tipo de
condiciones las de Dirichlet.

A continuación se muestra la subrutina utilizada para cargar estas condiciones:




El cálculo de la temperatura en cada nodo se realiza iterativamente para cada paso de
tiempo, desde el valor inicial de la temperatura hasta que se alcance la condición de corte
seleccionada. Es decir, 𝑇(𝑞, 𝑖, 𝑗) va actualizando la temperatura en los diferentes puntos del
molde a medida que el tiempo avanza.

---

<!-- Page 9 -->

Obtención de la curva isobárica de Volumen Específico vs Temperatura

La otra parte del problema a resolver es la funcionalidad del volumen específico del material
con la temperatura, ya que el mismo cambia conforme se reduce la temperatura, siendo
mayor en el estado fundido y menor cuando el material se solidifica. La relación entre el
volumen específico 𝑣(𝑡) y la temperatura 𝑇 es crucial para modelar la contracción
volumétrica, ya que a medida que el material se enfría, el volumen disminuye, lo que puede
generar defectos como el rechupado.

Para esto como primer paso buscamos en bibliografías curvas que representen esa
variación para poder aproximar la función.




En nuestro caso utilizamos la curva de 200 bar roja.

Como se puede observar en el gráfico, la función antes y después del punto de
cristalización es muy diferente, por lo que aproximar ambas secciones con un mismo
polinomio, no sería lo ideal. Lo mejor sería obtener dos conjuntos de datos que describen
ambos comportamientos.

Luego hubo que decidir el método a utilizar, en este caso como lo que buscábamos era una
aproximación ya que los puntos utilizados fueron definidos por nosotros y los mismos tienen
un error asociado al ser definidos ‘a ojo’ el método elegido fue el de mínimos cuadrados, ya
que este no trata de pasar forzosamente por los puntos dato (puede no pasar por ellos), si
no que busca minimizar la diferencia entre los valores dato y los estimados.

Este método obtiene los coeficientes del polinomio, tomando como criterio de aproximación
que la diferencia entre los valores de la función y del polinomio evaluado en los puntos dato
debe ser mínima. El grado del polinomio es independiente de la cantidad de puntos, y para
elegir este se tiene en cuenta a la varianza, buscando que esta sea mínima. Sin embargo,
se debe tener en cuenta que el grado debe ser menor a la cantidad de puntos menos uno,
ya que en caso contrario se obtendría un polinomio interpolante.

Resultaron los siguientes polinomios, tomando como criterio de elección el error cuadrático
medio:

---

<!-- Page 10 -->

2                     3                       4
𝑃(𝑇) = 1. 15337 − 0. 0047645. 𝑇 + 0. 00009804. 𝑇           − 0. 00000076603. 𝑇   + 0. 000000002124 . 𝑇




𝑃(𝑇) = 1. 01432 + 0. 0011774 * 𝑇

Para calcular el volumen rechupado, la función utilizada fue la siguiente:

---

<!-- Page 12 -->

Análisis de los resultados

A partir de los parámetros establecidos, los valores obtenidos fueron los siguientes:

   -​   Temperatura del molde: 323.00 K
   -​   Temperatura del fundido: 510.00 K

   -​   rx: 0.10
   -​   ry: 0.10

   -​   Largo de la pieza en x es:    0.16 m
   -​   Largo de la pieza en y es:    0.16 m
   -​   Largo de la pieza en z es:    1.00 m

   -​   Tiempo de estudio de la pieza: 5000 s
   -​   Tiempo hasta cierre del canal: 1903 s

                                               3
   -​   Volumen de la pieza: 0.0256000 𝑚
                                               3
   -​   Volumen del rechupe: 0.0016804 𝑚

   -​   Volumen porcentual del rechupe: 6.5640320 %




             Distribución de temperaturas en el instante de cierre del canal de inyección

---

<!-- Page 13 -->

Luego, observamos que sucede al variar los parámetros utilizados, obteniendo los
siguientes resultados:


Tiempo de cierre vs. Temperatura de Inyección:




La relación resulta lógica, ya que mientras más alta sea la temperatura de inyección del
fluido, más tiempo tardará en cristalizar, lo que significa que el tiempo de cierre será más
largo también.

Volumen de rechupe porcentual vs. Temperatura de Inyección:

---

<!-- Page 14 -->

Se puede observar que a una mayor temperatura de inyección, se produce un mayor
rechupe. Esto podría deberse a que el material contenido en el molde luego de la
solidificación de la entrada, posea una mayor temperatura. Por lo que la diferencia de
volumen al enfriarse será mayor.


Conclusiones


El trabajo permitió modelar los rechupes en piezas inyectadas mediante un método explícito
para resolver la ecuación de calor, logrando una simulación precisa de la distribución de
temperaturas durante el enfriamiento. Se comprobó que una mayor temperatura de
inyección aumenta el tiempo de cierre del canal, debido al retraso en la cristalización del
material.

La contracción volumétrica del polímero, factor clave en la formación de rechupes, fue
modelada mediante el ajuste de curvas de volumen específico vs. temperatura utilizando
mínimos cuadrados, obteniendo un rechupe del 7%, acorde a las propiedades del material.

La simplificación a dos dimensiones optimizó los cálculos sin comprometer la precisión,
mostrando que el control de parámetros como la temperatura de inyección y las condiciones
del molde es esencial para minimizar defectos y mejorar la calidad del proceso de inyección.

Además, este trabajo práctico nos permitió aplicar conocimientos teóricos a un problema
real de ingeniería, logrando comprender de manera integral cómo los fenómenos térmicos y
mecánicos influyen en el proceso de fabricación de piezas inyectadas. La experiencia
adquirida refuerza nuestra capacidad para analizar, modelar y proponer soluciones en
contextos industriales reales.

---

<!-- Page 15 -->

Bibliografía

https://analyzing-testing.netzsch.com/es/polimeros-netzsch-com/productos-termoplasticos/p
p-polipropileno-isotactico

https://www3.fi.mdp.edu.ar/procesamiento1/material/Tadmor-Gogos.pdf

https://www.prodavant.com/blog/2018/12/28/como-solucionar-los-rechupes-en-la-inyeccion-de-pl
asticos/


https://moldblade.com/inyeccion-de-plastico-principales-defectos-en-las-piezas-inyectadas/


https://es.delta-engineering.be/pp

PVT Properties of Polymers for Injection Molding, Jian Wang School of Chemical
Engineering and Environment, Beijing Institute of Technology, China

<!-- Source: TRABAJO FINAL FINAL.docx -->

TRABAJO FINAL

Estudio de desplazamientos de un sistema de suspensión de automotor.

Abrahan Camila, Alejandro Olave Mikel, Arano Fátima Mariel, Ardiles Malena.

Análisis numérico para ingeniería

Facultad de Ingeniería, Universidad Nacional de Mar Del Plata.

1. INTRODUCCIÓN

La suspensión de un automotor es un conjunto de elementos que absorben las irregularidades del terreno por el que circula para aumentar la comodidad y el control del vehículo. El sistema de suspensión actúa entre el chasis y las ruedas que reciben de forma directa las irregularidades del terreno.

2. MODELADO DEL SISTEMA DE SUSPENSIÓN

Para facilitar el análisis del sistema utilizamos un modelo simplificado de un sistema de suspensión pasiva. El modelo sólo considera el desplazamiento vertical de una de las ruedas del automotor (modelo de un cuarto de auto). El modelo se muestra en la Figura 1, donde:

m1 es la masa no suspendida del sistema, asociada a cada rueda

m2 es la masa suspendida del sistema, correspondiente a un cuarto de auto

k1 es la constante de rigidez del neumático

k2 es la constante del resorte del sistema de suspensión

b es la constante de amortiguamiento del sistema de suspensión

y1 es la variación de la posición respecto a la posición inicial de la masa no suspendida del sistema

y2 es la variación de la posición respecto a la posición inicial de la masa correspondiente a un cuarto de auto

y0 es la variación de la altura del terreno

Figura 1. Modelo simplificado del sistema de suspensión de una de las ruedas del automotor.

Los elementos principales del modelo serán el elemento amortiguador, el resorte(o elemento elástico) y el neumático.

El amortiguador es el encargado de disipar la energía del movimiento vertical del neumático y la carrocería para mantener estas oscilaciones dentro de rangos aceptables.

Los elementos elásticos mantienen la altura de marcha. Cuando el vehículo se carga o se encuentra con una perturbación del terreno los elementos elásticos se comprimen absorbiendo la carga y permitiendo que la carrocería no sea perturbada(o sea perturbada más levemente) mientras los neumáticos y la suspensión sufren las irregularidades del camino.

El neumático, sólo para el análisis de la dinámica vertical del vehículo, puede considerarse como un resorte vertical.

Del estudio del sistema de oscilación de 2 grados de libertad podemos obtener las siguientes ecuaciones:

Energía Cinética del sistema:

Energía Potencial del sistema:

Fuerza del amortiguador en cada masa:

Definimos el Lagrangiano y luego lo derivamos respecto de cada coordenada obteniendo las dos ecuaciones diferenciales de orden dos que gobiernan nuestro sistema:

Sustituyendo cada derivada por una nueva variable en el sistema podemos transformar el sistema de dos ecuaciones diferenciales de orden dos en un sistema de cuatro ecuaciones diferenciales de primer orden.

Con el objetivo de simplificar la implementación de los métodos de resolución de este sistema, definimos dos vectores de cinco elementos numerados del 0 al 4.

variables =

t

y1

v1

y2

v2

variables(0)

variables(1)

variables(2)

variables(3)

variables(4)

derivadas =

1

derivadas(0)

derivadas(1)

derivadas(2)

derivadas(3)

derivadas(4)

3. ANÁLISIS DEL SISTEMA Y CONCLUSIONES

Los resultados del análisis del comportamiento del sistema de suspensión frente a distintas situaciones dependerán fuertemente de las constantes de los resortes y amortiguadores en el modelo simplificado.

Como punto de partida consideramos un vehículo GMC JIMMY modelo 1982, del cual pudimos hallar en bibliografía las constantes del modelo, las mismas se detallan en la Tabla 1.

Tabla 1. Características de vehículo GMC JIMMY

Masa no suspendida del sistema, asociada a cada rueda

20 kg

Masa suspendida del sistema, correspondiente a un cuarto de auto

500 k

Constante de rigidez del neumático

1207000 N/m

Constante del resorte del sistema de suspensión

39478 N/m

Constante de amortiguamiento del sistema de suspensión

3141,59 N s/m

3.1 ESCALON DE 0.15 m

Para comenzar con un análisis sencillo consideramos una situación en la cual podemos intuir a qué forma debería responder el desplazamiento de la masa suspendida del auto respecto del tiempo: analizamos los desplazamientos verticales del vehículo cuando sube un escalón de 0,15 m.

En principio utilizamos el Método Euler Simple con un paso h=0.1. La solución obtenida se muestra en la Figura 2.

Figura 2. Respuesta a escalón de 0.15 m según Euler Simple con h=0.1

El resultado no fue el esperado pero, considerando que la exactitud de la solución numérica aumenta a medida que el paso disminuye, suponemos que se debe a que el paso no es lo suficientemente chico y repetimos la resolución utilizando el Método Euler Simple pero ahora con un paso h=0.01. El resultado se muestra en la Figura 3.

Una vez más el resultado no es el esperado por lo que repetimos la resolución con un paso h=0.001. El gráfico de la Figura 4 muestra la respuesta de la masa suspendida.

El desplazamiento vertical se parece más al que intuimos que tendrá un automóvil al subir un escalón pero se observan discontinuidades en la velocidad vertical del automóvil para tiempos menores a 0.2 s.

Analizamos el resultado reduciendo el paso a h=0.0001. El resultado se muestra en la Figura 5.

El resultado mejora un poco pero aún se observan discontinuidades en la velocidad vertical del automóvil, ahora para tiempos menores a 0.1 s.

Reducir demasiado el paso multiplica errores de representación, por ello decidimos evaluar si pueden conseguirse mejoras utilizando otro de los métodos.

La Figura 6, 7 y 8 muestran los resultados obtenidos para los métodos Euler Mejorado, Runge Kutta y Runge Kutta Fehlberg respectivamente.

No observamos mejoras en los resultados al cambiar de método manteniendo el paso h=0.0001.

Comprobamos que la exactitud de los métodos numéricos de resolución de ecuaciones diferenciales depende fuertemente del paso h elegido.

Lo ideal sería resolver el sistema ajustando el paso automáticamente en cada iteración.

3.2. Variación de masas y constantes del sistema

El  análisis previo de la influencia del paso y el método en la resolución de nuestro sistema de ecuaciones no nos resultó muy revelador.

A continuación adoptaremos Runge Kutta Fehlberg con un paso h=0.001 como método de resolución para analizar el comportamiento del sistema frente a distintas variaciones.

Elegimos este método porque sabemos que el orden de los errores (tanto del error local como del error global) representa una importante mejora respecto de los métodos de segundo orden.

Con el objetivo de comparar la influencia de la variación de los distintos parámetros que iremos modificando, graficamos los resultados del caso de referencia detallado en la sección anterior en la Figura 9 y 10.

3.2.1 Aumento de constante de amortiguamiento del sistema de suspensión

Al aumentar C esperamos que exista menor movimiento relativo entre el vehículo y el neumático: que se disipe mayor cantidad de energía.

Resolvimos el problema aumentando el valor de la constante de amortiguamiento del sistema de suspensión de 3141,59 N s/m a 7147.59 N s/m.

Los resultados se observan en la Figura 11 y Figura 12.

No notamos fuete cambios en los desplazamientos y velocidades del sistema.

Es notoria una discontinuidad de la función velocidad del neumático para tiempos bajos. En este intervalo es necesario resolver el problema con menores valores de h.

3.2.2. Aumento de rigidez del neumático

Al aumentar la rigidez del neumático, éste se deformara menos y trasladará mayores perturbaciones del terreno al vehículo.

Resolvimos el problema aumentando el valor de rigidez del neumático de 1207000 N/m a 12070000 N/m.

Los resultados se observan en la Figura 13 y Figura 14.

Comparando la Figura 14 y la Figura 10 no se observan importantes diferencias en los desplazamientos del neumático y el vehículo.

3.2.3. Disminución de rigidez del sistema de suspensión

Al igual que en el caso analizado en la Seccion 3.2.2, al aumentar la rigidez del sistema de suspensión esperamos que se trasladen mayores perturbaciones del terreno al vehículo.

Resolvimos nuevamente el problema disminuyendo la rigidez del sistema de suspensión de 39478 N/m a 19739 N/m.

La solución se encuentra graficada en la Figura 15 y Figura 16 y no muestra demasiada influencia. Las variaciones son más suaves de lo que esperábamos para una disminución del 50 % de la rigidez.

3.2.4. Aumento de masa de la carrocería

Para analizar que sucede al aumentar la masa del vehículo resolvimos nuevamente el problema aumentando la masa suspendida de un cuarto de auto de 500 kg a 800 kg.

En la Figura 17 y Figura 18 se grafican los resultados.

Al aumentar la masa suspendida observamos que la velocidad de oscilación del vehículo disminuye más rápidamente.

Figura 3. Respuesta a escalón de 0.15 m según Euler Simple con h=0.01

Figura 4. Respuesta a escalón de 0.15 m según Euler Simple con h=0.001

Figura 5. Respuesta a escalon de 0.15 m según Euler Simple con h=0.0001

Figura 6. Respuesta a escalon de 0.15 m según Euler Modificado con h=0.0001

Figura 7. Respuesta a escalón de 0.15 m según RK4 con h=0.0001

Figura 8. Respuesta a escalón de 0.15 m según RK6 con h=0.0001

Figura 9. Respuesta de masa suspendida a escalón de 0.15 m según RK6

Figura 10. Respuesta de masa no suspendida a escalón de 0.15 m según RK6

Figura 11. Respuesta de masa suspendida a escalón de 0.15 m según RK6 con aumento de constante de amortiguamiento.

Figura 12. Respuesta de masa no suspendida a escalón de 0.15 m según RK6 con aumento de constante de amortiguamiento.

Figura 13. Respuesta de masa suspendida a escalón de 0.15 m según RK6 con aumento de rigidez del neumático.

Figura 14. Respuesta de masa no suspendida a escalón de 0.15 m según RK6 con aumento de rigidez del neumático.

Figura 15. Respuesta de masa suspendida a escalón de 0.15 m según RK6 con disminución de rigidez del sistema de suspensión

Figura 16. Respuesta de masa no suspendida a escalón de 0.15 m según RK6 con disminución de rigidez del sistema de suspensión

Figura 17. Respuesta de masa suspendida a escalón de 0.15 m según RK6 con aumento de masa de la carrocería

Figura 18. Respuesta de masa no suspendida a escalón de 0.15 m según RK6 con aumento de masa de la carrocería.

4. BIBLIOGRAFÍA

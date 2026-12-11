<!-- Source: TP Final (2).docx -->

Facultad de Ingeniería – UNMDP	  Análisis MatemáticoTrabajo Práctico Grupal Final

Facultad de Ingeniería – UNMDP

Análisis Matemático

Trabajo Práctico Grupal Final

AUTORES:

Ardiles, Malena                  Mat. 15061

Alejandro Olave, Mikel     Mat.14209

Abrahan, Camila                Mat.12076

Mariel, Fátima                   Mat.9116

ENUNCIADO:

Estudio de esfuerzos/desplazamientos de un sistema de suspensión de un automotor genérico frente a distintas entradas como fuerzas distribuidas como la gravedad, o aceleración, puntuales, impulsivas, y desplazamientos independientes como el seguimiento del relieve.

1. OBJETIVOS:

El estudio del comportamiento de un automotor cambiando sus momentos de inercia, centro de gravedad, masa, constates de resortes y amortiguadores, para tratar de enfrentarlo a distintas situaciones y calificarlos en cuanto a estabilidad/seguridad.

2. SOLUCIÓN ANALÍTICA

Para facilitar el análisis del sistema utilizamos un modelo simplificado de un sistema de suspensión pasiva. El modelo sólo considera el desplazamiento vertical de una de las ruedas del automotor (modelo de un cuarto de auto). El modelo se muestra en la Figura 1, donde:

: Masa no suspendida del sistema, asociada a cada rueda.

: Masa suspendida del sistema, correspondiente a un cuarto de auto.

yxFigura 1. Modelo simplificado del sistema de suspensión de una de las ruedas del automotor : Posición de la masa 1.

y

x

Figura 1. Modelo simplificado del sistema de suspensión de una de las ruedas del automotor

: Posición de la masa 2.

: Variación de la posición en el suelo.

: Velocidad de la masa 1.

: Velocidad de la masa 2.

: Aceleración de la masa 1.

: Aceleración de la masa 2.

: Constante de rigidez del neumático.

: Constante del resorte del sistema de suspensión.

b: es la constante de amortiguamiento del sistema de suspensión

Los elementos principales del modelo serán el elemento amortiguador, el resorte (o elemento elástico) y el neumático.

El amortiguador es el encargado de disipar la energía del movimiento vertical del neumático y la carrocería para apaciguar estas oscilaciones y que estas decrezcan con el tiempo.

Los elementos elásticos mantienen la altura de marcha. Cuando el vehículo se carga o se encuentra con una perturbación del terreno los elementos elásticos se comprimen absorbiendo la carga y permitiendo que la carrocería no sea perturbada, o sea perturbada más levemente, mientras los neumáticos y la suspensión sufren las irregularidades del camino.

El neumático, sólo para el análisis de la dinámica vertical del vehículo, puede simplificarse como un resorte vertical.

Del estudio del sistema de oscilación de 2 grados de libertad podemos obtener las siguientes ecuaciones:

Energía Cinética del sistema:

Energía Potencial del sistema:

Fuerza del amortiguador en cada masa:

Definimos el Lagrangiano y luego lo derivamos respecto de cada coordenada generalizadas para llegar a las ecuaciones diferenciales que gobiernan nuestro sistema:

;

;

Sustituyendo cada derivada por una nueva variable en el sistema podemos transformar el sistema de dos ecuaciones diferenciales de orden dos en un sistema de cuatro ecuaciones diferenciales de primer orden.

Con el objetivo de simplificar la implementación de los métodos de resolución de este sistema, definimos dos vectores de cinco elementos numerados del 0 al 4.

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

3.1 Escalón de 0.15 m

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

3.1.2. Variación de masas y constantes del sistema

El  análisis previo de la influencia del paso y el método en la resolución de nuestro sistema de ecuaciones no nos resultó muy revelador.

A continuación adoptaremos el método Runge Kutta Fehlberg con un paso h=0.001 como método de resolución para analizar el comportamiento del sistema frente a distintas variaciones.

Elegimos este método porque sabemos que el orden de los errores (tanto del error local como del error global) representa una importante mejora respecto de los métodos de segundo orden.

Con el objetivo de comparar la influencia de la variación de los distintos parámetros que iremos modificando, graficamos los resultados del caso de referencia detallado en la sección anterior en la Figura 9 y 10.

3.2.1 Aumento de constante de amortiguamiento del sistema de suspensión

La fuerza en el amortiguador se opone a la velocidad relativa en sus extremos.

Al aumentar C esperamos que exista una mayor disipación de energía, mayores frecuencias y menores amplitudes en las oscilaciones.

Resolvimos el problema aumentando el valor de la constante de amortiguamiento del sistema de suspensión de 3141,59 N s/m a 7147.59 N s/m.

Los resultados se observan en la Figura 11 y Figura 12. Coinciden con los esperados.

3.2.2. Aumento de rigidez del neumático

Al aumentar la rigidez del neumático, éste se deformara menos y trasladará mayores perturbaciones del terreno al vehículo.

Resolvimos el problema aumentando el valor de rigidez del neumático de 1207000 N/m a 12070000 N/m.

Los resultados se observan en la Figura 13 y Figura 14.

Comparando la Figura 14 y la Figura 10 se observan importantes diferencias importantes en la oscilación del neumático.

3.2.3. Disminución de rigidez del sistema de suspensión

Al disminuir la rigidez del sistema de suspensión deformara más y trasladará menores perturbaciones del terreno al vehículo.

Resolvimos nuevamente el problema disminuyendo la rigidez del sistema de suspensión de 39478 N/m a 19739 N/m.

La solución se encuentra graficada en la Figura 15 y Figura 16

3.2.4. Aumento de masa de la carrocería

Para analizar qué sucede al aumentar la masa del vehículo resolvimos nuevamente el problema aumentando la masa suspendida de un cuarto de auto de 500 kg a 800 kg.

En la Figura 17 y Figura 18 se grafican los resultados. No hay cambios significativos. La velocidad del automóvil con mayor masa tiene una amplitud mayor que el standard.

Figura 3. Respuesta a escalón de 0.15 m según Euler Simple con h=0.01

Figura 4. Respuesta a escalón de 0.15 m según Euler Simple con h=0.001

Figura 5. Respuesta a escalon de 0.15 m según Euler Simple con h=0.0001

Figura 6. Respuesta a escalon de 0.15 m según Euler Modificado con h=0.0001

Figura 7. Respuesta a escalón de 0.15 m según RK4 con h=0.0001

Figura 8. Respuesta a escalón de 0.15 m según RK6 con h=0.0001

Figura 9. Respuesta de masa suspendida a escalón de 0.15 m según RK6

Figura 10. Respuesta de masa no suspendida a escalón de 0.15 m según RK6

Figura 11. Respuesta de masa suspendida a escalón de 0.15 m según RK6 con aumento de la constante de amortiguamiento.

Figura 12. Respuesta de masa no suspendida a escalón de 0.15 m según RK6 con aumento de la constante de amortiguamiento.

Figura 13. Respuesta de masa suspendida a escalón de 0.15 m según RK6 con aumento de rigidez del neumático.

Figura 14. Respuesta de masa no suspendida a escalón de 0.15 m según RK6 con aumento de rigidez del neumático.

Figura 15. Respuesta de masa suspendida a escalón de 0.15 m según RK6 con disminución de rigidez del sistema de suspensión

Figura 16. Respuesta de masa no suspendida a escalón de 0.15 m según RK6 con disminución de rigidez del sistema de suspensión

Figura 17. Respuesta de masa suspendida a escalón de 0.15 m según RK6 con aumento de masa de la carrocería

Figura 18. Respuesta de masa no suspendida a escalón de 0.15 m según RK6 con aumento de masa de la carrocería.

4. OBSERVACIONES POST EXPOSICIÓN

Para este trabajo fue utilizado un escalón de 15 cm y fue analizado en un lapso de tiempo muy corto. Una recomendación por parte de la cátedra fue que ese escalón pasara a ser un reductor de velocidad, haciendo que el automóvil suba y baje del mismo, analizando el comportamiento del vehículo en un lapso de tiempo más grande. Para poder hacer esto en el programa, en un instante pequeño a la variable y0 se le asigna un valor y luego de ese instante se le vuelve al valor de y0 inicial que tendría que ser 0. El gráfico de nuestro vehículo standard por el método de Runge Kutta Fehlberg quedaría de la siguiente manera:

Se observa que se produce una perturbación cuando pasa por el reductor de velocidad, tanto cuando sube, como cuando baja y luego se estabiliza.

5. BIBLIOGRAFÍA

Izquierdo,Francisco Aparicio; Vera Alvares, Carlos; Díaz López, Vicente / Teoría de los vehículos automóviles / Universidad Politécnica de Madrid/ Madrid 2001

Herting,R.R. “Mecánica Teórica”

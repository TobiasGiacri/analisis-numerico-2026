<!-- Source: Informe TP Final.docx -->

Análisis Numérico para Ingeniería

Trabajo Final: Esterificación de Fischer

Integrantes:

Ballester, Ivan Ezequiel

Barbero, Guadalupe

Hernández, María Cecilia

Profesor: Lizarralde, Francisco

Fecha de entrega: 15/07/2020

Marco Teórico:

El problema se trata de una reacción de obtención de un éster: Etanoato de Etilo.

El acetato de etilo, también nombrado por la IUPAC como etanoato de etilo, es un éster de fórmula CH3-COO-CH2-CH3. La forma común de sintetizar este es mediante la esterificación de Fischer, este proceso permite convertir a los ácidos carboxílicos en presencia de alcohol en ésteres y agua mediante una reacción de sustitución catalizada por un ácido.

A nivel industrial este tipo de procesos son muy útiles ya que permiten sintetizar sustancias como el acetato de etilo que es utilizado en la producción de tintas, esencias artificiales de fruta y como reactivo para la manufactura de pigmentos

La reacción entre un ácido carboxílico y un alcohol para formar un éster más agua se conoce con el nombre de “reacción de esterificación de Fischer”. Como catalizador se emplea un ácido mineral, generalmente ácido sulfúrico o clorhídrico.

RCOOH + R'OH ↔ RCOOR' + H2O

Cuando se alcanza el equilibrio en una reacción reversible a temperatura constante, la constante de equilibrio K se calcula como el producto de las actividades de las sustancias formadas elevadas a sus correspondientes coeficientes estequiométricos, dividido por el producto de las actividades de los compuestos de partida, elevados a sus correspondientes coeficientes estequiométricos.

En la mayoría de las reacciones de esterificación de Fischer, K tiene un valor aproximadamente igual a 4. Así, si se emplean concentraciones iguales de alcohol y de ácido, el rendimiento del éster, en las condiciones de equilibrio, es aproximadamente del 67%. Este rendimiento se puede mejorar empleando un exceso de uno de los reactivos o eliminando el agua a medida que se va formando.

El mecanismo en la esterificación de Fischer es el típico de adición-eliminación activado por la protonación inicial del grupo C=O.

La Esterificación de Fischer se puede expresar de la siguiente manera:

CH3COOH + C2H5OH ↔ CH3COOC2H5 + H2O

(H)             (OH)              (E)               (W)

donde las referencias se corresponden de la forma:

H: ácido carboxílico, en este caso ácido acético

OH: alcohol, en este caso etanol

E: éster, en este caso etanoato de etilo

W: agua

La cinética de la reacción reversible se expresa mediante las siguientes ecuaciones de

velocidad:

Velocidad directa: r= kd.[H].[OH] kd=0,000476 L/mol*min

Velocidad inversa: r= ki[E][W] ki=0,000163 L/mol*min

En este trabajo se calculará las concentraciones finales de cada uno de los reactivos y productos con un balance, a partir de las condiciones iniciales dadas en el problema y sabiendo que se trata de una reacción reversible. Se utilizará el programa Gnuplot para graficar los resultados obtenidos y se comparara los resultados proporcionados por cada método. Utilizando valores experimentales obtenidos de un ensayo, se graficará nuevamente las concentraciones en función del tiempo. Luego se obtendrá una aproximación a la función de cada concentración en función del tiempo utilizando un método de aproximación de funciones y será posible comparar los resultados de la experiencia con los resultados logrados a partir de distintos métodos numéricos.

La ventaja de resolver el problema numéricamente y en un software de programación, frente a una resolución analítica, es la simplificación matemática al momento de la resolución de las ecuaciones diferenciales involucradas y el tiempo de resolución.

Métodos a utilizar:

Los métodos a utilizar serán, primero para el cálculo de concentraciones de los reactivos y productos, los distintos métodos de resolución de EDO-PVI vistos en la cursada con el fin de observar y comparar los distintos resultados y seleccionar así, el más adecuado, teniendo en cuenta el gasto computacional de cada método en sí y la complejidad de su programación. Luego se aproximará una función, a partir de puntos obtenidos experimentalmente, utilizando el método de aproximación polinómica de Mínimos Cuadrados, ya que en este caso el criterio de aproximación es la mayor reducción posible de la diferencia entre cada punto experimental y cada punto proporcionado por la curva aproximada.

Planteo analítico del problema:

Un reactor de agitado discontinuo (batch) se carga con una solución con las siguientes concentraciones iniciales de reactivos:

[H] = 4 mol/L; [OH] = 10.8 mol/L; [W] = 18 mol/L; [E] =0 mol/L.

Se debe realizar un balance de masa, cuya fórmula general es:

{Entrada}-{Salida}+{Generación}-{Consumo}={Acumulación}

En el caso de los reactores Batch, al no haber flujo de entrada y salida, los primeros dos términos son nulos, resultando:

{Generación}-{Consumo}={Acumulación}

El término de generación para los reactivos es el producto de la velocidad de la reacción inversa por el volumen del reactor. En cambio, para los productos es el producto de la velocidad de la reacción directa por el volumen del reactor.

El término de consumo para los reactivos es el producto de la velocidad de la reacción directa por el volumen del reactor. En cambio, para los productos es el producto de la velocidad de la reacción inversa por el volumen del reactor.

El término de acumulación es el producto entre la derivada de la concentración del reactivo o producto en cuestión respecto del tiempo por el volumen del reactor.

De esta manera, al estar el volumen en todos los términos, se puede simplificar, por lo que no influye en el desarrollo de la reacción.

Los balances planteados para todos los compuestos son:

Para el ácido acético (reactivo H): ki*[E]*[W]-kd*[H]*[OH]=d[H]/dt

Para el alcohol etílico (reactivo OH): ki*[E]*[W]-kd*[H]*[OH]=d[OH]/dt

Para el etanoato de etilo (producto E): kd*[H]*[OH]-ki*[E]*[W]=d[E]/dt

Para el agua (producto W): kd*[H]*[OH]-ki*[E]*[W]=d[W]/dt

Resolución de EDO-PVI:

Una vez planteados los balances de masa, se decide resolver este sistema mediante los distintos métodos de resolución de EDO-PVI aprendidos en el curso de Análisis Numérico para Ingeniería, comparándolos entre sí. Para ello, se plantean los vectores V y V prima que se utilizarán en todos los programas.

V:

t

[H]

[OH]

[E]

[W]

V PRIMA:

1

d[H]/dt

d[OH]/dt

d[E]/dt

d[W]/dt

Se propone hacer un análisis de los métodos desde dos perspectivas diferentes:

Se resuelve con la misma tolerancia e igual valor de paso (h) inicial, con ajuste de paso, por cada método y se compara el gasto computacional de cada uno.

Se adopta Runge-Kutta 4 como método más eficiente para este problema, se observa el valor del h que predomina en la ejecución y con ese valor de paso se resuelve por los demás métodos sin ajuste de paso; se compara el gráfico obtenido en cada resolución y se comparan los errores relativos de los métodos Euler Simple, Euler Mejorado y Euler Modificado respecto a Runge-Kutta 4 en cada paso hasta un valor de 500 minutos.

Perspectiva 1:

Se resuelve el problema con la misma tolerancia mediante los distintos métodos, usando ajuste de paso a partir del mismo valor inicial y se comparan los resultados obtenidos, bajo los siguientes criterios

Se fijó una tolerancia igual a 0.001. El criterio usado para la elección se basó en el sentido común: una tolerancia con más de tres decimales no hace la diferencia ya que en el laboratorio, utilizando los instrumentos de medición de concentración disponibles, solo se podría alcanzar una exactitud menor o igual.

En cuanto a la estrategia de ajuste de paso, se optó por usar un control de paso que no solo disminuye el paso para cumplir con la tolerancia, sino que también lo aumenta en caso de que la tolerancia se pueda cumplir con un valor mayor, lo cual reduce de manera significativa el esfuerzo computacional necesario.

Se decidió usar un valor inicial de h= 50 minutos para que sea más notoria la diferencia en la aplicación de la estrategia de ajuste de paso entre los métodos más y menos exactos.

El gráfico obtenido en este caso fue el mismo utilizando todos los métodos (Ver Figura 1), la diferencia estuvo en el esfuerzo computacional realizado por cada método, como se puede ver a continuación:

Resultados con Tolerancia = 0.001 y H inicial = 50 minutos:

Método

Pasos realizados

H final

Menor H obtenido

Euler simple

147

6.25

3.125

Euler mejorado

37

25

12.5

Euler modificado

37

25

12.5

R-K 4to orden

9

100

50

R-K Fehlberg*

5

196.207

50

* En este caso se utilizó la estrategia de ajuste de paso N.º 2; se puede ver que el h final no es múltiplo del h inicial

Figura 1.Concentraciones de reactivos (en mol/L)  y productos en función del tiempo

Figura 1.2

En la figura 1.2 se puede ver los cambios del valor del paso de avance h que se hicieron hasta llegar a los 500 minutos.

(El método de rkf calculó hasta 700 minutos , esto se debe al gran valor de h que tomó entre los últimos pasos)

Se aprecia que los métodos de euler simple, mejorado y modificado no son capaces de cumplir con la tolerancia pedida con el valor inicial de h, por lo que inmediatamente ,en el primer cálculo, lo reduce significativamente.

Mientras tanto, el método de runge-kutta de 4to orden prosigue sin modificar el paso y runge-kutta-fehlberg tiende a aumentarlo de manera progresiva.

Además, en todos los métodos excepto este último, hay un punto donde el paso aumenta repentinamente , el cual parece coincidir con el momento donde la reacción llega a un estado de equilibrio.

Figura 1.3

Conclusión: Estos resultados tienen sentido físico, ya que la concentración de reactivos disminuye y la de productos aumenta, pero al tratarse de una reacción reversible, se llega a un estado estacionario donde las concentraciones resultan constantes. Además, se concluye que la reacción tiene un rendimiento de aproximadamente 55% ya que la concentración final de etanoato de etilo es aproximadamente 2,2 mol/L y la concentración inicial del reactivo limitante es 4 mol/L y teniendo en cuenta que la estequiometría de la reacción es uno a uno.

Luego de analizar el esfuerzo computacional de cada método, se puede afirmar que, como es sabido, Euler Simple es el método más sencillo por lo tanto requiere un valor de h mucho menor al que utilizan otros métodos, y en consecuencia es el que ejecuta más pasos para cumplir con la tolerancia exigida.

Runge-Kutta-Fehlberg, aplicado con su propia estrategia de ajuste del valor de h, es el método que menos pasos realiza ya que utiliza un valor de h muy grande.

Si bien es el método más preciso, en este problema que no demanda una gran complejidad para obtener buenos resultados, el método de Runge-Kutta 4 nos parece la mejor opción tomando como criterio de elección el balance entre ofrecer un resultado preciso y ser sencillo de implementar.

Por tal motivo se decidió hacer las siguientes comparaciones tomando como el método más eficiente al de Runge Kutta 4.

Perspectiva 2:

Euler Simple

Figura 2. Concentraciones de reactivos y productos en función del tiempo mediante Euler Simple.

Tabla 1. Resultados de las concentraciones de reactivos y productos para cada tiempo:

EULER SIMPLE

RUNGE-KUTTA 4

Tiempo (min)

Ác. Acético (Mol/L)

Etanol (Mol/L)

Etanoato de Etilo (Mol/L)

Agua (Mol/L)

Ác. Acético (Mol/L)

Etanol (Mol/L)

Etanoato de Etilo (Mol/L)

Agua (Mol/L)

0

4,0000

10,8000

0,0000

18,0000

4,0000

10,8000

0,0000

18,0000

50

2,9718

9,7718

1,0282

19,0282

3,1875

9,9875

0,8125

18,8125

100

2,4401

9,2401

1,5599

19,5599

2,6820

9,4820

1,3180

19,3180

150

2,1522

8,9522

1,8478

19,8478

2,3625

9,1625

1,6375

19,6375

200

1,9925

8,7925

2,0075

20,0075

2,1583

8,9583

1,8417

19,8417

250

1,9029

8,7029

2,0971

20,0971

2,0270

8,8270

1,9730

19,9730

300

1,8522

8,6522

2,1478

20,1478

1,9422

8,7422

2,0578

20,0578

350

1,8235

8,6235

2,1765

20,1765

1,8873

8,6873

2,1127

20,1127

400

1,8071

8,6071

2,1929

20,1929

1,8517

8,6517

2,1483

20,1483

450

1,7978

8,5978

2,2022

20,2022

1,8285

8,6285

2,1715

20,1715

500

1,7925

8,5925

2,2075

20,2075

1,8135

8,6135

2,1865

20,1865

Tabla 2. Error relativo de los resultados obtenidos con Euler Simple respecto a los obtenidos con RK4:

Tiempo (min)

ERROR RELATIVO Ác. Acético

ERROR RELATIVO Etanol

ERROR RELATIVO Etanoato de Etilo

ERROR RELATIVO Agua

0

0,00%

0,00%

0,00%

0,00%

50

6,77%

2,16%

26,55%

1,15%

100

9,02%

2,55%

18,35%

1,25%

150

8,90%

2,30%

12,84%

1,07%

200

7,68%

1,85%

9,00%

0,84%

250

6,12%

1,41%

6,29%

0,62%

300

4,63%

1,03%

4,37%

0,45%

350

3,38%

0,73%

3,02%

0,32%

400

2,41%

0,52%

2,08%

0,22%

450

1,68%

0,36%

1,41%

0,15%

500

1,16%

0,24%

0,96%

0,10%

Tabla 3. Error absoluto de los resultados obtenidos con Euler Simple respecto a los obtenidos con RK4:

Tiempo (min)

ERROR ABSOLUTO Ác. Acético

ERROR ABSOLUTO Etanol

ERROR ABSOLUTO Etanoato de Etilo

ERROR ABSOLUTO Agua

0

0,00

0,00

0,00

0,00

50

0,22

0,22

0,22

0,22

100

0,24

0,24

0,24

0,24

150

0,21

0,21

0,21

0,21

200

0,17

0,17

0,17

0,17

250

0,12

0,12

0,12

0,12

300

0,09

0,09

0,09

0,09

350

0,06

0,06

0,06

0,06

400

0,04

0,04

0,04

0,04

450

0,03

0,03

0,03

0,03

500

0,02

0,02

0,02

0,02

Euler Mejorado

Figura 3. Concentraciones de reactivos y productos en función del tiempo mediante Euler Mejorado

Tabla 4. Resultados de las concentraciones de reactivos y productos para cada tiempo:

EULER MEJORADO

RUNGE-KUTTA 4

Tiempo (min)

Ác. Acético (Mol/L)

Etanol (Mol/L)

Etanoato de Etilo (Mol/L)

Agua (Mol/L)

Ác. Acético (Mol/L)

Etanol (Mol/L)

Etanoato de Etilo (Mol/L)

Agua (Mol/L)

0

4,0000

10,8000

0,0000

18,0000

4,0000

10,8000

0,0000

18,0000

50

3,2242

10,0242

0,7758

18,7758

3,1875

9,9875

0,8125

18,8125

100

2,7264

9,5264

1,2736

19,2736

2,6820

9,4820

1,3180

19,3180

150

2,4036

9,2036

1,5964

19,5964

2,3625

9,1625

1,6375

19,6375

200

2,1927

8,9927

1,8073

19,8073

2,1583

8,9583

1,8417

19,8417

250

2,0543

8,8543

1,9457

19,9457

2,0270

8,8270

1,9730

19,9730

300

1,9631

8,7632

2,0368

20,0368

1,9422

8,7422

2,0578

20,0578

350

1,9030

8,7030

2,0969

20,0969

1,8873

8,6873

2,1127

20,1127

400

1,8633

8,6633

2,1367

20,1367

1,8517

8,6517

2,1483

20,1483

450

1,8370

8,6370

2,1630

20,1630

1,8285

8,6285

2,1715

20,1715

500

1,8196

8,6196

2,1804

20,1804

1,8135

8,6135

2,1865

20,1865

Tabla 5. Error relativo de los resultados obtenidos con Euler Mejorado respecto a los obtenidos con RK4:

Tiempo (min)

ERROR RELATIVO Ác. Acético

ERROR RELATIVO Etanol

ERROR RELATIVO Etanoato de Etilo

ERROR RELATIVO Agua

0

0,00%

0,00%

0,00%

0,00%

50

1,15%

0,37%

4,52%

0,20%

100

1,66%

0,47%

3,37%

0,23%

150

1,74%

0,45%

2,51%

0,21%

200

1,59%

0,38%

1,87%

0,17%

250

1,35%

0,31%

1,38%

0,14%

300

1,08%

0,24%

1,02%

0,10%

350

0,83%

0,18%

0,75%

0,08%

400

0,63%

0,13%

0,54%

0,06%

450

0,46%

0,10%

0,39%

0,04%

500

0,34%

0,07%

0,28%

0,03%

Tabla 6. Error absoluto de los resultados obtenidos con Euler Mejorado respecto a los obtenidos con RK4:

Tiempo (min)

ERROR ABSOLUTO Ác. Acético

ERROR ABSOLUTO Etanol

ERROR ABSOLUTO Etanoato de Etilo

ERROR ABSOLUTO Agua

0

0,00

0,00

0,00

0,00

50

0,04

0,04

0,04

0,04

100

0,04

0,04

0,04

0,04

150

0,04

0,04

0,04

0,04

200

0,03

0,03

0,03

0,03

250

0,03

0,03

0,03

0,03

300

0,02

0,02

0,02

0,02

350

0,02

0,02

0,02

0,02

400

0,01

0,01

0,01

0,01

450

0,01

0,01

0,01

0,01

500

0,01

0,01

0,01

0,01

Euler Modificado

Figura 4.Concentraciones de reactivos y productos en función del tiempo mediante Euler Modificado

Tabla 7.Concentraciones de reactivos y productos en función del tiempo mediante Euler:

EULER MODIFICADO

RUNGE-KUTTA 4

Tiempo (min)

Ác. Acético (Mol/L)

Etanol (Mol/L)

Etanoato de Etilo (Mol/L)

Agua (Mol/L)

Ác. Acético (Mol/L)

Etanol (Mol/L)

Etanoato de Etilo (Mol/L)

Agua (Mol/L)

0

4,0000

10,8000

0,0000

18,0000

4,0000

10,8000

0,0000

18,0000

50

3,2201

10,0201

0,7799

18,7799

3,1875

9,9875

0,8125

18,8125

100

2,7221

9,5221

1,2779

19,2779

2,6820

9,4820

1,3180

19,3180

150

2,4001

9,2001

1,5999

19,5999

2,3625

9,1625

1,6375

19,6375

200

2,1902

8,9902

1,8098

19,8098

2,1583

8,9583

1,8417

19,8417

250

2,0525

8,8525

1,9475

19,9475

2,0270

8,8270

1,9730

19,9730

300

1,9619

8,7619

2,0381

20,0381

1,9422

8,7422

2,0578

20,0578

350

1.9021

8,7021

2,0978

20,0978

1,8873

8,6873

2,1127

20,1127

400

1.8627

8,6627

2,1373

20,1373

1,8517

8,6517

2,1483

20,1483

450

1.8366

8,6366

2,1634

20,1634

1,8285

8,6285

2,1715

20,1715

500

1.8194

8,6194

2,1806

20,1806

1,8135

8,6135

2,1865

20,1865

Tabla 8. Error relativo de los resultados obtenidos con Euler Modificado respecto a los obtenidos con RK4:

Tiempo (min)

ERROR RELATIVO Ác. Acético

ERROR RELATIVO Etanol

ERROR RELATIVO Etanoato de Etilo

ERROR RELATIVO Agua

0

0,00%

0,00%

0,00%

0,00%

50

1,15%

0,37%

4,52%

0,20%

100

1,66%

0,47%

3,37%

0,23%

150

1,74%

0,45%

2,51%

0,21%

200

1,59%

0,38%

1,87%

0,17%

250

1,35%

0,31%

1,38%

0,14%

300

1,08%

0,24%

1,02%

0,10%

350

0,83%

0,18%

0,75%

0,08%

400

0,63%

0,13%

0,54%

0,06%

450

0,46%

0,10%

0,39%

0,04%

500

0,34%

0,07%

0,28%

0,03%

Tabla 9. Error absoluto de los resultados obtenidos con Euler Modificado respecto a los obtenidos con RK4:

Tiempo (min)

ERROR ABSOLUTO Ác. Acético

ERROR ABSOLUTO Etanol

ERROR ABSOLUTO Etanoato de Etilo

ERROR ABSOLUTO Agua

0

0,00

0,00

0,00

0,00

50

0,03

0,03

0,03

0,03

100

0,04

0,04

0,04

0,04

150

0,04

0,04

0,04

0,04

200

0,03

0,03

0,03

0,03

250

0,03

0,03

0,03

0,03

300

0,02

0,02

0,02

0,02

350

0,01

0,01

0,01

0,01

400

0,01

0,01

0,01

0,01

450

0,01

0,01

0,01

0,01

500

0,01

0,01

0,01

0,01

Se puede observar que Euler Modificado es el método más exacto de los tres analizados, aunque sus errores absoluto y relativo para cualquier tiempo son prácticamente iguales a los que se generan usando Euler Mejorado; y siendo estos siempre un orden de magnitud menor a los de Euler Simple. Se realizó una tabla comparativa en la que se muestran los errores relativos de Euler Simple, Euler Mejorado y Euler Modificado respecto a Runge-Kutta 4.

Tabla 10. Comparación de errores relativos entre los distintos métodos con respecto a RK4:

COMPARACIÓN ERRORES RELATIVOS (Promedio)

EULER SIMPLE

EULER MEJORADO

EULER MODIFICADO

Ác. Acético (Mol/L)

4,70%

0.98%

0,91%

Etanol (Mol/L)

1,19%

0,25%

0,23%

Etanoato de Etilo (Mol/L)

7,72%

1,51%

1,38%

Agua (Mol/L)

0,56%

0,11%

0,11%

PROMEDIO DE CADA MÉTODO:

3,54%

0.71%

0.66%

Como conclusión de esta etapa, se puede decir que los errores con respecto a Runge-Kutta 4 si bien son significativos, no son de elevada magnitud. El error relativo de Euler Simple difiere en un orden de magnitud respecto a los errores de Euler Mejorado y Euler Modificado. La diferencia entre Euler Mejorado y Euler Modificado es despreciable, ya que los dos poseen el mismo orden de error, por lo tanto es correcto considerar que estos métodos tienen la misma exactitud en la resolución de EDO-PVI.

Puntos Experimentales

Una vez obtenidos los resultados por los distintos métodos, se decidió compararlos con los resultados de un experimento en el que se llevó a cabo la misma reacción. Los datos obtenidos en la experiencia están dados cada 10 minutos hasta un tiempo de 500 minutos:

Tiempo (min)

Ác. Acético (Mol/L)

Etanol (Mol/L)

Etanoato de Etilo (Mol/L)

Agua (Mol/L)

0

4

10,8

0

18

10

3,8

10,6

0,2

18,2

20

3,6

10,4

0,4

18,4

30

3,5

10,3

0,6

18,5

40

3,3

10,1

0,6

18,7

50

3,2

9,9

0,7

18,8

60

3

9,8

0,9

19

70

3

9,8

1,1

19

80

2,8

9,6

1,1

19,1

90

2,8

9,5

1,2

19,2

100

2,6

9,5

1,3

19,4

110

2,6

9,4

1,4

19,4

120

2,5

9,3

1,6

19,5

130

2,5

9,3

1,6

19,5

140

2,4

9,2

1,6

19,6

150

2,3

9,2

1,6

19,6

160

2,3

9.1

1,6

19,6

170

2,3

9

1,7

19,7

180

2,2

9

1,8

19,8

190

2,2

9

1,8

19,8

200

2,1

8,9

1,8

19,8

210

2,1

8,9

1,8

19,9

220

2,1

8,9

1,9

19,9

230

2

8,8

1,9

19,9

240

2

8,8

1,9

19,9

250

2

8,8

1,9

19,9

260

2

8,8

1,9

19,9

270

1,9

8,7

2

20

280

1,9

8,7

2

20

290

1,9

8,7

2

20

300

1,9

8,7

2

20

310

1,9

8,7

2

20

320

1,9

8,7

2

20

330

1,9

8,7

2

20

340

1,8

8,6

2,1

20,1

350

1,8

8,6

2,1

20,1

360

1,8

8,6

2,1

20,1

370

1,8

8,6

2,1

20,1

380

1,8

8,6

2,1

20,1

390

1,8

8,6

2,1

20,1

400

1,8

8,6

2,1

20,1

410

1,8

8,6

2,1

20,1

420

1,8

8,6

2,1

20,1

430

1,8

8,6

2,1

20,1

440

1,8

8,6

2,1

20,1

450

1,8

8,6

2,1

20,1

460

1,8

8,6

2,1

20,1

470

1,8

8,6

2,1

20,1

480

1,8

8,6

2,1

20,1

490

1,8

8,6

2,1

20,1

500

1,8

8,6

2,1

20,1

Se puede ver claramente que a partir de los 350 minutos parece haberse alcanzado un estado estacionario en base a los valores experimentales, que obviamente son poco exactos, ya que solo se tiene una cifra significativa. Como se verá más adelante en el trabajo, las curvas graficadas mediante la aplicación de los métodos muestran que no se alcanza un estado estacionario en el tiempo mencionado, sino que lo que ocurre es que las concentraciones de los compuestos disminuyen o aumentan muy lentamente, lo que no puede apreciarse en los puntos experimentales debido a la falta de exactitud de los elementos utilizados en el laboratorio.

Aproximación de funciones:

Se utilizó un programa con el método de Mínimos Cuadrados con el fin de obtener un polinomio para poder estimar la concentración de cada reactivo y producto a lo largo del tiempo de reacción. De esta forma, se graficaron los polinomios y se compararon con las curvas obtenidas luego de la aplicación de los métodos de resolución de EDO-PVI. Debido a que los datos son experimentales, está presente el error aleatorio de medición que ocurre durante la experiencia; por este motivo se optó por el uso del método de Mínimos Cuadrados, que no tiene como criterio que el polinomio creado pase por todos los puntos dados, sino que éste pase lo más cerca posible de ellos. Cada uno de los polinomios que se obtuvo por el método de Mínimos Cuadrados surgió de los 51 puntos experimentales.

Elección del grado del polinomio:

Para el análisis del grado correcto a elegir para el polinomio, se utiliza el reactivo H, es decir el ácido acético, ya que para los 4 compuestos corresponderá el mismo grado del polinomio.

Se analizará cómo va cambiando la varianza y se determina como grado ÓPTIMO del polinomio a aquel que tenga el menor valor de varianza.

Se comenzó por un polinomio de grado 1 y el resultado se observa en la Figura 5.

Figura 5. Aproximación del polinomio de grado 1 para la concentración de ácido acético.

La varianza al cuadrado es: 0.087927

El RMS es: 0.287492

La aproximación es bastante poco precisa ya que los valores experimentales no son lineales. Por lo tanto se prueba un polinomio de grado 2, el cual se observa en la Figura 6.

Figura 6. Aproximación del polinomio de grado 2 para la concentración de ácido acético.

La varianza al cuadrado es: 0.010184

El RMS es: 0.096794

Se ve que el valor de la varianza disminuye, es decir, que el esfuerzo que realiza la computadora es muy útil ya que el error disminuye considerablemente.

Aproximación con polinomio de grado 3 (ver Figura 7).

Figura 7. Aproximación del polinomio de grado 3 para la concentración de ácido acético.

La varianza al cuadrado es: 0.002084

El RMS es: 0.043303

Nuevamente la varianza disminuye.

Aproximación con polinomio de grado 4 (ver Figura 8).

Figura 8. Aproximación del polinomio de grado 4 para la concentración de ácido acético.

La varianza al cuadrado es: 0.001062

El RMS es: 0.030566

La varianza sigue disminuyendo, por lo que vale la pena el esfuerzo computacional.

Aproximación con polinomio de grado 5 (ver Figura 9).

Figura 9. Aproximación del polinomio de grado 5 para la concentración de ácido acético.

La varianza al cuadrado es: 0.000957

El RMS es: 0.028686

La varianza sigue disminuyendo por lo que se analiza el polinomio de grado 6 (ver Figura 10)

Figura 10. Aproximación del polinomio de grado 6 para la concentración de ácido acético.

La varianza al cuadrado es: 0.000979

El RMS es: 0.028678

Se puede observar que la varianza aumenta, es decir, la relación disminución de error/esfuerzo computacional ya no es favorable. Entonces los polinomios a utilizar serán los de grado 5.

Comparación de resultados:

Una vez hecha esta elección, se grafican las distintas concentraciones a lo largo del tiempo junto con el polinomio correspondiente para cada una. Comenzamos graficando la concentración del ácido acético en función del tiempo, tanto a partir del polinomio obtenido como con los resultados de la resolución de las EDO-PVI por medio del método de Runge-Kutta 4 con paso h=10 minutos ( se elige este paso para ser consistentes con el intervalo de medición experimental).

Figura 11. Concentración de Ácido acético a lo largo del tiempo aproximada por polinomio de grado 5 vs RK4.

Redondeando los coeficientes de los polinomios en el segundo decimal, el polinomio resultante para el ácido acético es:

P(X) = 4.00 − 0.02 X + 9.67*10-5 X2 − 2 .74*10-7 X3 + 4.22*10-10 X4 − 2.6*10-13 X5

Ahora se repite el procedimiento para el otro reactivo, el alcohol:

Figura 12. Concentración de Alcohol Etìlico a lo largo del tiempo aproximada por polinomio de grado 5 vs RK4.

El polinomio resultante para el alcohol etílico es:

P(X) = 10.79 − 2.08*10-2 X + 9.88*10-5 X2 - 2.84*10-7 X3 + 4.46*10-10 X4 - 2.8*10-13 X5

Ahora se realiza la comparación para los dos productos, el éster y el agua, respectivamente:

Figura 13. Concentración de Etanoato de Etilo a lo largo del tiempo aproximada por polinomio de grado 5 vs RK4.

El polinomio resultante para el etanoato de etilo es:

P(X) = 4.54*10-3 + 1.96*10-2 X - 7.89*10-5 X2 + 1.59*10-7 X3 - 1.38*10-10 X4 + 2*10-14 X5

Figura 14. Concentración del Agua a lo largo del tiempo aproximada por polinomio de grado 5 vs RK4.

El polinomio resultante para el agua es :

P(X) = 18 − 2.02*10-2 X - 8.93*10-5 X2 +2.18*10-7 X3 - 2.74*10-10 X4 + 1.3*10-13 X5

Se puede observar que hay un cierto error en los polinomios respecto de los puntos calculados por Runge-Kutta 4, que puede deberse a que los puntos experimentales utilizados para obtener el polinomio no son iguales a los puntos de los PVI, tanto por errores experimentales como errores de medición y de truncamiento.

Además, el error es mayor a medida que se está más cerca del estado estacionario ya que los valores de concentraciones varían más lentamente y a la hora de medir estos valores, surgen más errores respecto de los verdaderos. Los puntos que se obtienen por los métodos de resolución de EDO-PVI nos proporcionan una gran cantidad de cifras significativas, mientras que los valores medidos experimentalmente solo tienen una cifra significativa, por lo tanto son menos exactos.

Conclusión:

A partir del trabajo se pudo hacer uso de los métodos numéricos para resolver un problema de balances de materia en estado transitorio, con el fin de facilitar la resolución de ecuaciones diferenciales. Se observó y comparó el resultado obtenido por cada método de resolución de EDO-PVI y se decidió un paso correcto a utilizar en base al error generado y el esfuerzo computacional. Además, utilizando valores experimentales de la misma reacción de Esterificación, se crearon distintos polinomios con el método de Mínimos Cuadrados para crear una curva que se ajuste lo más posible a los valores experimentales dados. Se compararon los resultados obtenidos con el fin de analizar las distintas fuentes de error, entre ellas, medición, truncamiento, etc. El trabajo dio un mayor acercamiento a los métodos utilizados, ayudando a comprender su funcionamiento y también su utilidad en un amplio rango de problemas más allá del área de la Ingeniería elegida.

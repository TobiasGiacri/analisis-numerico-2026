<!-- Source: TP Final-Grúa Reticulada-Grupo 2 2023 2C.docx -->

TRABAJO FINAL ANÁLISIS NUMÉRICO

Respuesta de carga máxima con grúa reticulada

Botto, Magdalena

Magliotti Mendiburu, Gian Franco

Nigro, Maite

Verón, Francisco

Introducción

Las grúas torre son herramientas indispensables en el área de construcción, destinadas principalmente a la elaboración de edificios de gran altura. Permiten elevar y distribuir grandes cargas gracias a sus numerosas ventajas mecánicas.

Sin embargo, la capacidad de carga es variable, ya que se basa en el equilibrio entre la carga y el contrapeso de la propia máquina. Por lo tanto, es sumamente necesario elaborar un análisis puntual y detallado del mecanismo de la pluma de la grúa, para poder prevenir cualquier tipo de fallo o accidente.

Objetivos

·    Analizar la mecánica de una grúa torre y obtener, por medio de métodos numéricos, un peso máximo aproximado de carga para la grúa seleccionada con un contrapeso determinado.

·    Analizar el comportamiento estructural de una grúa torre frente a diferentes cargas para determinar y evaluar su funcionalidad y confiabilidad.

·   Determinar puntos inestables de la pluma de una  grúa torre en base a los resultados obtenidos.

·    Poner en práctica el empleo de métodos numéricos vistos a lo largo de la materia en la resolución de un problema de índole ingenieril.

·   Formular conclusiones respecto a la comparación de métodos, ventajas y desventajas de cada uno para el problema en particular.

Análisis mecánico de la grúa torre:

Los mecanismos de una grúa torre se basan en: elevación, giro, distribución y traslación. La estructura de dicha máquina consta principalmente de una torre metálica, un brazo horizontal giratorio y un contrapeso determinado, estas características constructivas deben ser proporcionales a las diferentes cargas solicitadas para que la grúa pueda ser utilizada.

Los principales elementos y su ubicación son:

En resumen, la función de cada una de estas partes es la siguiente:

Pluma: es el brazo extensible de sección normalmente triangular, cuya principal misión es dotar a la grúa del radio o alcance necesario

Contrapluma: es un brazo opuesto a la pluma que ayuda a prevenir el vuelco de la grúa cuando se levanta una carga pesada

Contrapeso: son pesas adicionales que se agregan para contrarrestar el momento generado por la carga

Lastre: es un material pesado, como hormigón, que se agrega a la base para mejorar la estabilidad de la grúa durante operaciones de elevación

Base: es la estructura inferior que otorga estabilidad y puede contar con patas ajustables para adaptarse al terreno

Torre: es una estructura de celosía metálica de sección normalmente cuadrada, cuya principal misión es dotar a la grúa torre de altura suficiente.

Es por ello que antes de comenzar con el análisis del sistema reticulado nodo por nodo, es de suma importancia obtener una expresión que relacione los pesos de las distintas partes de la grúa con la carga que utilizaremos y la tensión del cable que se requiera. Planteamos una sumatoria de momentos   y tomamos como nuestro eje de rotación el eje perpendicular que cruza a la unión de la torre con la pluma:

De las variables observadas en la imagen, conocemos el peso del contrapeso, la pluma, y la contrapluma así como su distancia desde el origen.  Por lo tanto, nuestra incógnita está representada por la tensión, a la cual expresaremos en función de la carga y su posición

Pcp*δcp´ + Pc*δcp – T sen(β)* δcp´ + T sen(α)* δt – Pp*δp – Pc*δc = 0

al despejar obtenemos finalmente:

T = ( Pp*δp + Pc*δc   -  Pcp*δcp´ - Pc*δcp ) / (sen(α)* δt  - sen(β)* δcp´)

Es la ecuación que nos permite establecer los valores necesarios de tensión para que el sistema de la grúa no tenga torque neto y mantenga su equilibrio.

Análisis numérico

La pluma está compuesta por una estructura reticulada, que se basa en un conjunto de barras interconectadas y entrecruzadas, cuyos puntos de encuentro se denominan nodos, los cuales soportan todas las cargas. Esta estructura reticulada, si se la considera como cuerpo aislado, debe estar en equilibrio, por lo que la sumatoria de fuerzas en ambos ejes (x ,y) debe ser 0.

Sin embargo, a la hora de plantear estas sumatorias, es necesario tener en cuenta las fuerzas externas (peso de la pluma y la carga) que se ejercen sobre la grúa, para así poder analizar numéricamente las fuerzas máximas permitidas.

A partir del diagrama de fuerzas de cada nodo planteamos para cada uno sus respectivas ecuaciones de equilibrio   y

Para comenzar el análisis, consideramos los siguientes datos de la grúa que seleccionamos

Longitud de la pluma: 50 metros

Cantidad de nodos: 44 nodos

Peso del contra peso: 2900 Kg cada uno

Peso de la pluma: 15130 Kg

y la numeración de nodos y barras:

Al plantear las ecuaciones, contando con 44 nodos y 2 ecuaciones para cada uno, se obtiene una matriz de 88x88 de naturaleza rala. Nuestras incógnitas son cada una de las fuerzas que actúan sobre los nodos, las cuales equivalen en cantidad al número de barras de nuestro sistema.

La matriz de coeficientes que se ve en la imagen, está compuesta por los valores que resultan de descomponer la fuerza de cada barra en sus respectivos nodos. Cada fila impar representa    y las pares  de cada nodo. Por su parte, el vector de términos independientes, en las ecuaciones relativas al eje x se fijó en 0 y en las del eje y en 3361.4 N, provenientes del peso repartido uniformemente de la pluma. Por último, se descompuso la tensión  y se agregó el peso de la carga a los nodos correspondientes.

Resolución caso 1

Antes de comenzar a probar diferentes posiciones de carga y tensión para observar el comportamiento de la grúa, era necesario conocer el valor máximo de fuerza que puede soportar una barra.  Para ello, se decidió resolver el sistema de ecuaciones correspondiente a la situación más desfavorable de uso de la grúa.

Se colocó la carga máxima permitida de 8800 kg en el nodo 44 (el más alejado), se ajustó la tensión en el nodo 25 y se colocaron tres contrapesos de 2900 kg en la contrapluma.

A la hora de decidir qué método de resolución de sistemas de ecuaciones lineales emplear, se analizaron algunas comparaciones entre métodos directos e indirectos:

Cantidad de operaciones método directo: (O) n3/3

Cantidad de operaciones metodo indirecto: (O) n2

Cantidad de operaciones metodo indirecto en matrices ralas: (O) n

Al tener en cuenta que nuestra matriz es muy rala y el orden de operaciones necesarias para cada método, se optó por resolverlo a través de un método indirecto, como Jacobi o Gauss-Seidel. No solo reducen la cantidad de operaciones en comparación a métodos directos, sino que también reduce el error por redondeo, ocasionado por trabajar con números en coma flotante, y son auto-correctivos, pues refinan los valores en cada iteración.

Sin embargo, al intentar resolver por Gauss-Seidel, surgió un inconveniente

No se tuvo en cuenta las condiciones de convergencia de los métodos indirectos, razón  por la cual, el método resultaba divergente. El teorema de la dominancia afirma:

‘Si un sistema lineal Ax=b tiene una matriz de coeficientes estrictamente dominante y cada ecuación se resuelve para su variable estrictamente dominante, entonces la iteración de Gauss Seidel converge a la solución exacta de x para cualquier elección de x0’

que matemáticamente se traduce en

Fue entonces, que se decidió aplicar técnicas de pivoteo sobre la matriz. Sin embargo, debido a la numeración de nodos y fuerzas, no fue posible alcanzar una matriz estrictamente diagonalmente dominante, que asegura la convergencia del método. Por este motivo, se decidió emplear métodos directos de resolución de sistemas de ecuaciones, entre los cuales se encuentran:

Métodos de  eliminación

Metodos de factorizacion

Gauss

Crout

Gauss-Jordan

Doolittle

Thomas

Cholesky

En primer lugar, se descartó utilizar Thomas ya que es un método útil en sistemas con matrices tridiagonales. Por lo tanto, se aprovecharon los módulos utilizados a lo largo de la materia para resolver sistemas por medio de Gauss, Gauss-Jordan, Crout y Doolittle, y se resolvió el sistema por medio de cada uno de ellos.

Los resultados obtenidos, no variaron de un método a otro, puesto que tanto los métodos de eliminación como los de factorización son directos, es decir, buscan los valores ‘exactos’ en una secuencia finita de pasos, y, al no refinar sus valores, se obtienen generalmente los mismos.

La fuerza máxima obtenida se dió en la barra 10, correspondiente al nodo 5 con un valor de 9053170.25 N. Esta fuerza, constituye el límite o tolerancia que empleamos en ejecuciones posteriores en búsqueda de puntos débiles.

La fuerza en la unión pluma-torre o nodo 0 que se obtuvo tuvo un valor total de :

Eje x: -1409796.78 N

Eje y: 154219.10 N

Resolución caso 2

A partir de los datos obtenidos en el primer caso, se optó por realizar una segunda prueba para demostrar la resistencia del arreglo elegido. La variante fue la posición de la carga, que se situó en el nodo 30 (aproximadamente en el medio de la grúa), que fue nuevamente de 8800 kg. El cable tensor se dejó en la misma posición(nodo 25) al igual que el peso de los tres contrapesos de la contrapluma.

Se decidió utilizar dos métodos, ambos directos, Gauss y Gauss-Jordan. Indistintamente del método, el resultado fue el mismo:

Fuerza máxima en la barra 10 dió 5682419,19 N

Fuerza en la unión pluma-torre o nodo 0 dio:

Eje X  -1054668 N

Eje Y  55637,74 N

Ausencia de nodos débiles.

Esto afirmó la hipótesis de que, a medida que la carga se acerca a la torre, la grúa puede levantar más peso puesto que la unión grúa-torre ejerce menos fuerza. Si la carga está más cerca de la torre, el momento de carga es menor, ya que el brazo de palanca (distancia entre la carga y el punto de giro en la torre) es más corto. Un momento menor significa que se ejerce menos fuerza en la base de la grúa y, por lo tanto, puede soportar una carga mayor sin volcarse.

Resolución caso 3

Como tercer caso de estudio, se decidió  probar la fortaleza de la grúa. Se utilizó un peso de 12920 kg, mayor a los casos anteriores. Las demás condiciones no se modificaron (del caso 2).

Se resolvió con los métodos directos de Crout y Doolittle. Los resultados fueron:

Fuerza máxima en la barra 10 con 9064114,25 N,

Fuerza en la unión pluma-torre(nodo 0):

Eje x:  -1410949,79 N

Eje y:  114161,74 N

Nodos débiles: aquellos conectados a la barra 10.

Por lo tanto, se encontró el peso máximo que soporta la grúa en las condiciones planteadas, que es aproximadamente 12900 kg(puesto que con 12920 kg, se rompe, que es el valor con el que se probó).

Resolución caso 3 “bonus”

Para probar la funcionalidad del cable tensor, se decidió trasladarlo al nodo más cercano donde la pluma tiene la carga. Lo que se espera es que no haya nodos débiles, puesto que ayudaría a sostener más carga. Las condiciones son iguales al caso 3, a excepción de la posición de la tensión(nodo 29).

Se resolvió nuevamente con los métodos directos de Gauss y Gauss-Jordan. Los resultados fueron:

Fuerza máxima en la barra 10 con 8869707,24 N,

Fuerza en la unión pluma-torre(nodo 0):

Eje x: -1398652,33 N

Eje y:  58302,13 N

Ausencia de nodos débiles.

Con estos resultados, se afirma que el cable tensor ayuda a soportar mayor carga y reduce el esfuerzo que se realiza en el nodo 0.

Conclusión

Para finalizar, podemos resaltar luego del trabajo hecho, la gran utilidad que presenta el uso de métodos numéricos para la resolución de problemas ingenieriles. Muchas veces la cantidad de variables a trabajar son muy numerosas, como en este caso, o  el problema no tiene solución analítica o resulta muy difícil hallarla en otros. Sin embargo, gracias a  los métodos numéricos hallamos formas eficaces, y a veces simplificadas, de poder resolver problemas complejos.

Además, el hecho de que sean algorítmicos, permite que podamos codificarlos y facilitar aún mucho más nuestro trabajo. Esto quiere decir que no solo contamos con los pasos para resolver problemas difíciles, sino que también contamos con las herramientas digitales necesarias para que las resuelvan por nosotros, en un tiempo mucho menor al humano y con errores controlados.

En particular, la resolución del sistema reticulado planteado, hubiese resultado sumamente tediosa si tuviéramos que haberlo resuelto analiticamente en papel. De todos modos, al emplear tan solo algunos programas y al hacer uso de métodos de resolución de sistemas de ecuaciones lineales, nos permitimos hallar la solución en cuestión de segundos.

Por último, otra ventaja de programarlo es que también nos ofrece la libertad de poder cambiar las condiciones (valores en pesos, fuerzas, ángulos y distancias) por teclado, sin realizar modificaciones en el programa. Por lo tanto, los métodos también resultan útiles a la hora de realizar simulaciones del sistema estudiado bajo distintas condiciones y poder obtener un análisis comparativo en base a sus resultados.

Bibliografía

SlideServe. (2019, 23 de abril). Sistemas reticulados. Recuperado el 30/11/2023, de https://www.slideserve.com/gabriel_a_pujol/sistemas-reticulados-metodo-de-los-nudos-powerpoint-ppt-presentation

WOLFFKran. (s.f.). WOLFF 8033.20 Cross. Recuperado el 30/11/2023, de https://www.wolffkran.com/website/en/gb/products/new-cranes/cross-cranes/wolff-8033-cross/wolff-8033-20-cross

UTN. BA - ING CIVIL. Unidad No 7: Reticulados isostáticos planos y espaciales.

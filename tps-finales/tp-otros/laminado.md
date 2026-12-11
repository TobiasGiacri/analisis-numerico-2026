<!-- Source: laminado.pdf -->

<!-- Page 1 -->

Cálculo de un tren de laminado
El laminado de materiales es ampliamente utilizado para obtener chapas. Este proceso puede ser
realizado en frio o en caliente. Al realizarlo en caliente, es muy importante determinar los tiempos
de enfriamiento para obtener la microestructura deseada. Con este objetivo se pueden utilizar
métodos numéricos para obtener los parámetros de procesamiento. El calculo se realiza en el
material luego de salir del rodillo, no se tendrá en cuenta la reducción de espesor causada por el
rodillo.




Geometria
Se suele utilizar una geometría en dos dimensiones, siendo una el espesor de la chapa y la otra la
direccion de laminado (una mucho menor a la otra). El tren de laminado debe tener un largo y una
velocidad de laminado que sean adecuados para lograr la velocidad de enfriamiento deseada. Para
esto puede utilizarse aire soplado o conveccion simple.

Propiedades del material
Ademas de la densidad, conductividad térmica y la capacidad calorífica, deberemos contar con
ecuaciones que describan el enfriamiento del material, que puede ser polimérico o metálico.
El material puede cristalizar, y en en ese proceso libera calor.
Para modelar este fenómeno se pueden utilizar varios modelos. Una opción es la ecuación de
Avrami:
            n

  α =1−e−kt
donde α es la conversión, t el tiempo y k y n constantes.

A su vez, k depende de la temperatura con una ecuación de tipo Arrhenius:
 k =k 0 e−E / RT

Donde k0, y E son constantes, R la constante de los gases.

Ecuación de calor (para discretizar)
Para calcular las temperaturas, de debe utilizar la ecuación de calor. En general se suele modelar en
dos dimensiones,ya que la otra es muy grande. Ademas se debe agregar la generación de calor, ya
que la cristalización es un proceso exotérmico.
Ecuación de calor en tres dimensiones, coordenadas rectangulares con generación de calor:




TRUCO: Al momento de discretizar, podemos tomar dos caminos: calcular todo el rectángulo que
modela la chapa considerando estado estacionario (elípticas), o solo seguir una porcion pequeña de
material desde que sale de los rodillos considerando que esta porción si se enfría (parabólicas).
Ambos casos son similares, sería interesante compararlos.

---

<!-- Page 2 -->

Condiciones de frontera
Se deben determinar las condiciones a la salida del rodillo, que son las temperaturas iniciales y las
caras de la chapa, en donde la condición mas adecuada es de convección (se puede utilizar una
temperatura fija como una aproximación y para la puesta a punto). Tengan en cuenta que las
condiciones serán algo diferentes dependiendo como discretizen el problema (opciones dadas en
TRUCO)

Resultados esperados
El objetivo principar es obtener la velocidad de avance de la chapa, el tipo y severidad del
enfriamiento necesarios (agua o aire soplados o simplemente convección simple), en caso de ser
necesario un segundo horno de calentamiento para relajar tensiones y perfiles de temperatura

Investigación
Les recomiendo que busquen trabajos similares en bibliografía, de donde pueden obtener ideas,
parámetros, constantes del material, diferentes maneras de plantear las condiciones de borde o
incluso problemas similares. No es necesario que sigan al pie de la letra esta idea, pueden
modificarla para adaptarla a la literatura que encuentren.

Cualquier duda consúltenme por mail al campus,
Lucas Sanchez Fellay

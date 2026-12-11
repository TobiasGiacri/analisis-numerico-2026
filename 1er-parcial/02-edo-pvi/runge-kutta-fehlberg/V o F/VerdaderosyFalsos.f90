#REPRESENTACION NUMERICA

-Los numeros en punto flotante se almacenan en la computadora como un conjunto de bits que 
representan el signo, la mantisa y el exponente. V

-En un REAL(8) puede almacenarse cualquier valor real. F
Existe un valor minimo y maximo positivo y negativo para poder almacenar un numero real, 
tiene que ver con la representacion que tienen los
numros reales en punto flotante en una computadora

-En un INTEGER puede almacenarse cualquier valor entero dentro de un rango determinado por un valor maximo y un minimo. V

-Cualquier numero decimal finito puede convertirse en un numero binario finito. F
Por ejemplo, el numero 0.1 no tiene una representacion en el sistema binario ya que de esa forma seria infinito 

-La diferencia absoluta y relativa entre dos valores es siempre del mismo orden de magnitud. F
Contraejemplo:
x=10 (exacto)
X=9.9999 (aproximado)
Diferencia absoluta=|10-9.9999|=10**-4
Diferencia relativa=|10-9.9999|/10=10**-5      es decir que difieren en un orden de magnitud

-Dos numeros binarios consecutivos cualesquiera tienen la misma diferencia absoluta para un mismo formato de representacion. F
Los numeros binarios van cambiando en base a un exponente, cuando varia ese exponente, varia la diferencia con el binario anterior.

#ED ORDINARIAS

-Una EDO-PVI resueltos mediante Euler y Euler modificado nunca daria la misma solucion en la misma cantidad de iteraciones. F
Podria darse el caso si la derivada fuera una constante. 

-Para un mismo valor de h el metodo de Euler modificado permite obtener una solucion mas exacta q la obtenida con Euler simple. V

-Para un mismo valor de h el metodo de Euler modificado permite obtener una solucion mas exacta que la que se obtiene por Euler mejorado. F
Los metodos de Euler modificado y mejoreado son del mismo orden y por lo tanto tienen el mismo error local de orden O(h**3). Por lo tanto
ante un mismo h tendran la misma exactitud.

-El metodo de Euler mejorado calcula el proximo valor en base a un promedio de derivadas. F
ESo lo hace el metodo de EUler modificado

-El fenomeno de inestabilidad de RK4to es debido a que los valores de k1,k2,k3,k4 no son exactos. F
La inestabilidad en el metodo se debe al efecto acumulado del error local. EL error de la solucion crece sin limites a medida que
nos alejamos del valor inicial.

-EL error local de RK puede calcularse restando en cada punto los valores obtenidos por el metodo y los calculados por la solucion
analitica, suponiendo que esta es conocida. V

-La estrategia dos de ajuste de paso para RKF consiste en comparar el error calculado con el metodo con una tolerancia especifica y si este
es mayor se divide el paso por la mitad o en caso contrario se lo multiplica por 2. F
La estrategia mencionada en el enunciado corresponde a la estrategia uno, la cual se utiliza para metodos que no contienen una formula de 
error para cada paso, no como en el caso de RKF.

-El error global de los metodos de resolucion EDO PVI suele ser aproximadamente tres ordenes de magnitud mayor que su error local. F
El error global suele ser mayor en un orden que el error local

-Los valores de alfa,beta,a y b en los metodos de RK son unicos. F
Pueden tomar varios valores y de estos depende el metodo que se obtenga. Por ejemplo para alfa=beta=1

-Las ecuaciones planteadas para calcular los coeficientes a,b,alfa y beta del metodo de RK2do orden permiten determinarlos en forma 
univoca.F
En el metodo de RK2do orden se llega a un sistema de 3 ecuaciones con 4 incognitas de la siguiente forma:
a+b=1
alfa*beta=1/2   y por lo tanto para poder resolverlo se le debe asignar un valor arbitrario a una de las variables para definir las otras 
beta*b=1/2      dos. Dependidendo de los valores que se elijan se puede obtener el metodo Euler modificado o Euler mejorado.

-Los metodos de RK para EDOPVI obtienen el proximo valor por medio de un promedio ponderado de derivadas. V

-Los valores de k1,k2,k3 y k4 correspondientes a una EDO PVI de orden 3 son escalares. F
????????????????????



#SISTEMAS DE ECUACIONES LINEALES

-El metodo de Jacobi converge mas rapido que Gauss Seidel solo si el sistema es estrictamente diagonalmente dominante. F
Gauss Seidel convege mas rapido ya que realiza menos iteraciones, utiliza los valores de la misma iteracion

-El metodo de Thomas resuelve sistemas lineales con matrices ralas. F
El metodo de Thomas resuelve sistemas de ecuaciones lineales con matrices que son tridiagonales, no con aquellas que tengan muchos elementos 
0. 

-El metodo de Gauss Jordan puede no converger si la matriz no es estrictamente diagonalmente dominante. V
Que la matriz sea estrictamente diagonalmente dominante es condicion suficiente pero no necesaria para asegurar la convergencia del 
metodo.

-El metodo de refinamiento iterativo se utiliza para mejorar los resultados obtenidos por Gauss Seidel. F
EL refinamiento itertivo se utiliza para mejorar los resultados que se obtienen cuando se resuelve un sistema de ecuaciones lineales con
metodos directos tales como Gauss, Gauss Jordan, Thomas y Crout

-La inestabilidad de un sistema es directamente proporcional a las normas de la matriz y de su inversa. V


-El metodo de sobre relajacion se utiliza para acelerar la convergencia. V

-EL metodo de THomas es una adaptacion del metodo de Gauss para matrices triangulares. V si triangulares significa que todos sus 
elementos son cero menos los de su diagonal.

-El metodo de Factorizacion de Crout permite resolver un sistema de ecuaciones lineales en forma exacta.F
No es exacta debido a que se esta resolviendo un sistema de ecuaciones lineales con una solucion de tipo numerica y no analitica, y 
considerando esto ultimo entonces existen errores de redondeo y de propagacion de error en operaciones aritmeticas 
que hacen que la solucion no sea exacta.


-Los metodos de factorizacion LU requieren de un espacio mayor que el de la matriz original para poder almacenar matrices resultantes. F
Justamente una de las ventajas de este metodo es que economiza el espacio de almacenamiento. No es necesario guardar los ceros de
las matrices triangulares e incluso puden omitirse los 1 de U1.


-Perturbar los coeficientes de un polinomio puede afectar al numero de raices del mismo. F
Perurbar los coef de un polinomio puede afectar al valor de las raices del mismo pero no la cantidad de raices que este posea


-El metodo de Gauss Seidel converge solamente si la matriz es estrictamente diagonalmente dominante. F
Para el metodo de Jacobi si la matriz es estrictamente diagonalmente dominante se puede asegurar la convergencia. Pero si no lo fuera, no se 
podria asegurar nada sobre la convergencia del sistema de ecuaciones lineales.

-Si se perturban solo los coeficientes de la matriz del sistema, el error relativo de la solucion es inversamente proporcional a la norma 
de la matriz del mismo. F
Si se perturban solo los coeficientes de la matriz de un sistema y se conoce el valor del numero de condicion de ese sistema, entonces de la
siguiente ecuacion:
||deltaX||/||X||<=cond(A)*||deltaA||/||A|| se puede deducir que el error sera proporcional al error relativo del sistema 

-Si se perturba solo el vector de terminos independientes de un sistema, el error relativo de la solucion es directamente proporcional a 
la norma de la inversa de la matriz del mismo. V

-No es posible aplicar la factorizacion LU1 para invertir una matriz. F
Si es posible ya que con la factorizacion de Crout se escribe a la matriz como producto de dos matrices por separadas para luego llegar
al vector solucion. Si se implementa en el proceso la matriz identidad se podrian ir obteniendo por filas la matriz inversa.

-El metodo de Jacobi no converge si la matriz es estr.diag.dom. F
Que la matriz sea estr.diag.dom es una condicion suficiente pero no necesaria para que el metodo de Jacobi converja.
?????? si lo hace

-El metodo de Gauss Seidel calcula el nuevo valor de la iteracion k utilizando el valor de la iteracion k+1. F
Gauss Seidel al ser una mejora de Jacobi calcula los nuevos valores de la iteracion k+1 utilizando los valores de la iteracion k y 
la iteracion k+1. 


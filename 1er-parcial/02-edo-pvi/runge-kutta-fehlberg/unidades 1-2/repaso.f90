#ED ORDINARIAS

-Una EDO-PVI resueltos mediante Euler y Euler modificado nunca daria la misma solucion en la misma cantidad de iteraciones. F
#Podria darse el caso si la derivada fuera una constante. 


-Para un mismo valor de h el metodo de Euler modificado permite obtener una solucion mas exacta q la obtenida con Euler simple. V


-Para un mismo valor de h el metodo de Euler modificado permite obtener una solucion mas exacta que la que se obtiene por Euler mejorado. F
#Los metodos de Euler modificado y mejoreado son del mismo orden y por lo tanto tienen el mismo error local de orden O(h**3). Por lo tanto
#ante un mismo h tendran la misma exactitud.


-El metodo de Euler mejorado calcula el proximo valor en base a un promedio de derivadas. F
#ESo lo hace el metodo de EUler modificado


-El fenomeno de inestabilidad de RK4to es debido a que los valores de k1,k2,k3,k4 no son exactos. F
#La inestabilidad en el metodo se debe al efecto acumulado del error local. EL error de la solucion crece sin limites a medida que
#nos alejamos del valor inicial.


-EL error local de RK puede calcularse restando en cada punto los valores obtenidos por el metodo y los calculados por la solucion
analitica, suponiendo que esta es conocida. V


-La estrategia dos de ajuste de paso para RKF consiste en comparar el error calculado con el metodo con una tolerancia especifica y si este
es mayor se divide el paso por la mitad o en caso contrario se lo multiplica por 2. F
#La estrategia mencionada en el enunciado corresponde a la estrategia uno, la cual se utiliza para metodos que no contienen una formula de 
#error para cada paso, no como en el caso de RKF.

-
El error global de los metodos de resolucion EDO PVI suele ser aproximadamente tres ordenes de magnitud mayor que su error local. F
#El error global suele ser mayor en un orden que el error local


-Los valores de alfa,beta,a y b en los metodos de RK son unicos. F
#Pueden tomar varios valores y de estos depende el metodo que se obtenga. Por ejemplo para alfa=beta=1


-Las ecuaciones planteadas para calcular los coeficientes a,b,alfa y beta del metodo de RK2do orden permiten determinarlos en forma 
univoca.F


En el metodo de RK2do orden se llega a un sistema de 3 ecuaciones con 4 incognitas de la siguiente forma:
a+b=1
alfa*beta=1/2   y por lo tanto para poder resolverlo se le debe asignar un valor arbitrario a una de las variables para definir las otras 
beta*b=1/2      dos. Dependidendo de los valores que se elijan se puede obtener el metodo Euler modificado o Euler mejorado.


-Los metodos de RK para EDOPVI obtienen el proximo valor por medio de un promedio ponderado de derivadas. V



-Los valores de k1,k2,k3 y k4 correspondientes a una EDO PVI de orden 3 son escalares. F
????????????????????



2) Una EDO-PVI resueltos mediante Euler y Euler modificado nunca dará la misma solución en
la misma cantidad de iteraciones.
#FALSO. Podría darse ese caso si la derivada fuera una constante.


1) El error global de los métodos de resolución de EDO-PVI supera a su error local en
aproximadamente dos órdenes de magnitud.
#FALSO. El orden del error local es O(h n+1 ) y el del error global es O(h n ).


2) Para un mismo valor de paso h, el método de Euler mejorado permite obtener una
solución más exacta que el de Euler modificado.
#FALSO. Ambos tienen un error local de O(h 3 ) por lo que su exactitud depende del problema a
#resolver.


b) Explique en detalle en qué consisten las estrategias de ajuste del paso h para los métodos
de resolución de EDO-PVI ¿en qué casos utilizaría cada una?
#Estrategia 1:
#Calculo el error como la diferencia entre el valor calculado mediante un paso h y el calculado
#con dos pasos h/2.
#Si error>tolerancia => h=h/2
#Si error<tolerancia/2 => h =2h
#Se usa en Euler (simple, mejorado y modificado) y Runge-Kutta de 4to orden porque no tienen
#una forma de calcular el error.
#Estrategia 2:
#Sierror>tolerancia => α =0.22
#Si error<tolerancia => α =0.2
#En ambos casos h=h*|tol/error| α
#Se usa en Runge-Kutta de 6to orden que calcula el error automáticamente


c) Muestre en forma escrita y grafica las diferencias entre el método de Euler modificado y el
de Euler mejorado.
#Euler modificado:
#Siendo n la iteracion anterior y n+1 la actual, para la iteracion actual se considera un
#promedio entre la derivada y’ en el paso anterior y la derivada en el paso actual calculada
#mediante euler simple

#Euler mejorado:
#ỹ n+1 es una estimación de valor de y en el punto central del intervalo entre x n y x n+1 ,
#calculado mediante Euler Simple. Luego con este valor se calcula la derivada (pendiente)
#en el medio del intervalo, que se supone como una pendiente promedio valida en el
#intervalo.

#Diferencias: aunque ambos trabajan con diferentes derivadas en una misma iteraciones, Euler
#Mod. Hace un promedio entre dos derivadas y Euler Mej. Toma como estimación la derivada en el
#centro del intervalo

a) Diferencias entre el método de RK4 y RKF
#El método de RK4 calcula la pendiente como el promedio ponderado de 4 pendientes: la del punto
#inicial del paso, la del punto final y dos intermedias. No posee estimación del error incluida en el
#método. El error es O(h 4 ).
#El método de RKF calcula la pendiente como el promedio ponderado de 6 pendientes.
#Además tiene incluida una estimación del error que permite ajustar el paso. Su error es O((h 6 ).


b) Suponga que desea resolver un sistema de 6 EDO, por medio del método de RKF. Explique
cómo ajustaría el paso h para mantener los errores locales de todas las variables
involucradas por debajo de una cota establecida.
#Estrategia 2 explicada arriba.


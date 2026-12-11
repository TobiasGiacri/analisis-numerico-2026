#EDDP

-La inestabilidad en la resolucion de las EDDP parabolicas por metodo de las diferencias finitas es debido a que los terminos de error de 
dichas diferencias no son del mismo orden. V

-La inestabilidad en la resolucion de las EDDP hiperbolicas por el metodo de las diferencias finitas es debido a que los terminos de error 
de dichas diferencias no son del mismo orden. F
Esta causa de inestabilidad es de las EDDP parabolicas.

-Un valor r=1/6 en el metodo explicito para resolver EDDP parabolicas permite minimizar el error de truncamiento. V

-Para resolver una EDDP hiperbolica es necesario calcular un valor anterior al instante inicial. V

-El metodo para resolver EDP hiperbolicas usa diferencias finitas del mismo orden. V

-La estabilidad del metodo de Crank Nicholson esta basada en la utilizacIon de una diferencia en avance de segundo orden especializado en 
deltat/2. F
La estabilidad esta basada en la utilizacion de diferencias centradas en t=j+1/2. Entonces tanto la derivada de U respecto de x dos veces
como la derivada de U respecto de t una vez quedan con el mismo orden de error O(h**2) ya que ambas son expresadas con diferencias centradas.

-Si se elige un valor de r=1/2 en el metodo de Crank Nicholson se simplifica notablemente el sistema de ecuaciones resultante. F
Se simplificara el sistemas de ecuacines utilizando el metodo de Crank Nicholson si r=1

-Las ecuaciones resultantes del metodo explicito para resolver las EDDP parabolicas se simplifican si el valor de r=1/6. F
Pasara lo del enunciado cuando r=1/2

-La inestabilidad de la solucion de las EDDP elipticas es debida a que los terminos de error de dichas diferencias finitas no son del 
mismo orden. F
La inestabilidad no se debe a esa razon, ya  que las diferencias finitas que se utilizan para expresar a las derivadas parciales en las 
EDDP elipticas poseen el mismo orden de error.



#APROXIMACION DE FUNCIONES 

-En el metodo de Sples Cubicos debe cumplorse que Sj'(Xj)=S'j+1(Xj+1). F
Debe cumplirse que Sj'(Xj)=S'j+1(Xj).

-Una de las condiciones para determinar los coeficientes de los polinomios aproximantes por Splines Cubicos es que se cumpla que 
So''(Xo)=f''(Xo) y Sn''(Xn)=f''(Xn). F
Las condiciones que se utilizan para determinar los coeficientes de cada spline son las condiciones de frontera libre o la de frontera sujeta.
La ultima de ellas plantea que: S''(Xo)=S''(Xn)=0 

-El grado del polinomio aproximante del metodo de aproximacion por minimos cuadrados esta determinado por la cantidad de puntos dato. F
El grado del polinomio aproximante en minimos cuadrados no depende de la cantidad de puntos del problema, sino que su valor puede ser cualquiera
que elija el usuario.

-Dados n+1 puntos equiespaciados pueden hallarse n poliniomios interpolantes. F
Dados n+1 puntos equiespaciados el polinomio interpolante que pase por todos ellos es unico y de grado n

-Minimos cuadrados afirma que para encontrar el polinomio de aproximacion se debe minimizar la suma de los cuadrados de las distancias entre
pn(Xi) y f(Xi). V

-El polinomio interpolante de Lagrange usa n-1 diferencias ascendentes cuando se aproxima a n+1 puntos no equiespaciados. F
El polinomio interpolante de Lagrange no utiliza diferencias ascendentes y se utiliza para puntos que estan o no equiespaciados.

-El mejor polinimio de minimos cuadrados es aquel que minimiza el error medio cuadratico. F
El mejor polinomio es aquel que puede minimizar el error medio cuadratico pero que a su vez posee una varianza pequenia, es decir, que el
esfuerzo computacional no sea tan grande.

-El metodo de minimos cuadrados puede ser un buen metodo para calcular un trazador cubico. F
El metodo de minimos cuadrados sirve solo para APROXIMAR funciones, por lo que generalmente la curva aproximante no coincide con la 
aproximada, ya que no es un metodo de interpolacion. En cambio, un trazador cubico sirve oara crear una funcion que interpole un conj de 
puntos dato dado, por lo que el metodo de minimos cuadrados NO SIRVE para eso.

-Los coeficientes de los Spline cubicos deben ser todos distintos de cero. F
No es condicion que algun o todos los coeficientes de un trazador cubico spline sean distintos de cero. De hecho, si es un Spline CUbico
debe cumplir por ejemplo que S''(Xo)=S''(Xn)=0 

#ECUACIONES NO LINEALES

-El metodo de PFS no converge si |g'(x)|>1. F
El PFS siempre converge ya que fuerza el cumplimiento de la condicion suficiente de convergencia para g(x) en donde g(x)=x-lamda*f(x) con 
lamda=1/|f'(x)max|

-El metodo de PFS no precisa que se cumpla |g'(x)|<1 en la cercania de la raiz. F
El metodo de PFS por mas de que fuerce la condicion suficiente de convergencia precisa que |g'(x)|<1 en el intervalo que contiene a la raiz. 
Esta es justamente la condicion que se utiliza para hallar la expresion de lamda en g(x)=x-lamda*f(x)

-El metodo de biseccion permite hallar cualquier raiz multiple de un polinomio siempre que sea real. F
Ademas de ser real, debe ser de multiplicidad impar para que se cumpla el teorema de Bolzano

-Si la tangente de la funcion en el extremo del intervalo en que es minima no intersecta al eje x dentro del intervalo significa que no existe
una raiz en dicho intervalo. F
NO SE CUMPLEN LAS COND DE CONVERG PERO ESO NO QUIERE DECIR QUE NO EXISTA LA MATRIZ???????????????????????

-No es posible hallar la solucion de una ecuacion no lineal por medio del metodo de biseccion si en algun momento durante el proceso
se verifica que f((a+b)/2)=0. F
Si f((a+b)/2)=0 significa que X=(a+b)/2 es raiz de la ecuacion no lineal

-La funcion g(x)=x**3+x**2-2*x-3 permite hallar una raiz de f(x)=x**3+x**2-3*x-3 con el metodo de Punto Fijo en el intervalo [1.5;2]. F

-No es posible calcular raices complejas por el metodo de biseccion. V
El metodo de biseccion permite hallar raices reales cumpliendo con el teorema de Bolzano. El metodo de Newton permite hallar raices complejas

-Es posible calcular raices complejas con el metodo de Newton. V

-El metodo de biseccion posee una formula para el error prospectivo y otra para el retrospectivo. V
???/

-En el algoritmo del calculo de Newton para una ecuacion no lineal f(x)=0 se calcula la funcion f(x) y su derivada primera en X0
por iteracion. V

-El metodo de Punto Fijo para ecuaciones no lineales posee convergencia lineal. V?????????????????????????????/

-Elmetodo de Punto FIjo sistematico para ecuaciones no lineales posee convergencia asegurada. V

-Para estimar raices de f(x)=0 ambos metodos Newton y Punto Fijo poseen un esquema iterativo de la forma Xn+1=g*Xn. V

-El metodo de biseccion se detiene cuando cuando se cumple que |f(Xi)|es menor o igual a una cota de error establecida previamente. F
Se detiene cuando se cumple que (b-a)/2<=error siendo a y b los extremos de cada sub intervalo en donde se encuentra la raiz



#SISTEMAS DE ECUACIONES NO LINEALES

-Una de las ventajas del metodo de Newton para sistemas sobre el metodo de Punto Fijo es que sus resultados no son afectados, aun cuando
el determinante de la matriz jacobiana sea nulo. F
Tanto para Newton como para Punto Fijo el determinante del Jacobiano debe ser distinto de cero.

-El metodo de PF diverge porque la matriz jacobiana en Xo es singular. V
Si en el proceso de calculo de ^ resultara que f'(Xo) (matriz jacobiana) es singular, debera elegirse un nuevo valor de Xo de forma tal que
se verifique que el determinante de ^ es distinto de cero.

-El metodo de Newton modificado necesita por lo general mas iteraciones que el metodo de Newton para obtener una solucion con la misma
exactitud. V ???????????

-El metodo de Newton modificado para sistemas de ecuaciones no lineales puede diverger si el punto de partida esta alejado de la solucion. V
??????????///

-La diferencia entre el 0 verdadero y el 0 perturbado de un polinomio es independiente de la diferencia entre los coeficientes entre los coef
verdadero y perturbado del polinomio monico. F
????????????????La maxima diferencia entre el 0 verdadero y el 0 perturbado es proporcional a la diferencia entre los coeficientes verdadero y perturbado 
del polinomio monixo, segun la formula del modulo que tiene a z y z'

-Existe un metodo de resoluciones de sistemas de ecuaciones no lineales que requiere para su aplicacion que la matriz jacboiana no sea 
singular. V ???????????????????//

-El metodo de Newton modificado para sistemas de ecuaciones no lineales que aproxima por diferencias finitas puede diverger si los ordenes
de error de las diferencias utilizadas son diferntes entre si. F
El metodo de Newton modificado usa diferencias ascendentes para las derivadas parciales involucradas en su desarrollo. Como usa un solo tipo
de diferencias ascendentes el error en todas ellas es de O(h). El metodo puede diverger pero no por la razon del enunciado.
?????????/

-El metodo de deflacion para polinomios puede aplicarse tanto para raices reales como para complejas. V 
??????????/

-El metodo de deflacion para polinomios solo puede aplicarse al caso de raices reales. F
Tambien puede ser aplicado a raies complejas, la condicion que se debe cumplir en ambos casos es que las raices se encuentren proximas entre si
?????????????????????????

-Las raices de polinomios calculadas utilizando el metodo de deflacion vienen en precision de las calculadas.?????????????????/

-Perturbar los coeficientes del polinomio monico no afecta el numero de raices reales del mismo. ???????????????????????????????///

-Cuando se estudia la sensibilidad de polinomios es posible estimar cuanto se modifica el valor de una raiz en particular. V
??????????????

-El metodo de Newton modificado para sistema de ecuaciones no lineales puede diverger, porque los ordenes de error de ls diferencias
utilizadas son diferentes entre si. F
Puede diverger porque no se paret de un punto muy cercano a la solucion.

#INTEGRALES

-El error global de la integral obtenida por 3/8 de Simpson es mayor que el correspondiente a 3/8 de Simposon. V

-No es posible calcular el valor de la integral numerica de un conjunto de 25 puntos utilizando unicamente el metodo de Romberg. F
Si es posible, si se aplica ROmberg cada 5 puntos ya que cumple con la condicion de que se utilice el metodo en una cantidad 2**n+1 veces,
y de esta forma se aplica Romberg 5 veces

-El metodo de 1/3 de Simpson resuelve numericamente el valor de una integral aproximando cada intervalo con un polinomio obtenido por
minimos cuadrados. F
1/3 y 3/8 de Simpson aproximan cada intervalo con un polinomio obtenido por Newton que es interpolante.

-La integral obtenida por  el metodo de Romberg es poco exacta ya que utiliza el metodo de los trapecios. F
Si bien el metodo de Romberg utiliza trapecios para caluclar la integral numerica, se aplica luego la extrapolacion de Richardson de forma
reiterada para mejorar la estimacion previa.

-No es posible calcular el valor de la integral numermica por el metodo de Romberg si los puntos dato tienen valores negativos. F
Los valores negativos no afectan de ninguna manera al calculo de la integral por Romberg, tanto en la estimacion inicial por trapecios
como en las extrapolaciones siguientes.



















-


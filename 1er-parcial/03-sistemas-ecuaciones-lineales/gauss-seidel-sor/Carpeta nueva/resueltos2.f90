#SISTEMAS DE ECUACIONES LINEALES

#El metodo de Jacobi converge mas rapido que Gauss Seidel solo si el sistema es estrictamente diagonalmente dominante. F
!FALSO
Gauss Seidel convege mas rapido ya que realiza menos iteraciones, utiliza los valores de la misma iteracion

#El metodo de Thomas resuelve sistemas lineales con matrices ralas. F
!FALSO
El metodo de Thomas resuelve sistemas de ecuaciones lineales con matrices que son tridiagonales, no con aquellas que tengan muchos elementos 
0. 

#El metodo de Gauss Jordan puede no converger si la matriz no es estrictamente diagonalmente dominante. V
!VERDADERO
Que la matriz sea estrictamente diagonalmente dominante es condicion suficiente pero no necesaria para asegurar la convergencia del 
metodo.

#El metodo de refinamiento iterativo se utiliza para mejorar los resultados obtenidos por Gauss Seidel. F
!FALSO
EL refinamiento itertivo se utiliza para mejorar los resultados que se obtienen cuando se resuelve un sistema de ecuaciones lineales con
metodos directos tales como Gauss, Gauss Jordan, Thomas y Crout

#La inestabilidad de un sistema es directamente proporcional a las normas de la matriz y de su inversa. V


#El metodo de sobre relajacion se utiliza para acelerar la convergencia. V
!VERDADERO

#EL metodo de THomas es una adaptacion del metodo de Gauss para matrices triangulares. V
!VERDADERO
si triangulares significa que todos sus elementos son cero menos los de su diagonal.

#El metodo de Factorizacion de Crout permite resolver un sistema de ecuaciones lineales en forma exacta.F
!FALSO
No es exacta debido a que se esta resolviendo un sistema de ecuaciones lineales con una solucion de tipo numerica y no analitica, y 
considerando esto ultimo entonces existen errores de redondeo y de propagacion de error en operaciones aritmeticas 
que hacen que la solucion no sea exacta.


#Los metodos de factorizacion LU requieren de un espacio mayor que el de la matriz original para poder almacenar matrices resultantes. F
!FALSO
Justamente una de las ventajas de este metodo es que economiza el espacio de almacenamiento. No es necesario guardar los ceros de
las matrices triangulares e incluso puden omitirse los 1 de U1.


#Perturbar los coeficientes de un polinomio puede afectar al numero de raices del mismo. F
!FALSO
Perurbar los coef de un polinomio puede afectar al valor de las raices del mismo pero no la cantidad de raices que este posea


#El metodo de Gauss Seidel converge solamente si la matriz es estrictamente diagonalmente dominante. F
!FALSO
Para el metodo de Jacobi si la matriz es estrictamente diagonalmente dominante se puede asegurar la convergencia. Pero si no lo fuera, no se 
podria asegurar nada sobre la convergencia del sistema de ecuaciones lineales.

#Si se perturban solo los coeficientes de la matriz del sistema, el error relativo de la solucion es inversamente proporcional a la norma 
#de la matriz del mismo. F
!FALSO
Si se perturban solo los coeficientes de la matriz de un sistema y se conoce el valor del numero de condicion de ese sistema, entonces de la
siguiente ecuacion:
||deltaX||/||X||<=cond(A)*||deltaA||/||A|| se puede deducir que el error sera proporcional al error relativo del sistema 

#Si se perturba solo el vector de terminos independientes de un sistema, el error relativo de la solucion es directamente proporcional a 
#la norma de la inversa de la matriz del mismo. V
!VERDADERO

#No es posible aplicar la factorizacion LU1 para invertir una matriz. F
!FALSO
Si es posible ya que con la factorizacion de Crout se escribe a la matriz como producto de dos matrices por separadas para luego llegar
al vector solucion. Si se implementa en el proceso la matriz identidad se podrian ir obteniendo por filas la matriz inversa.

#El metodo de Jacobi no converge si la matriz es estr.diag.dom. F
!FALSO
Que la matriz sea estr.diag.dom es una condicion suficiente pero no necesaria para que el metodo de Jacobi converja.
?????? si lo hace

#El metodo de Gauss Seidel calcula el nuevo valor de la iteracion k utilizando el valor de la iteracion k+1. F
!FALSO
Gauss Seidel al ser una mejora de Jacobi calcula los nuevos valores de la iteracion k+1 utilizando los valores de la iteracion k y 
la iteracion k+1. 



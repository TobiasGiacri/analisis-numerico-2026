<!-- Source: grupo 5 c5.pdf -->

<!-- Page 1 -->

GRUPO 5 (C5): Revisión del intento                                                                                  Page 1 of 5




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 5 (C5)




        Comenzado el miércoles, 9 de diciembre de 2020, 14:30
                Estado    Finalizado
         Finalizado en    miércoles, 9 de diciembre de 2020, 15:33
              Tiempo      1 hora 3 minutos
            empleado
           Calificación   14,00 de 40,00 (35%)




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 2 -->

GRUPO 5 (C5): Revisión del intento                                                                                            Page 2 of 5



    Pregunta 1
                   En el proceso de llenado de un tanque de almacenamiento, se obtuvieron las siguientes mediciones de volumen
    Finalizado
                   en función del tiempo:
    Puntúa 14,00
    sobre 20,00




                   a) Sabiendo que el proceso de llenado es a velocidad aproximadamente constante, calcule la velocidad de
                   llenado promedio (pendiente de la recta) y el volumen inicial de líquido (ordenada al origen). Reporte el
                   polinomio obtenido, método utilizado justificando su elección y de ser posible, una medida de la calidad del
                   ajuste.
                   b) Luego calcule el error absoluto entre el polinomio hallado en a) y el polinomio interpolante en los tiempos 3 y
                   12 minutos. Indique método utilizado justificando la elección y explique el valor del error.
                   c) Responda V o F justificando su elección:
                   - al interpolar puntos con el método de splines, obtengo el mismo polinomio que al hacerlo con los otros
                   métodos de obtención de polinomios interpolantes dados en la materia.
                   - el polinomio interpolante hallado por mínimos cuadrados es idéntico al hallado por Lagrange.




                   a) Velocidad de llenado promedio: 4.288 lt/min

                   Volumen inicial: 2.53 lt
                   Polinomio obtenido: f(x)=2.5336 + 4.288 * X

                   Dado que estamos analizando medidas físicas, que son datos que podrían contener errores sustanciales, la
                   interpolación polinomial no es apropiada. Es por esto que elegí utilizar el método de mínimos cuadrados, donde
                   puedo obtener la función de aproximación que ajusta a la tendencia de los datos sin tener que coincidir
                   necesariamente en los puntos (o en todos ellos). Como es un modelo sencillo, opté por un polinomio de grado
                   bajo.
                   La calidad del ajuste la podemos ver con el RMS, el cual resultó ser de 2.429; y la variancia de 8.2646

                   b) Obteniendo un polinomio interpolante por medio de lagrange:
                   P(3)=12.17508
                   P(12)=60.599
                   Los valores obtenidos para el polinomio calculado en el inciso anterior son:

                   f(3)=15.3976
                   f(12)=53.9896

                   Error absoluto (3min)= |12.17508 - 15.5976| = 3.42252

                   Error absoluto (12 min)= |60.599 - 53.9896| = 6.6094

                   Podemos observar que hay una gran diferencia entre los valores obtenidos por un método y el otro. Esto se debe
                   a que cuando uno aproxima por interpolación polinomial, se busca que la función que ajuste pase por todos los n
                   dato y nos da el único polinomio de grado n-1. Al tener muchos datos como sucede en problemas físicos y
                   químicos, esto lleva a que el grado del polinomio sea muy elevado, y con ello tambien el error. Al estar
                   interpolando por Lagrange el error tiene la forma de :

                   Error=f^(n+1)*(e(x)) * (x-x0)*(x-x1)*.....*(x-xn)/(n+1)!
                   Como podemos observar, el error contiene un producto de n+1 términos.

                   Es por esto, que ante un problema de este estilo es preferible mínimos cuadrados.

                   c)

                   -al interpolar puntos con el método de splines, obtengo el mismo polinomio que al hacerlo con los otros métodos
                   de obtención de polinomios interpolantes dados en la materia.

                   Falso. Al interpolan con el método de splines se pueden obtener polinomios de menor grado que al hacerlo con
                   los otros métodos de obtención de polinomios interpolantes. El grado del polinomio en los otros métodos
                   (Lagrange o Taylor) esta dado por la cantidad de puntos - 1; en cambio en splines es independiente del número
                   de puntos dato.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 3 -->

GRUPO 5 (C5): Revisión del intento                                                                                                Page 3 of 5



                    - el polinomio interpolante hallado por mínimos cuadrados es idéntico al hallado por Lagrange.
                    Falso. El polinomio interpolante hallado por Lagrange siempre va a estar determinado por el número de puntos
                    dato que se tienen (n), siendo el grado el polinomio =n-1. En cambio, con mínimos cuadrados se puede elegir
                    cualquier grado del polinomio siempre y cuando grado del polinomio <=n +1. Para determinar qué grado ajusta
                    mejor a los datos que tenemos nos fijamos el que tenga menor varianza.



                    Comentario:
                    a) bien 8/8
                    b) algo incompleto pero bien. 4/6
                    c1) regular
                    c2) mal 2/6



    Pregunta 2
                    Dada la siguiente integral definida:
    Sin contestar

    Puntúa como
    20,00



                    donde              es el numero aureo y

                    a) Calcule la integral entre 0 y un valor grande (que cumpla la cota) utilizando los métodos de Simpson 1/3 y
                    trapecios. Para cada una asegure obtener la solución con un error de 0.01 y recuerde indicar también el valor que
                    utilice como límite superior de integral (donde esta el infinito). Reporte paso h utilizado, analice los resultados
                    obtenidos y conéctelos con los conceptos de la materia.
                    b) Al integrar entre 0 y 256 por el metodo de Romberg:
                    - determine la cantidad de trapecios máxima que puede utilizar con un h=1 y resuelva la integral.

                    - seleccione una cantidad de trapecios menor al inciso anterior y recalcule la integral. Analice los resultados y
                    relacionelos con los temas de la materia.




                                                  Ir a...
       ◄ GRUPO 5 (C4)                                                                                                  GRUPO 5 (C6) ►
                                                   IR

                                                                                                                                         




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

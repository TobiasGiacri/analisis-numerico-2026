<!-- Source: grupo 5 c6.pdf -->

<!-- Page 1 -->

GRUPO 5 (C6): Revisión del intento                                                                                  Page 1 of 6




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 5 (C6)




        Comenzado el viernes, 11 de diciembre de 2020, 17:02
                Estado    Finalizado
         Finalizado en    viernes, 11 de diciembre de 2020, 18:04
              Tiempo      1 hora 2 minutos
            empleado
               Puntos     17,00/20,00
           Calificación   21,25 de 25,00 (85%)




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 2 -->

GRUPO 5 (C6): Revisión del intento                                                                                                 Page 2 of 6



    Pregunta 1
                   Dado la siguiente ecuación:
    Finalizado

    Puntúa 17,00
    sobre 20,00
                   a) Hallar las dos primeras raíces mayores a cero con una exactitud de 1E-4. Indique método utilizado justificando
                   su elección. Transcriba las ultimas 3 iteraciones del método. Cual es el error de f(x) en dicha solución?
                   b) Dada la siguiente ecuación:



                   Halle la primer raiz positiva por el método de bisección y Newton. Asegure un error en x de 1E-4. Reporte para
                   ambos metodos el error en f(x) y las ultimas 3 iteraciones. Compare y analice los resultados obtenidos,
                   relacionándolos con los conceptos de la cátedra.
                   c) Responda con sus palabras.
                   c1) Explique las diferencias entre el método de punto fijo y punto fijo sistemático.
                   c2) Cual es la diferencia en la implementación del código entre el método de Newton y punto fijo sistemático?
                   c3) Como debe ser la función g(x) para que el método de punto fijo converja?




                   a) Primera raíz mayor a cero: 0.8852227425, con un error de 0.0000631651.
                   Las últimas 3 iteraciones fueron:

                        x                   e
                   0.8851231139 0.0008644657

                   0.8852015405 0.0002336131
                   0.8852227425 0.0000631651

                   Segunda raíz mayor a cero: 1.3913276708, con un error de 0.0000577683.
                   Las últiamas 3 iteraciones fueron:

                       x                e
                   1.3913071784 0.0004622625
                   1.3913388888 0.0001632565

                   1.3913276708 0.0000577683

                   Para la realización del ejercicio utilicé el método de Newton. Para la elección del mismo tuve en cuenta que un
                   método abierto (newton, punto fijo y punto fijo sistemático) converge más rápido que un método cerrado
                   (bisección). Entre los métodos abiertos, descarté el de punto fijo dada la complejidad para buscar la función g(x)
                   que converja. Entre punto fijo sistemático y newton, decidí optar por newton porque es más eficiente que punto
                   fijo sistemático, porque al tomar la derivada primera en cada punto en vez de calcular la constante lambda con la
                   derivada máxima del intervalo como hace punto fijo sistemático, el método de newton se va ajustando paso a
                   paso y permite que converja mas rápido.
                   Teniendo en cuenta que el error que utiliza el programa es de dos veces la tolerancia, la tolerancia que utilicé fue
                   de 0.00005, y los valores iniciales utilizados fueron elegidos para que permitan la convergencia del método (0.5 en
                   el primer caso y 1.5 en el segundo).

                   Si no tuviese a disposición la utilización de internet que me permite calcular la derivada de una función compleja,
                   hubiese seleccionado el método de bisección.

                   b) Bisección:

                   Tomando un intervalo de 0 a 1 con un error de 1E-4, el número de iteraciones de 13. Los resultados de las últimas
                   3 iteraciones son:

                        Ai                  Bi          (ai+bi)/2

                   0.9072265625 0.9082031250 0.9077148438

                   0.9072265625 0.9077148438 0.9074707031

                   0.9072265625 0.9074707031 0.9073486328
                   El valor de la primera raíz aproximada en la iteración 13 es de 0.9073486328. Con una cota de error de
                   |1-0|/2**13=0.000122



                   Newton:

                   Utilizando un valor inicial de 1 y una tolerancia de 0.00005 (teniendo en cuenta que error=2*tol), la raíz se
                   encontró con una menor cantidad de iteraciones, pero con mayor error que en el caso anterior.

                   La raíz encontrada fue de 0.9074688431 con un error de: 0.0042913230.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 3 -->

GRUPO 5 (C6): Revisión del intento                                                                                                Page 3 of 6



                 Las únicas dos iteraciones realizadas fueron:
                        x                  e
                 0.9084684891 0.0001000000

                 0.9074688431 0.0042913230
                 Como podemos observar la diferencia entre las dos raíces calculadas fue de: 0.00012. Lo que nos da una idea de
                 que por métodos completamente distintos es posible de llegar a los mismos resultados aproximados. El método
                 de bisección se basa en una búsqueda incremental en la que se divide el intervalo siempre a la mitad y situando a
                 la raíz en el punto medio del subintervalo donde ocurre un cambio de signo. El proceso se repite reiteradas veces
                 hasta obtener una mejor aproximación. Por medio del error prospectivo podemos conocer la cantidad de
                 iteraciones necesarias para mantener el error dentro de una cota determinada, y con el error relativo porcentual
                 hacemos que el programa corra hasta que e sea menor a un valor previamente fijado. En cambio, con newton se
                 parte de la serie de taylor, y se busca la raiz trazando la tangente de la curva desde el punto [xi,f(xi)]. En general, el
                 punto donde la tangente corta al eje x representa la aproximación de la raíz. El programa utiliza el mismo calculo
                 del error relativo porcentual que en el caso anterior como criterio de terminación del mismo, pero la velocidad de
                 convergencia esta expresada por Ei+1=O(Eo^2). De esta forma, el error es proporcional al cuadrado del error
                 anterior. Esto se obtiene a partir del desarrollo de taylor, desde donde parte este método.
                 Dependiendo la complejidad de la función, y de las herramientas que uno disponga, en ocasiones va a ser más
                 útil aplicar un método que otro. Siempre teniendo en cuenta que en el intervalo utilizado las funciones cumplan
                 con las condiciones de convergencia.
                 c1) Tanto el método de punto fijo como punto fijo sistemático son métodos abiertos. Esto quiere decir que sólo
                 requieren un valor de inicio o un par de ellos, pero que no necesariamente encierran a la raíz. Es por esto, que en
                 algunas ocasiones los métodos abiertos divergen y se alejan de la raíz verdadera, y en otros casos convergen, y
                 cuando lo hacen son mucho más rápidos que los métodos cerrados (como el de bisección que hay que darle un
                 valor inicial y final que encierre a la raíz).

                 En el método de punto fijo, se lleva una función f(x)=0 a la forma g(x)=x, despejando una de las x de la ecuación
                 para aplicar un esquema iterativo que consiste en: Xi+1=g(Xi). El cual, va a converger a la solución si la función g
                 (x) cumple con la condición de convergencia, que consiste en: si g(x) y g'(x) son continuas en un intervalo
                 alrededor de una raíz de la ecuación g(x)=x y se cumple que |g'(x)|<1 para todo el intervalo, entonces Xi converge
                 hacia la raíz.
                 Como de la función f(x) se puede llegar a distintas formas g(x)=x, algunas de ellas podrán converger y otras no, y
                 al tornarse complicado en ocasiones encontrar la forma que converja, existe una mejora a este método llamada
                 punto fijo sistemático. Este se basa en forzar el cumplimiento de la condición de convergencia para la función g
                 (x), tomando esta ahora la forma de: g(x)=x-lambda *f(x). Con esto se busca determinar el valor de lambda para
                 que la función g(x) cumpla con la condición de convergencia, siendo este valor: lambda=1/f'(x)max.

                 En conclusión, la fórmula de la ecuación g(x) queda distinta entre los dos casos; y el método de punto fijo puede
                 converger o no, lo cual no nos asegura que podamos encontrar la raíz si la función g(x) propuesta no fue la
                 adecuada. En cambio, con punto fijo sistemático se fuerza a la ecuación g(x) a ser convergente para que sea
                 posible encontrar la raíz.

                 c2) En cuanto a la escritura e implementación del código fortan, la diferencia entre el método de Newton y el de
                 punto fijo sistemático radica en cómo se calcula el cambio en x.
                 Siendo en newton:
                 DO WHILE ((error >= tol) .AND. (iter <= max_iter))

                 x = x - f(x) / df(x)

                 WRITE(*, '(I5, 2F15.10)'), iter, x, f(x)

                 error = abs(f(x))

                 iter = iter + 1

                 END DO

                 y en punto dijo sistemático:

                 DO WHILE ((error >= tol) .AND. (iter <= max_iter))
                 x = x - lambda*f(x)

                 WRITE(*, '(I5, 2F15.10)'), iter, x, f(x)

                 error = abs(f(x))

                 iter = iter + 1

                 END DO

                 Siendo lambda: lambda=1/maxDeriv(a,b). (Es importante tener en cuenta que maxDeriv es la derivada máxima
                 relativa del intervalo, respetando el signo de la misma. También hay que tener en cuenta de tomar un intervalo
                 donde la derivada primera no cambie de signo).




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 4 -->

GRUPO 5 (C6): Revisión del intento                                                                                                  Page 4 of 6



                   En conclusión, vemos que la única diferencia entre los dos está en que en newton la función f(Xi) se divide por
                   f'(Xi) en cada valor (para cada iteración) y en punto fijo sistemático se divide a f(Xi) por f'(x)max, formando lambda
                   que es una constante.
                   Esto lo podemos entender por el hecho de que en punto fijo sistemático con esa ecuación se busca forzar a que
                   la función sea convergente, y con newton nos muestra la lógica que sigue detrás de ese planteo, el cual consiste
                   en que: Si el valor inicial para la raíz es Xi, entonces es posible trazar la tangente de la curva desde el punto [Xi,f
                   (Xi)]. Y en general, el punto donde la tangente corta al eje x, se obtiene una aproximación de la raíz: Xi+1=f
                   (Xi)/f'(Xi).
                   Esta diferencia entre los métodos permite que el de newton converja más rápido, ya que al tomar el valor de la
                   derivada en cada punto en vez de una constante se va ajustando mejor.
                   c3) Para que el método de punto fijo converja, la función g(x) y su derivada primera deben ser continuas en un
                   intervalo alrededor de la raíz de la ecuación g(x)=x, y se tiene que cumplir que |g'(x)|<1.




                   Comentario:
                   a) muy bien, igual yo hubiese usado biseccion, solo para no pasar esa derivada a la funcion, es muy probable
                   errarle, cosa que no te ocurrio a vos. 7/7
                   b) En ningun caso el error en x fue menor a 1E-4. 4/7
                   c) Muy bien 6/6




                                                 Ir a...                                               Inscripción 2do. Parcial - 2do.
      ◄ GRUPO 5 (C5)
                                                  IR                                                       Cuatrimestre 2020 ►

                                                                                                                                            




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

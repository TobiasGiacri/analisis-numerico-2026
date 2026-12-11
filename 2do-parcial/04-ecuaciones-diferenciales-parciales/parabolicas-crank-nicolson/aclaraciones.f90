Program aclaraciones

!diferencia ascendente :delta Temp/delta tiempo = t sub i a la j+1 - T sub i a la j dividido delta t
!para puntos equiespaciados newton asc y desc, y metodo directo
!coeficientes de lagrange se calculan a mano si no hay puntos para interpolar, numerador: todos los x menos el evaluados, denominador: el x evaluado menos todos los otros
!Los coeficientes que devuelven los programas de Newton hay que dividirlos por el correspondiente factorial(menos el primer que queda asi)
!y por la expresion de s, siendo s= x-x0 dividido la distancia entre los puntos. El xn de las s siempre en un numero menos que el factorial
!EN cubico spline, xj es el de los puntos originales, el mismo para cada polinomnio. REcordar que A debe coincidir con los puntos. 
!n-1 ponimonios para n puntos. Metodo mas suave y exacto
!EN ecuaciones no lineales, siempre estan igualadas a cero las funciones. SI es dificil despejar una x, 
    !no usar pf. El mas exacto es Newton
!elegir grado en cuadrados minimos, dependiendo de la varianza. recordar que m es cantidad de puntos y n es el grado en la formula. Es el unico polinomnio aproximante
!EN EDDP, recordar que t es (j-1)dt y x es (i-1) dx 
!r es igual en explicito e implicito. implicito converge para cualquier r
!tomar mayor cantidad de nodos que lo que me piden luego de calcular para los valores indicados en elipticas 
    !si me piden isotermas
!formatos de archivos. ELipticas: x,y,temperatura. Prabolicas: primer columna tiempo, las otras temperatura 
    !en funcion de x. 
!Hiperbolicas: primer columna tiempo, dsp desplazamiento vertical en funcion de x
!controlar en los archivos valores coeherentes. iteraciones temporales= tiempo al que se quiere llegar / delta t
!los coeficientes que devuelve newton asc y desc es= coef1+coef2*s+coef3/2!*s*(s-1)+...
!discretizaciones es parabolicas son ambas centradas, una en tiempo (indice j), otra en espacio(indice i)

End program

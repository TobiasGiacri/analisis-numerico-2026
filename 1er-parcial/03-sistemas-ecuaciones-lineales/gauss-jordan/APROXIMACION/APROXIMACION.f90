APROXIMACION
  no se conoce la funcion en todos los puntos, o es dificil de evaluar. se busca 
  una funcion que se pueda aproximar a la funcion real
  si la funcion tiene la propiedad de ser continua en un intervalo finito, puede ser
  aproximada por un polinomio.
  problema: que criterio tomar para determinar las ctes del polinomio
  
  LAGRANGE
  para nodos equiespaciados o no. 
  error en la interpolacion: restringido a funciones cuyas derivadas tengan cotas conocidas
  el polinomio de lagrange de grado n usa informacion en los diferentes numeros
  x0,x1,...,xn en vez de (x-x0)**n, por lo que su formula de error contiene un 
  producto de n+1 terminos
  
  INTERPOLACION CON DIF FINITAS
   ASCENDENTES
     para nodos equiespaciados, s=(x-x0)/n
   DESCENDENTES
     los coeficientes son los del final de cada columna en la tabla
     
  SPLINE
    la naturaleza oscilatoria de los polinomios de grado alto le hace perder 
    efectividad, se divide el intervalo y se construye un poliinomio dif en
    cada subintervalo
    pasa por los puntos y se adapta a la forma que delimiten, los pol resultantes
    suelen ser de grado bajo
    para construirlo se aplican las condiciones de su definicion (formula)
    
  CUADRADOS MINIMOS
    no pasa por los puntos
    se dispone de varios polinomios aproximantes, se elige el grado del polinomio
    se debe elegir aquel en el que la varianza es minima
    desv: al cambiar el polinomio aproximante se debe resolver un sistema distinto
          para n grande sistema inestable
          el polinomio puede no coincidir con ninguno de los puntos
          

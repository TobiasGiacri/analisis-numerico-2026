INTEGRACION
  la integral no tiene antiderivada explicita, la antiderivada tiene valores
  que no son faciles de calcular, la funcion esta expresada en forma discreta
  
  NEWTON CORTES
    aproximar por un polinomio interpolante los puntos de la funcion f(x) y
    luego integrar.el rango de ajuste del polinomio no tiene que coincidir si o si
    con el intervalo de integracion. grados bajos mejor ajuste y menor error de
    redondeo
    
    FORMULAS CERRADAS
     los extremos de integracion coinciden con el intervalo,se usan polinomios de 
     grado bajo por la facilidad e inestabilidad de los de grado alto
     
     TRAPECIOS (n=1)
       simples: dados dos puntos, se los une con un polinomio interpolante de newton
       de grado uno (lineal) 
       compuestos: realizar subintervalos y aplicar trap simple en cada uno. cant de
       subintervalos+1=can de puntos. cuanto mas trapecios, mejor estimacion 
     
     1/3 SIMPSON (n=2)
       simple: polinomio grado 2 (parabola). y1 es un punto intermedio y la integral
       final tiene un punto mas por ser una parabola
       compuesta: se divide el intervalo en un numero impar de puntos equiespaciados
       h=(b-a)/n   n=cant subint  n/2=cant parabolas
       
     3/8 SIMPSON (n=3)
       simple: error similar al de grado 2, un poco mayor: pasa con todas las 
       formulas de orden par con las de orden impar que les sigue, por lo que las
       mas utiles son las de orden par.
       compuesta: intervalo subdiv en un numero de intervalos multiplos de 3
       no se obtienen mejores significativas con el anterior como para justificar 
       los esfuerzos de calculo
       
    FORMULAS ABIERTAS
     el intervalo no coincide con los extremos de integracion. emplean puntos equiespaciados
     pero no requieren valores funcionales en los extremos de integracion
     
     ROMBERG 
       mas restrictivo, utiliza la regla de los trapecios para una primera aproximacion
       y luego se aplica el proceso de extrapolacion de richardson para corregir las
       aproximaciones
       Ireal = In1+En1 = In2+En2 
         En2=(n1/n2)**2.En1

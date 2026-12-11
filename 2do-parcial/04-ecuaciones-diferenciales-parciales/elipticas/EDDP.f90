!EDDP
 involucran una funcion de mas de una variable independiente y sus derivadas parciales
 ELIPTICA: problemas independientes del tiempo
 PARABOLICA: distribucion de T
 HIPERBOLICA: sistemas vibrantes. posiciones y velocidades iniciales. 
  !METODO DE DIFERENCIAS FINITAS
    Reemplaza las derivadas parciales por sus aproximaciones como diferencias 
    finitas. el intervalo en x esta subdividido en n partes iguales de longitud 
    h, y en intervalo en y en m partes iguales de longitud k. para cada nodo de
    la malla se define la formula de diferencia finita. se desarrolla la serie
    alrededor del punto hacia la izquierda y la derecha donde los terminos impares
    aparecen con el signo cambiado, entonces sumando las expresiones se obtiene una 
    aproximacion a la derivada segunda. restando los terminos se obtiene una 
    aproximacion a la derivada primera
    
    dU2/dx2 (xi,yj)= [U(xi+1,yj)-2U(xi,yj)+U(xi-1,yj)]/h2 - h4
 
  !EDPE 
    Ecuacion lineal, los errores de la solucion usando diferencias varian con h2
    las matrices suelen ser ralas, con matrices de banda lo mejor son los metodos indirectos
    por la reduccion de espacios de almacenamiento y por ende el tiempo de ejecucion
    la velocidad de convergencia depende de los valores iniciales
    se puede usar sobre relajacion: Ui,j(k+1)= Ui,j(k)+w/4.(lo que esta en la hoja de formulas en el parentesis)
   
  !EDPP
    explicito
    condiciones iniciales (temp iniciales) y condiciones de borde.
    si r<1/2 mejora en la exactitud pero aumenta mucho los esfuerzos de calculo modificando
    (disminuyendo) mucho los valores de deltax
    si r>1/2 se vuelve inestable presentando gran crecimiento de errores a medida
    que pasa el tiempo
    implicito
    estable para cualquier valor de r. la temperatura U(i,j+1) no esta directamente
    en terminos de las temperaturas conocidas en un t anterior, sino en funcion de
    temperaturas en puntos adyacentes. entonces se requiere resolver el sistema de 
    ecuaciones simuktaneas en cada paso para cada valor de t.
    
  !EDPH
    d2U/dt2=Tg/w.d2U/dx2
    r=1 implica estabilidad y convergencia
    
   

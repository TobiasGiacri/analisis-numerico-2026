<!-- Source: Ejercicio Resuelto Guía TP N°3 - 1.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                           Guía 3 de Trabajos Prácticos – c1_2020


Temas: Métodos Directos. Método de Triangulación de Gauss - Método de
Diagonalización de Gauss-Jordan – Pivoteo Parcial


Ejercicio 1
   1. Escriba un programa que permita resolver un sistema de ecuaciones lineales
      por los métodos de Gauss y Gauss-Jordan con pivoteo parcial y calcule la
      solución de los siguientes sistemas.




Resolución


Breve introducción
Los métodos directos sirven para la resolución de sistemas de ecuaciones lineales con
el mismo número de ecuaciones que de incógnitas.
Estos métodos están basados en la reducción de la matriz de los coeficientes del
sistema a una matriz triangular superior (o inferior), para a continuación resolver este
último sistema mediante un algoritmo.
Método de Triangulación de Gauss
El método de Triangulación de Gauss consiste en hacer una triangulación superior
mediante la eliminación gaussiana que se logra dividiendo a los elementos por la
diagonal principal.
Para ello se parte de la matriz ampliada del sistema original hasta llegar a una matriz
triangular superior, mediante el uso de expresiones algebraicas.




Ayte. Alumno: Cruces, Joaquín P.                Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                         Guía 3 de Trabajos Prácticos – c1_2020




Obteniendo finalmente una matriz de triangulación superior.
A continuación, se muestra el código en FORTRAN que resuelve lo mencionado
anteriormente:
SUBROUTINE Gauss(A,B,n,A2)
REAL(8) A(n,n),B(n),A2(n,n+1),aux
INTEGER n,i,j,k

A2=A
DO i=1,n
  A2(i,n+1)=B(i)
END DO

DO i=1,n
  CALL PivoteoParcialGauss(A2,n,i)
  DO j=i+1,n+1
    A2(i,j)=A2(i,j)/A2(i,i)
  END DO
  A2(i,i)=1



Ayte. Alumno: Cruces, Joaquín P.              Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 3 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                         Guía 3 de Trabajos Prácticos – c1_2020


  DO k=i+1,n
    aux=A2(k,i)
    DO j=i+1,n+1
      A2(k,j)=A2(k,j)-(aux*A2(i,j))
    END DO
    A2(k,i)=0
  END DO

END DO

DO i=1,n
  DO j=1,n
    A(i,j)=A2(i,j)
  END DO
END DO

DO i=1,n
  B(i)=A2(i,n+1)
END DO


¡Donde A es la matriz, B es el vector de términos independientes y A2 es la matriz
ampliada

Método de Diagonalización de Gauss-Jordan
Este método es una variante del método de Gauss, en el que se buscar llegar a un
sistema de ecuaciones lineales, equivalente al de partida, tal que la matriz de
coeficientes sea diagonal, es decir que los únicos elementos no nulos de la matriz
sean los de la diagonal principal.




Ayte. Alumno: Cruces, Joaquín P.              Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 4 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                       Guía 3 de Trabajos Prácticos – c1_2020




A continuación, se muestra el código en FORTRAN que resuelve lo mencionado
anteriormente:
SUBROUTINE GaussJordan(A,X,B,n,A2)
REAL(8) A(n,n),X(n),B(n),A2(n,n+1),aux
INTEGER n,i,j,k

A2=A
DO i=1,n
  A2(i,n+1)=B(i)
END DO

DO i=1,n
CALL PivoteoParcialGauss(A2,n,i)
  DO j=i+1,n+1
    A2(i,j)=A2(i,j)/A2(i,i)
  END DO
  A2(i,i)=1
  DO k=i+1,n
    aux=A2(k,i)
    DO j=i+1,n+1
       A2(k,j)=A2(k,j)-(aux*A2(i,j))
    END DO
    A2(k,i)=0
  END DO
END DO

DO j=n+1,1,-1
  DO i=j-2,1,-1


Ayte. Alumno: Cruces, Joaquín P.           Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 5 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                           Guía 3 de Trabajos Prácticos – c1_2020


    A2(i,n+1)=A2(i,n+1)-(A2(i,j-1)*A2(j-1,n+1))
  END DO
  DO i=j-2,1,-1
    A2(i,j-1)=0
  END DO
END DO

DO i=1,n
  X(i)=A2(i,n+1)
END DO

¡Donde A es la matriz, B es el vector de términos independientes y A2 es la matriz
ampliada


Tácticas de pivoteo
Las tácticas de pivoteo se emplean para evitar la amplificación de los errores
producidos por trabajar con aritmética finita. Por lo tanto, se busca que los elementos
de mayor valor absoluto se encuentren en los pivotes.
Las estrategias de pivoteo más utilizadas son el pivoteo parcial por filas, o por
columnas y el pivoteo total.
A continuación, se muestra el código en FORTRAN que ejecuta un pivoteo parcial
como lo pide el enunciado:
SUBROUTINE PivoteoParcialGauss(A,n,i)
INTEGER n,h,nuevafila,i
REAL(8) A(n,n+1)
REAL(8) maximo,aux2

maximo=0
DO h=i,n
  IF (abs(A(i,h))>maximo) THEN
     maximo=abs(A(i,h))
     nuevafila=h
  END IF
END DO

DO h=i,n+1
  aux2=A(i,h)
  A(i,h)=A(nuevafila,h)
  A(nuevafila,h)=aux2
END DO

END SUBROUTINE




Ayte. Alumno: Cruces, Joaquín P.                Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 6 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                         Guía 3 de Trabajos Prácticos – c1_2020


Continuando con el ejercicio 1:

Inciso A

Escribiremos al sistema de ecuaciones de forma matricial;

               2 0      0    0                               3
               1 1,5    0    0                              4,5
           𝐴=[                ]                         B=[     ]
               0 −3    0,5   0                             −6,6
               2 −2     1    1                              0,8


Se ingresa la matriz y el vector de términos independientes al programa o por pantalla,
según elección de cada uno.
Recordar que cuando pivoteas las filas de la matriz también se debe hacer en el vector
de términos independientes. (el programa lo tiene en cuenta y lo hace)
Luego del pivoteo nuestro objetivo es reducir esta matriz a una equivalente mediante
el uso de las operaciones llamadas elementales.
Mediante el método de Gauss se obtuvo el siguiente vector solución:
                                           1,5
                                           2,0
                                       X=[     ]
                                           −1,2
                                           3,0
Mediante el método de Gauss-Jordan se obtuvo el siguiente vector solución:
                                           1,5
                                           2,0
                                       X=[     ]
                                           −1,2
                                           3,0
Recuerden siempre a la hora de escribir el resultado en redondear al vector solución
en la misma cantidad de decimales que tiene la matriz original.
Inciso B
Vector solución con ambos métodos:
                                          2,9398
                                          0,0706
                                     X=[         ]
                                         −5,6773
                                          4,3796
Recomendaciones

   •   Una forma de verificar el resultado es reemplazando el vector solución en el
       sistema de ecuaciones lineales y verificando que de lo mismo a ambos lados
       de la igualdad.
   •   Tengan en cuenta que si el pivoteo de la matriz está mal hecho el resultado no
       va a ser el correcto ya que no están minimizando el error de truncamiento.



Ayte. Alumno: Cruces, Joaquín P.               Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 7 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                         Guía 3 de Trabajos Prácticos – c1_2020


Conclusiones
Se observa que el vector solución por ambos métodos da lo mismo. Entonces, uno
podría resolver el sistema de ecuaciones mediante un método y verificarlo con el otro
fijándote si da lo mismo no.




Ayte. Alumno: Cruces, Joaquín P.              Facultad de Ingeniería – UNMdP-2020

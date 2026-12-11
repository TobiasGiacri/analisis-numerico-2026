PROGRAM ejMatriz
IMPLICIT NONE

INTEGER, PARAMETER :: orden = 3 ! ORDEN DE LA MATRIZ 
REAL(8), DIMENSION(orden,orden) :: A
REAL(8), DIMENSION(orden) :: v

!Inicializo valores en el vector
v(1) = 1.
v(2) = 2.
v(3) = 3.


CALL IngresaMatriz(A)
CALL MultiplicarMatriz(v,A)
CALL CalculaNorma(A)

CONTAINS 

!Creo esta subrutina para tener un ejemplo de matriz que mostrar
SUBROUTINE IngresaMatriz(a)
  REAL(8), DIMENSION(orden,orden) :: a
  a(1,1) = 2. ;  a(1,2) = 3. ;  a(1,3) = -1. ;  
  a(2,1) = 4. ;  a(2,2) = -1. ;  a(2,3) = 2. ;
  a(3,1) = 1. ;  a(3,2) = 2. ;  a(3,3) = 1. ;
END SUBROUTINE IngresaMatriz

SUBROUTINE CalculaNorma(A)
  INTEGER :: i, j
  REAL(8) :: maxi, suma
  REAL(8), DIMENSION(orden,orden) :: A

  maxi = -99999.
  DO i = 1, orden
    suma = 0.
    DO j = 1, orden
      suma = suma + ABS(A(i,j)) !Sumo todos los valores absolutos de la fila
    END DO
    maxi = MAX(suma,maxi) !Me quedo con el maximo valor obtenido
  END DO
  WRITE(*, '(A, F10.4)') "Norma de la matriz: ", maxi
END SUBROUTINE CalculaNorma

SUBROUTINE MultiplicarMatriz(v,A)
  INTEGER :: i
  REAL(8), DIMENSION(orden,orden) :: A
  REAL(8), DIMENSION(orden) :: v
  
  IF(SIZE(v)== SIZE(A,DIM=1))THEN !verico que el tamano del vector coincida con la cantidad de filas de la matriz
     DO i = 1, orden 
       A(i,:) = A(i,:)*v(i) !multiplico los valores de cada fila por el calor correspondiente en el vector
     END DO
  ELSE
     WRITE (*,*)'El tamano del vector no coincide con la cantidad de filas en la matriz' 
  END IF
END SUBROUTINE MultiplicarMatriz

END PROGRAM

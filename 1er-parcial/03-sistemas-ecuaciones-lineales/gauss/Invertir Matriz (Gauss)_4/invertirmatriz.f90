!########### MODIFICACION DEL PROGRAMA ###########
!	-Cambiar el orden de la matriz
!	-Ingresar la matriz

PROGRAM metodos_directos
    IMPLICIT NONE
!----DECLARACION DE VARIABLES----------------------------------------------------
INTEGER, PARAMETER :: orden=4!ORDEN DE LA MATRIZ 

REAL(8), DIMENSION(orden,orden) :: a,Inversa 


!----SECCION EJECUTABLE-----------------------------------------------------------
CALL IngresaMatriz(a)


!--ACA SELECCIONO EL METODO-------------------------------------------------------
CALL InvertirmatrizporGJ(a,Inversa)

CONTAINS

SUBROUTINE IngresaMatriz(a)
REAL(8), DIMENSION(orden,orden) :: a
!MATRIZ A
A(1,1)=30 ;  A(1,2)=-63.;  A(1,3)=37  ;  A(1,4)=0   ;!  A(1,5)=-77  ;  A(1,6)=5
A(2,1)=0 ;    A(2,2)=23;    A(2,3)=-76   ;  A(2,4)=55 !  ; A(2,5)=6  ;  A(2,6)=3
A(3,1)=0 ;    A(3,2)=0;      A(3,3)=12   ;  A(3,4)=-36  ! ; A(2,5)=-34  ;  A(3,6)=-37
A(4,1)=-30 ; A(4,2)=14;    A(4,3)=0   ;  A(4,4)=0 ; 
END SUBROUTINE IngresaMatriz

SUBROUTINE InvertirmatrizporGJ(a,Inversa)
REAL(8), DIMENSION(:,:),INTENT(IN) :: a
REAL(8), DIMENSION (orden,orden+1) :: aux
REAL(8), DIMENSION (orden,orden) :: Inversa, Residuo,b
REAL(8), DIMENSION(orden) :: x
Integer i
CALL CreaMatrizIdentidad(orden,b)
 Do i=1,orden
  aux=a
  aux(:,orden+1)=b(:,i)
  Call GaussJordan(aux,x)
  Inversa(:,i)=x
  Residuo(:,i)=MATMUL(a,x)-b(:,i)
 End do 
 Write(*,*) 'La inversa es:'
 CALL ImprimeMatriz(Inversa)
 Write (*,*) 'La matriz residuo es:'
 CALL ImprimeMatriz(Residuo)
END SUBROUTINE InvertirmatrizporGJ

SUBROUTINE GaussJordan(amp,x)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden) :: x
REAL(8) aux
INTEGER fila,columna,operar
DO fila=1, orden
    CALL PivoteoParcial(amp,fila)
    DO columna=fila+1, orden+1
        amp(fila,columna)=amp(fila,columna)/amp(fila,fila)
    END DO
    amp(fila,fila)=1.0
    DO operar=fila+1, orden
        aux=amp(operar,fila)
        DO columna=fila+1, orden+1
            amp(operar,columna)=amp(operar,columna)-(amp(fila,columna)*aux)
        END DO
        amp(operar,fila)=0.0
    END DO
END DO
DO columna=orden+1,1,-1
    DO fila=columna-2,1,-1
        amp(fila,orden+1)=amp(fila,orden+1)-(amp(fila,columna-1)*amp(columna-1,orden+1))
    END DO
    DO fila=columna-2,1,-1
        amp(fila,columna-1)=0
    END DO
END DO
DO operar=1,orden
    x(operar)=amp(operar,orden+1)
END DO
END SUBROUTINE GaussJordan

SUBROUTINE CreaMatrizIdentidad(orden,identidad)
REAL(8), DIMENSION (orden,orden) :: identidad
INTEGER orden,i
  identidad=0
  Do i=1,orden
   identidad(i,i)=1.0
  End do 
END SUBROUTINE CreaMatrizIdentidad
SUBROUTINE ImprimeMatriz(amp)  !Ver el orden de lo que imprimo, si es la ampliada ponerle orden+1, si es una matriz, orden
REAL(8), DIMENSION(orden,orden) :: amp
INTEGER i, j
 DO i=1, orden
  Do j=1, orden
    WRITE(*,'(F10.4)',advance='no') amp(i,j)
  End do
  Write (*,'(l)')
 End do
END SUBROUTINE ImprimeMatriz


SUBROUTINE PivoteoParcial(amp,fila)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8) maximo, auxiliar
INTEGER fila,nuevafila,h
maximo=0
nuevafila=fila
DO h=fila, orden+1-fila
    IF (ABS(amp(h,fila))>maximo) THEN
        maximo=ABS(amp(h,fila))
        nuevafila=h
    END IF
END DO
Write (*,*) 'En la columna ',fila,' cambio la fila ',fila,' por la ',nuevafila
DO h=fila,orden+1
   auxiliar=amp(fila,h)
   amp(fila,h)=amp(nuevafila,h)
   amp(nuevafila,h)=auxiliar
END DO
END SUBROUTINE PivoteoParcial
!----------------------------

end program 



!Para hallar la matriz inversa por Gauss Jordan
! Se ingresan tantos versores como sea el orden de la matriz y se aplica
!el metodo a todos los sistemas simultaneamente.
! La solucion de cada sistema corresponde a cada una de las columnas de
!la matriz inversa.
! Al finalizar el proceso de diagonalizacion se obtendra la matriz inversa
!completa.

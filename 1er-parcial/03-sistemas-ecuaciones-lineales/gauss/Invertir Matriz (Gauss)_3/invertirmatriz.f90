!########### MODIFICACION DEL PROGRAMA ###########
!	-Cambiar el orden de la matriz
!	-Ingresar la matriz

PROGRAM metodos_directos
    IMPLICIT NONE
!----DECLARACION DE VARIABLES----------------------------------------------------
INTEGER, PARAMETER :: orden=5!ORDEN DE LA MATRIZ 

REAL(8), DIMENSION(orden,orden) :: a,Inversa 


!----SECCION EJECUTABLE-----------------------------------------------------------
CALL IngresaMatriz(a)


!--ACA SELECCIONO EL METODO-------------------------------------------------------
CALL InvertirmatrizporGJ(a,Inversa)

CONTAINS

SUBROUTINE IngresaMatriz(a)
REAL(8), DIMENSION(orden,orden) :: a
!MATRIZ A
A(1,1)=1.279 ;   A(1,2)=2.905    ;  A(1,3)=-12.813 ;  A(1,4)=2.492   ; A(1,5)=-1.029
A(2,1)=2.036 ;   A(2,2)=1.172    ;  A(2,3)=-2.313  ;  A(2,4)=0.301   ; A(2,5)=-9.671
A(3,1)=-8.258;   A(3,2)=1.257    ;  A(3,3)=5.302   ;  A(3,4)=1.018   ; A(3,5)=0.041 
A(4,1)=0.958 ;   A(4,2)=-12.031  ;  A(4,3)=-3.597  ;  A(4,4)=2.539   ; A(4,5)=0.603
A(5,1)=3.597 ;   A(5,2)=1.258    ;  A(5,3)=-1.619  ;  A(5,4)=8.692   ; A(4,5)=-1.102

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

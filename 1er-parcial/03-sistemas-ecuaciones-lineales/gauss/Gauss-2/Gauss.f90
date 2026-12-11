PROGRAM Ej_Gauss
IMPLICIT NONE
INTEGER, PARAMETER ::orden=4
REAL(8), DIMENSION (orden,orden) :: A
REAL(8), DIMENSION (orden,orden+1) :: amp
REAL(8), DIMENSION (orden) :: x, b

!Matriz A
A(1,1)=3.;  A(1,2)=6.;  A(1,3)=8.;  A(1,4)=9.; 
A(2,1)=1.;  A(2,2)=3. ; A(2,3)=5.;  A(2,4)=0.;
A(3,1)=-3. ; A(3,2)=5. ; A(3,3)=6.;  A(3,4)=-1.;
A(4,1)=5.;  A(4,2)=0. ; A(4,3)=2.;  A(4,4)=1.;

!Terminos independientes
b(1)=1.
b(2)=-1.
b(3)=0.
b(4)=1.

!Main

CALL ObtenerAmplicada(A,b,amp)
CALL GaussJordan(amp,x)
WRITE(*,*)'La solucion es'
WRITE(*,'(F10.4)') x
CALL NumeroCond(A)

CONTAINS

SUBROUTINE ObtenerAmplicada(A,b,amp)
  REAL(8), DIMENSION (orden,orden) :: A
  REAL(8), DIMENSION (orden,orden+1) :: amp
  REAL(8), DIMENSION (orden) :: b
  INTEGER i,j
  
  DO i=1,orden
    DO j=1,orden
        amp(i,j)=a(i,j)
    END DO
    amp(i,orden+1)=b(i)
   END DO
END SUBROUTINE ObtenerAmplicada

SUBROUTINE InvertirmatrizporGJ(a,Inversa)
REAL(8), DIMENSION(:,:),INTENT(IN) :: a
REAL(8), DIMENSION (orden,orden+1) :: aux
REAL(8), DIMENSION (orden,orden) :: Inversa, b
REAL(8), DIMENSION(orden) :: x
INTEGER i
 CALL CreaMatrizIdentidad(orden,b)
 DO i=1,orden
  aux=a
  aux(:,orden+1)=b(:,i)
  CALL GaussJordan(aux,x)
  Inversa(:,i)= x
 END DO 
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
INTEGER orden,i
REAL(8), DIMENSION (orden,orden) :: identidad
  identidad=0
  DO i=1,orden
   identidad(i,i)=1.0
  END DO 
END SUBROUTINE CreaMatrizIdentidad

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
DO h=fila,orden+1
   auxiliar=amp(fila,h)
   amp(fila,h)=amp(nuevafila,h)
   amp(nuevafila,h)=auxiliar
END DO
END SUBROUTINE PivoteoParcial

SUBROUTINE NumeroCond(A)
 REAL(8), DIMENSION(orden,orden) :: A, Inversa
 REAL(8), DIMENSION(orden) :: V1, V2
 REAL(8) Cond
 INTEGER i
 
 CALL InvertirmatrizporGJ(A,Inversa)
 DO i=1,orden
  V1(i)=SUM(abs(A(i,:)))
  V2(i)=SUM(abs(Inversa(i,:)))
 END DO
 Cond=MAXVAL(V1)*MAXVAL(V2)
 WRITE(*,*) 'El numero de condicion es: ',Cond
END SUBROUTINE NumeroCond

END PROGRAM Ej_Gauss


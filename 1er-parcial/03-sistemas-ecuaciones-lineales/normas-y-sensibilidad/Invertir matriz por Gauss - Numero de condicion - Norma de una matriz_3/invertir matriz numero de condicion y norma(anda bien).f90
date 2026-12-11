!################## Modificaciones del programa ########################

! 1) Cambiar el numero de orden 
! 2) Cargar la matriz sin pivotear

!#######################################################################
PROGRAM metodos_directos
    IMPLICIT NONE
!----DECLARACION DE VARIABLES----------------------------------------------------
INTEGER, PARAMETER :: orden=4!ORDEN DE LA MATRIZ 

REAL(8), DIMENSION(orden,orden) :: a,Inversa 


!----SECCION EJECUTABLE-----------------------------------------------------------
CALL IngresaMatriz(a)


!--ACA SELECCIONO EL METODO-------------------------------------------------------
CALL InvertirmatrizporGJ(a,Inversa)
CALL NumeroCond(a)

CONTAINS

SUBROUTINE IngresaMatriz(a)
REAL(8), DIMENSION(orden,orden) :: a

 A(1,1)=6.52;     A(1,2)=1.04;      A(1,3)=2.76;      A(1,4)=0.61;   ! A(1,5)=2.;
 A(2,1)=2.82;    A(2,2)=-3.23;     A(2,3)=0.57;      A(2,4)=-1.83    !A(2,5)=3.;
 A(3,1)=0.91;     A(3,2)=1.07;     A(3,3)=4.82;     A(3,4)=2.31;    ! A(3,5)=1.;
 A(4,1)=-2.31;    A(4,2)=1.27;    A(4,3)=3.47 ;    A(4,4)=-5.76; 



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


SUBROUTINE NumeroCond(a)
 REAL(8), DIMENSION(:,:),INTENT(IN) :: a
 REAL(8), DIMENSION(orden,orden) :: Inversa
 REAL(8), DIMENSION(orden) :: V1, V2
 REAL (8) Cond
 INTEGER i
 CALL InvertirmatrizporGJ(a,Inversa)
 Do i=1,orden
  V1(i)=SUM(abs(a(i,:)))
  V2(i)=SUM(abs(Inversa(i,:)))
 End do
 Cond=MAXVAL(V1)*MAXVAL(V2)
 write(*,*) 'El numero de condicion es: ',Cond
 write(*,*) 'La norma de la matriz original es ', MAXVAL(V1)
 write(*,*) 'La norma de la matriz inversa es ', MAXVAL(V2)
END SUBROUTINE NumeroCond
!----------------------------

end program 

! la sensibilidad es el modulo de la diferencia entre la matriz A y la matriz perturbada /el modulo de la matrizA.
!idem para la solucion entonces se dice que: una modificacion del ....%en la matriz A produjo una variacion del ...% en la solucion 
!donde ese porcentaje es mucho mayor que el de la modificacion en A. 


!!!!todo en modulo
! si hay pertubacion en b
!deltaX/X debe ser menor a condicioNA X DELTAb/b
!si hay pertubacion en A
!!igual para a



!si hay pertubACION en A y B
!deltax/x debe ser menor a condA/(1-condA*deltaA/A) *(deltaA/a + deltab/b)



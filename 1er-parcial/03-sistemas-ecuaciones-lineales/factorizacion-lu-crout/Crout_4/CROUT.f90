!########### MODIFICACION DEL PROGRAMA ###########
!	-Cambiar el orden de la matriz
!	-Ingresar la matriz y los terminos independientes 

program ejercicio302
 IMPLICIT NONE
!----DECLARACION DE VARIABLES----------------------------------------------------
INTEGER, PARAMETER :: orden=4!ORDEN DE LA MATRIZ 
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: a, b
REAL(8), DIMENSION(orden) :: x

!----SECCION EJECUTABLE-----------------------------------------------------------
CALL IngresaMatrisAmpliada(a,amp,b)


!--ACA SELECCIONO EL METODO-------------------------------------------------------

CALL Crout(amp,x)

Call ImprimeSolucion(x)
CALL resuelve(amp,x)

contains

!----DECLARACION DE FUNCIONES Y SUBRUTINAS----------------------------------------
SUBROUTINE IngresaMatrisAmpliada(a,amp,b)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: b
INTEGER fila,columna
!MATRIZ a

!~ a(1,1)=2. ;  a(1,2)=0. ;  a(1,3)=0.  ;  a(1,4)=0.   
!~ a(2,1)=1. ;  a(2,2)=1.5 ;  a(2,3)=0. ;  a(2,4)=0.
!~ a(3,1)=0. ;  a(3,2)=-3.;  a(3,3)=0.5  ;  a(3,4)=0.
!~ a(4,1)=2. ;  a(4,2)=-2.;  a(4,3)=1.   ;  a(4,4)=1.
!~ !TERMINOS INDEPENDIENTES
!~ b(1)=3.  
!~ b(2)=4.5  
!~ b(3)=-6.6  
!~ b(4)=0.8  

A(1,1)=32 ;  A(1,2)=-63. ;  A(1,3)= 37 ;  A(1,4)=0  
A(2,1)=-30 ;  A(2,2)=14;  A(2,3)=0  ;  A(2,4)=0  
A(3,1)=0;  A(3,2)=0;  A(3,3)=12  ;  A(3,4)=-36   
A(4,1)=0;  A(4,2)=23;  A(4,3)=-76  ;  A(4,4)=55  

!##TERMINOS INDEPENDIENTES##
b(1)=-77
b(2)=-3
b(3)=-34
b(4)=6


DO fila=1,orden
    DO columna=1,orden
        amp(fila,columna)=a(fila,columna)
    END DO
    amp(fila,orden+1)=b(fila)
END DO
END SUBROUTINE IngresaMatrisAmpliada



SUBROUTINE Crout(amp,x)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: L,U
REAL(8), DIMENSION(orden) :: x,c
INTEGER fila,columna,operar
REAL(8) su,suma
L=0.0
U=0.0
DO fila=1,orden
    L(fila,1)=amp(fila,1)
END DO
DO columna=1,orden
    U(1,columna)=amp(1,columna)/L(1,1)
END DO
DO fila=2,orden
    DO columna=2,orden
        su=0
        IF (columna<=fila) THEN
            DO operar=1, columna-1
                su= su+(L(fila,operar)*U(operar,columna))
            END DO
            L(fila,columna)=A(fila,columna)-su
        ELSE
            DO operar=1, fila-1
                su=su+(L(fila,operar)*U(operar,columna))
            END DO
            U(fila,columna)=(amp(fila,columna)-su)/L(fila,fila)
        END IF
    END DO
END DO
DO fila=1,orden
    U(fila,fila)=1
END DO
WRITE (*,*) 'La matriz L es:'
DO fila=1,orden  ! ESCRIBE MATRIZ L
    DO columna=1,orden
        WRITE(*,'(F10.4)',advance='no') L(fila,columna)
    END DO
    WRITE(*,*)
END DO
WRITE(*,*)
WRITE(*,*) 'La matriz U es:'
DO fila=1,orden !ESCRIBE MATRIZ U
    DO columna=1,orden
        WRITE(*,'(F10.4)',advance='no')U(fila,columna)
    END DO
    WRITE(*,*)
END DO
WRITE(*,*)
c(1)=amp(1,orden+1)/L(1,1)
DO fila=2,orden
    suma=0
    DO operar=1,fila-1
        suma=suma+L(fila,operar)*c(operar)
    END DO
    c(fila)=(amp(fila,orden+1)-suma)/(L(fila,fila))
END DO
x(orden)=c(orden)
DO fila=orden-1,1,-1
    suma=c(fila)
    DO operar=orden-fila,1,-1
        suma=suma-U(fila,operar+fila)*x(operar+fila)
    END DO
    x(fila)=suma
END DO
END SUBROUTINE Crout

SUBROUTINE Resuelve(amp,x)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden) :: x
REAL(8) suma
INTEGER fila,columna
x=0
x(orden)=amp(orden,orden+1)
DO fila=orden-1,1,-1
    suma=0.0
    DO columna=fila+1,orden
        suma=suma+amp(fila,columna)*x(columna)
    END DO
    x(fila)=amp(fila,orden+1)-suma
END DO
END SUBROUTINE Resuelve
!---------------------------------
SUBROUTINE ImprimeSolucion(x)
REAL(8), DIMENSION(orden) :: x
INTEGER i
WRITE(*,*)'La solucion es:'
DO i=1,orden
    WRITE(*,'(A1,I2,A1,F10.4)')'X',i,'=',x(i)  
END DO
END SUBROUTINE ImprimeSolucion
!-------------------------------

end program


!Consiste en reescribir la matriz en un producto de dos matrices triangulares
!L y U. Donde la matriz L es triangular inferior y la matriz U es triangular 
!superior (con valores unitarios en la diagonal)
!Este metodo es popular, puede economizar espacio de almacenamiento, no es
!necesario almacenar los ceros de L ni de U, y pueden omitirse los unos de U1.
!En la misma matriz se puede almacenar de forma compacta los elementos de L y U.

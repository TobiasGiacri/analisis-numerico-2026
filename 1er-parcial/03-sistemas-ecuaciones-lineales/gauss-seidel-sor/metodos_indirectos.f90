PROGRAM metodos_indirectos
    IMPLICIT NONE
!####DECLARACION DE VARIABLES#####################################################
INTEGER, PARAMETER :: orden=6
INTEGER, PARAMETER :: maximoiteraciones=400
REAL(8), PARAMETER :: tolerancia=0.000005
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: x,b

!####SECCION EJECUTABLE###########################################################
CALL IngresaMatriz(a,b)
CALL ImprimeMatriz(a,b)
WRITE(*,*)

!####HACE LA MATRIZ ESTRICTA DIAGONALMENTE DOMINANTE##############################
CALL HacerDiagonalmenteDominante(a,b)
CALL ImprimeMatriz(a,b)
WRITE(*,*)

!##ACA SELECCIONO EL METODO#######################################################
!CALL Jacobi(a,b,x)
CALL Jacobi_tol(a,b,x) !AGREGADO POR MI
!CALL GaussSeidel(a,b,x)
!CALL GaussSeidel_tol(a,b,x) !AGREGADO POR MI

!##ACA IMPRIMO LA SOLUCION########################################################
CALL ImprimeSolucion(x)

!####GUARDA E IMPRIME MATRIZ######################################################
!OPEN(2, FILE='matriz.dat', STATUS='REPLACE')
!CALL GrabaMatriz(a,b)
!CLOSE(2,STATUS='KEEP')

CONTAINS
!####DECLARACION DE FUNCIONES Y SUBRUTINAS########################################
SUBROUTINE IngresaMatriz(a,b)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: b

!MATRIZ A
A(1,1)=4. ;  A(1,2)=-2 ;  A(1,3)=0.  ;  A(1,4)=-1. ;  A(1,5)=0. ;A(1,6)=0.
A(2,1)=1.;  A(2,2)=4.  ;  A(2,3)=-1. ;  A(2,4)=0. ;  A(2,5)=-1. ;A(2,6)=0
A(3,1)=0.;  A(3,2)=1.;  A(3,3)=4.   ;  A(3,4)=0. ;  A(3,5)=0. ;A(3,6)=-1
A(4,1)=-1.;  A(4,2)=0. ;  A(4,3)=0   ;  A(4,4)=4. ;  A(4,5)=-1.;A(4,6)=0
A(5,1)=0;  A(5,2)=-1.;  A(5,3)=0   ;  A(5,4)=-1.  ;  A(5,5)=1. ;A(5,6)=-1.
A(6,1)=0;  A(6,2)=0;  A(6,3)=-1   ;  A(6,4)=0  ;  A(6,5)=-1. ;A(6,6)=4.

!TERMINOS INDEPENDIENTES
B(1)=0  
B(2)=5. 
B(3)=0  
B(4)=6.  
B(5)=-2.
B(6)=6.

END SUBROUTINE IngresaMatriz
!#################################################################################
SUBROUTINE Jacobi(a,b,x)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: x,b,xnuevo
REAL(8) suma
INTEGER fila,columna,i
x=1.
DO i=1,maximoiteraciones
    DO fila=1,orden
        suma=0
        DO columna=1,fila-1
            suma=suma+a(fila,columna)*x(columna)
        END DO
        DO columna=fila+1,orden
            suma=suma+a(fila,columna)*x(columna)
        END DO
        xnuevo(fila)=(b(fila)-suma)/a(fila,fila)
    END DO
    x=xnuevo
END DO
END SUBROUTINE Jacobi
!#################################################################################
!MI VERSION DEL CODIGO DE JACOBI, PARA QUE SE GUIE POR LA TOLERANCIA
!Y NO POR LA CANTIDAD DE ITERACIONES
SUBROUTINE Jacobi_tol(a,b,x)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: x,b,xnuevo
REAL(8) suma,error
INTEGER fila,columna,iter
x=0.
iter=0
error=2*tolerancia
DO while ((error>=tolerancia).and.(iter<maximoiteraciones))
    DO fila=1,orden
        suma=0
        DO columna=1,fila-1
            suma=suma+a(fila,columna)*x(columna)
        END DO
        DO columna=fila+1,orden
            suma=suma+a(fila,columna)*x(columna)
        END DO
        xnuevo(fila)=(b(fila)-suma)/a(fila,fila)
    END DO
    error=maxval(abs((xnuevo-x)))
    x=xnuevo
    
iter=iter+1
END DO
write(*,*) 'Cantidad de iteraciones:' ,iter
END SUBROUTINE Jacobi_tol
!#################################################################################
SUBROUTINE GaussSeidel_tol(a,b,x)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: x,b,xant
REAL(8) suma,error
INTEGER fila,columna,i,iter
x=1
iter=0
error=2*tolerancia
xant=x
DO while ((error>=tolerancia).and.(iter<maximoiteraciones))
    DO fila=1,orden
        suma=0
        DO columna=1,fila-1
            suma=suma+a(fila,columna)*x(columna)
        END DO
        DO columna=fila+1,orden
            suma=suma+a(fila,columna)*x(columna)
        END DO
        x(fila)=(b(fila)-suma)/a(fila,fila)
       END DO
       error=maxval(abs((xant-x)))
       xant=x
iter=iter+1
END DO
write(*,*) 'Cantidad de iteraciones:' ,iter
END SUBROUTINE GaussSeidel_tol
!#####################################################################################
SUBROUTINE GaussSeidel(a,b,x)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: x,b
REAL(8) suma
INTEGER fila,columna,i,iter
x=1
iter=0
DO i=1,maximoiteraciones
    DO fila=1,orden
        suma=0
        DO columna=1,fila-1
            suma=suma+a(fila,columna)*x(columna)
        END DO
        DO columna=fila+1,orden
            suma=suma+a(fila,columna)*x(columna)
        END DO
        x(fila)=(b(fila)-suma)/a(fila,fila)
       END DO
iter=iter+1
END DO
write(*,*) 'Cantidad de iteraciones:' ,iter
END SUBROUTINE GaussSeidel
!#################################################################################
SUBROUTINE HacerDiagonalmenteDominante(a,b)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: b
REAL(8) maximo, auxiliar
INTEGER fila,columna,nuevafila,i
DO columna=1,orden
    maximo=0
    DO fila=columna,orden
        IF (ABS(a(fila,columna))>maximo) THEN
            maximo=ABS(a(fila,columna))
            nuevafila=fila
        END IF
    END DO
    DO i=1,orden
        auxiliar=a(columna,i)
        a(columna,i)=a(nuevafila,i)
        a(nuevafila,i)=auxiliar
        auxiliar=b(columna)
        b(columna)=b(nuevafila)
        b(nuevafila)=auxiliar
    END DO
END DO
END SUBROUTINE HacerDiagonalmenteDominante
!#################################################################################
FUNCTION NormaVector(vector)
INTEGER i
REAL(8) NormaVector
REAL(8), DIMENSION(orden) :: vector
NormaVector= ABS(vector(1))
DO i=2, orden
    IF (ABS(vector(i))>NormaVector) THEN
        NormaVector=ABS(vector(i))
    END IF
END DO
END FUNCTION NormaVector
!#################################################################################
SUBROUTINE GrabaMatriz(a,b)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: b
CHARACTER(10) formato
WRITE(formato,'(A10)')'(F10.4,2X)'

WRITE(2,formato,advance='no') a(1,1)
WRITE(2,formato,advance='no') a(1,2)
WRITE(2,formato,advance='no') a(1,3)
WRITE(2,formato,advance='no') a(1,4)
WRITE(2,formato,advance='no') a(1,5)
WRITE(2,'(F10.4)') b(1)

WRITE(2,formato,advance='no') a(2,1)
WRITE(2,formato,advance='no') a(2,2)
WRITE(2,formato,advance='no') a(2,3)
WRITE(2,formato,advance='no') a(2,4)
WRITE(2,formato,advance='no') a(2,5)
WRITE(2,'(F10.4)') b(2)

WRITE(2,formato,advance='no') a(3,1)
WRITE(2,formato,advance='no') a(3,2)
WRITE(2,formato,advance='no') a(3,3)
WRITE(2,formato,advance='no') a(3,4)
WRITE(2,formato,advance='no') a(3,5)
WRITE(2,'(F10.4)') b(3)

WRITE(2,formato,advance='no') a(4,1)
WRITE(2,formato,advance='no') a(4,2)
WRITE(2,formato,advance='no') a(4,3)
WRITE(2,formato,advance='no') a(4,4)
WRITE(2,formato,advance='no') a(4,5)
WRITE(2,'(F10.4)') b(4)

WRITE(2,formato,advance='no') a(5,1)
WRITE(2,formato,advance='no') a(5,2)
WRITE(2,formato,advance='no') a(5,3)
WRITE(2,formato,advance='no') a(5,4)
WRITE(2,formato,advance='no') a(5,5)
WRITE(2,'(F10.4)') b(5)

END SUBROUTINE GrabaMatriz
!#################################################################################
SUBROUTINE ImprimeMatriz(a,b)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: b

WRITE(*,'(F10.4,2X)',advance='no') a(1,1)
WRITE(*,'(F10.4,2X)',advance='no') a(1,2)
WRITE(*,'(F10.4,2X)',advance='no') a(1,3)
WRITE(*,'(F10.4,2X)',advance='no') a(1,4)
WRITE(*,'(F10.4,2X)',advance='no') a(1,5)
WRITE(*,'(F10.4)') b(1)

WRITE(*,'(F10.4,2X)',advance='no') a(2,1)
WRITE(*,'(F10.4,2X)',advance='no') a(2,2)
WRITE(*,'(F10.4,2X)',advance='no') a(2,3)
WRITE(*,'(F10.4,2X)',advance='no') a(2,4)
WRITE(*,'(F10.4,2X)',advance='no') a(2,5)
WRITE(*,'(F10.4)') b(2)

WRITE(*,'(F10.4,2X)',advance='no') a(3,1)
WRITE(*,'(F10.4,2X)',advance='no') a(3,2)
WRITE(*,'(F10.4,2X)',advance='no') a(3,3)
WRITE(*,'(F10.4,2X)',advance='no') a(3,4)
WRITE(*,'(F10.4,2X)',advance='no') a(3,5)
WRITE(*,'(F10.4)') b(3)

WRITE(*,'(F10.4,2X)',advance='no') a(4,1)
WRITE(*,'(F10.4,2X)',advance='no') a(4,2)
WRITE(*,'(F10.4,2X)',advance='no') a(4,3)
WRITE(*,'(F10.4,2X)',advance='no') a(4,4)
WRITE(*,'(F10.4,2X)',advance='no') a(4,5)
WRITE(*,'(F10.4)') b(4)

WRITE(*,'(F10.4,2X)',advance='no') a(5,1)
WRITE(*,'(F10.4,2X)',advance='no') a(5,2)
WRITE(*,'(F10.4,2X)',advance='no') a(5,3)
WRITE(*,'(F10.4,2X)',advance='no') a(5,4)
WRITE(*,'(F10.4,2X)',advance='no') a(5,5)
WRITE(*,'(F10.4)') b(5)

END SUBROUTINE ImprimeMatriz
!#################################################################################
SUBROUTINE ImprimeSolucion(x)
REAL(8), DIMENSION(orden) :: x
INTEGER i
WRITE(*,*)'La solucion es:'
DO i=1,orden
    WRITE(*,*)'X',i,'=',x(i)
END DO
END SUBROUTINE ImprimeSolucion
!#################################################################################
END PROGRAM metodos_indirectos

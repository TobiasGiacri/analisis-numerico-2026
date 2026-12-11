PROGRAM metodos_indirectos
    IMPLICIT NONE
!####DECLARACION DE VARIABLES#####################################################
INTEGER, PARAMETER :: orden=4
INTEGER, PARAMETER :: maximoiteraciones=500
REAL(8), PARAMETER :: tolerancia=0.0001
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
CALL Jacobi(a,b,x)
!CALL GaussSeidel(a,b,x)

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
A(1,1)=0.5 ;  A(1,2)=0.25;  A(1,3)=0  ;  A(1,4)=0   ;!  A(1,5)=-77  ;  A(1,6)=5
A(2,1)=0.3 ;    A(2,2)=0.8;    A(2,3)=0.4   ;  A(2,4)=0 !  ; A(2,5)=6  ;  A(2,6)=3
A(3,1)=0 ;    A(3,2)=0;      A(3,3)=1   ;  A(3,4)=-3  ! ; A(2,5)=-34  ;  A(3,6)=-37
A(4,1)=0 ; A(4,2)=0.2;    A(4,3)=1   ;  A(4,4)=0.6 ;      ! A(4,5)=-3  ;  A(4,6)=14
!A(5,1)=0 ;    A(5,2)=0;      A(5,3)=-6   ;  A(5,4)=-2  ;  A(5,5)=6
 !TERMINOS INDEPENDIENTES
B(1)=0.32
B(2)=0.77
B(3)=-2.00
B(4)=-0.6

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

PROGRAM G1E7
IMPLICIT NONE
    REAL(8), ALLOCATABLE :: A(:)
    INTEGER i,n
    REAL(8) suma,norma
    write(*,*)'ingrese la cantidad de elementos del vector'
    read(*,*)n
    ALLOCATE(A(n))
    DO i=1,n,1
        write(*,*)'Ingrese la componente del vector',i
        read(*,*)A(i)
    END DO
    suma=0
    DO i=1,n,1
        suma = suma + (A(i)*A(i))
    END DO
    norma = sqrt(suma)
    write(*,*)norma
    DEALLOCATE(A)
END

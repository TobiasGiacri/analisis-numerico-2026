PROGRAM Polinomio_interpolante
IMPLICIT NONE

    REAL(8), ALLOCATABLE :: x(:), y(:), A(:,:), Aamp(:,:)
    INTEGER n, i, j


n=3

!    PRINT*, 'Ingrese el orden del polinomio (Cantidad de puntos-1): '
!    READ*, n
    ALLOCATE(x(0:n),y(0:n),A(0:n,0:n),Aamp(0:n,0:n+1))
x(0)=0.1
x(1)=0.2
x(2)=0.3
x(3)=0.4
x(4)=0.5

y(0)=1.302
y(1)=1.616
y(2)=1.954
y(3)=2.328
y(4)=2.750

!    DO i=0, n
!        PRINT*, 'Ingrese el valor de x', i
!        READ*, x(i)
!        PRINT*, 'Ingrese el valor de Y', i
!        READ*, y(i)
!    END DO
    DO i=0, n
        DO j=0, n
            A(i,j)=x(i)**j
        END DO
    END DO
    CALL Matriz_Ampliada(A,y,Aamp)
    CALL Pivote(Aamp)
    CALL Gauss_Jordan(Aamp)
    CALL Escribe_Vector(Aamp(:,n+1))


    CONTAINS

        SUBROUTINE Matriz_Ampliada(A,B,Aamp)
            INTEGER n,i,j
            REAL(8), DIMENSION(:,:) :: A, Aamp
            REAL(8), DIMENSION(:) :: B

            n=SIZE(B)
            Aamp=0.0
            DO i=1, n
                DO j=1, n
                    Aamp(i,j)=A(i,j)
                END DO
                Aamp(i,n+1)=B(i)
            END DO
        END SUBROUTINE Matriz_Ampliada

        SUBROUTINE Pivote(Aamp)
            INTEGER n,i,j, imax
            REAL(8), DIMENSION(:,:) :: Aamp
            REAL(8), ALLOCATABLE :: aux(:)
            REAL(8) Amax

            n=SIZE(Aamp,DIM=1)
            ALLOCATE(aux(n+1))
            DO j=1, n-1                                                     !Recorro todas las columnas salvo la de los terminos independientes y la última de coeficientes
                Amax=0.0
                imax=0
                aux=0.0
                DO i=j, n                                                   !Recorro todas las filas desde el elemento de la diagonal principal hacia abajo
                    IF (ABS(Aamp(i,j))>Amax) THEN                              !Busco el máximo
                        Amax=ABS(Aamp(i,j))                                    !Cuando encuentro uno mayor al anterior lo convierto en el nuevo máximo
                        imax=i                                              !Y guardo la fila en la que está
                    END IF
                END DO
                aux=Aamp(imax,:)                                               !Guardo en aux la fila que contiene el máximo
                Aamp(imax,:)=Aamp(j,:)                                            !Reemplazo la fila que tiene el máximo con la de la diagonal
                Aamp(j,:)=aux                                                  !Reemplazo la de la diagonal por la del máximo
            END DO                                                          !Paso a la siguiente columna
            DEALLOCATE(aux)
        END SUBROUTINE Pivote

        SUBROUTINE Gauss_Jordan(Aamp)
            INTEGER n,i,j
            REAL(8), DIMENSION(:,:) :: Aamp

            n=SIZE(Aamp,DIM=1)
            DO i=1, n                                                       !Recorre todas las filas menos la de terminos independientes y la ultima de coeficientes
                Aamp(i,:)=Aamp(i,:)/Aamp(i,i)                                        !Agarra toda la fila i y la divide por el elemento de la diagonal principal
                Aamp(i,i)=1.0                                                  !Fuerzo el elemento de la diagonal principal a 1 para minimizar errores
                DO j=1, i-1
                    Aamp(j,:)=Aamp(j,:)-Aamp(j,i)*Aamp(i,:)
                    Aamp(j,i)=0.0
                END DO
                DO j=i+1, n                                                 !Empiezo a anular los elementos que estan debajo de la diagonal principal
                    Aamp(j,:)=Aamp(j,:)-Aamp(j,i)*Aamp(i,:)                             !Agarro la fila y le resto la fila de la diagonal principal por el primer elemento de esta fila
                    Aamp(j,i)=0.0                                              !Fuerzo el primer elemento de la fila a 0 para minimizar errores
                END DO
            END DO
        END SUBROUTINE Gauss_Jordan

        SUBROUTINE Escribe_Vector(V)
            INTEGER n,i
            REAL(8), DIMENSION(:) :: V

            n=SIZE(V)
            DO i=1, n
                WRITE(*,'(F10.6, A3,I1, A1)', ADVANCE='no') V(i),' x^',(i-1),'  '
            END DO
        END SUBROUTINE Escribe_Vector

END PROGRAM

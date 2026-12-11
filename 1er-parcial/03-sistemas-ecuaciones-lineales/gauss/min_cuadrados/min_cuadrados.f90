PROGRAM Minimos_cuadrados
IMPLICIT NONE

    INTEGER i, j, k, M, n, q
    REAL(8) VarR!, Ymed, Var, VarP, Rcuad
    REAL(8), ALLOCATABLE :: x(:), y(:), A(:,:), B(:), Aamp(:,:), V(:)

    q=1
    PRINT*, 'Ingrese la cantidad de puntos: '
    READ*, M
    ALLOCATE(x(M),y(M))
    DO i=1, M
        PRINT*, 'Ingrese el valor de x', i
        READ*, x(i)
        PRINT*, 'Ingrese el valor de y', i
        READ*, y(i)
    END DO
    DO WHILE (q==1)
        PRINT*, 'Ingrese el grado del polinomio aproximante'
        READ*, n
        ALLOCATE(A(0:n,0:n),B(0:n),Aamp(0:n,0:n+1),V(0:n))
        A=0.0
        B=0.0
        DO i=0, n
            DO j=0, n
                DO k=1, M
                    A(i,j)=A(i,j)+x(k)**(j+i)
                END DO
            END DO
            DO k=1, M
                B(i)=B(i)+y(k)*x(k)**i
            END DO
        END DO
        CALL Matriz_Ampliada(A,B,Aamp)                                      !No hace falta pivotear porque todos los elementos de la diagonal principal son distintos de 0, salvo que todos los valores de x sean 0
        CALL Gauss_Jordan(Aamp)
        V=Aamp(:,n+1)
        CALL Escribe_Vector(V)                                              !De izquierda a derecha va aumentando el subíndice del coeficiente, y por lo tanto el orden del término

        VarR=0.0                                                            !Varianza de la regresion
        DO k=1, M
            VarR=VarR+(y(k)-Pol(x(k),V,n))**2.0
        END DO
        VarR=VarR/(M-n-1)
        PRINT*, 'VarR=', VarR

!        Ymed=0.0                                                            !Y media
!        DO k=1, M
!            Ymed=Ymed+y(k)
!        END DO
!        Ymed=Ymed/M
!        VarP=0.0
!        DO k=1, M
!            VarP=VarP+(Ymed-Pol(x(k),V,n))**2.0
!        END DO
!        Var=0.0                                                             !Varianza de la variable dependiente
!        DO k=1, M
!            Var=Var+(Ymed-y(k))**2
!        END DO
!        Rcuad=VarP/Var
!        PRINT*, 'Var=', Var
!        PRINT*, 'VarP=', VarP
!        PRINT*, 'R^2=', Rcuad

        DEALLOCATE(A,B,Aamp,V)
        PRINT*, '¿Desea modificar el grado del polinomio? (1=Sí/0=No)'
        READ*, q
    END DO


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
            WRITE(*,'(F10.6, A1)', ADVANCE='no') V(i),' '
        END DO
    END SUBROUTINE Escribe_Vector

    FUNCTION Pol(x,C,n)
        INTEGER n, i
        REAL(8) x, aux, T, Pol
        REAL(8), DIMENSION(0:n) :: C

        T=C(0)
        aux=T
        DO i=1, n
            aux=aux+T*C(i)*x/C(i-1)
        END DO
        Pol=aux
    END FUNCTION Pol

END PROGRAM

!IMPORTANTE
!Paso estos programa para que los usen como modelos
!Si se te ocurre usar este programa así como está en el parcial, no me hago cargo de ninguna falla que pueda llegar a tener
!Del mismo modo, si aprobás con este programa, el crédito es todo mío
!Es tu responsabilidad leer los comentarios y calentarte en entender lo que significan

PROGRAM Solver_Sist_Ec_Lineales
    IMPLICIT NONE

    REAL(8), ALLOCATABLE :: A(:,:), Ainv(:,:), B(:), VR(:), MR(:,:), Aamp(:,:), Asamp(:,:)
    REAL(8) C
    INTEGER n, d

    OPEN(UNIT=1, FILE='datos.dat', STATUS='replace')
    PRINT*,'Ingrese el número de incógnitas: '
    READ*, n
    ALLOCATE(Ainv(n,n))
    ALLOCATE(A(n,n))
    ALLOCATE(B(n))
    ALLOCATE(VR(n))
    ALLOCATE(Aamp(n,n+1))
    ALLOCATE(Asamp(n,2*n+1))
    CALL Lee_Matriz(A)
    CALL Lee_Vector(B)
    CALL Matriz_Ampliada(A,B,Aamp)
    CALL Pivote(Aamp)
    !AGREGADO POR MI PARA QUE ANOTE LA MATRIZ PIVOTEADA
       PRINT*,'Matriz resultante el pivoteo parcial: '
       CALL Escribe_Matriz(Aamp)
       PRINT*,' '
    !FIN DE MI INTERVENCION   
    CALL Matriz_Superampliada(Aamp,Asamp)
    PRINT*, 'Elija qué quiere hacer:'
    PRINT*, '1. Resolver por Gauss'
    PRINT*, '2. Resolver por Gauss-Jordan'
    PRINT*, '3. Resolver e invertir por Gauss-Jordan'
    PRINT*, '4. Calcular número de condición'
    READ*, d
    SELECT CASE (d)
        CASE (1)
            CALL Gauss(Aamp)
            PRINT*, 'Matriz:'
            CALL Escribe_Matriz(Aamp)
            CALL Vector_Residuo(A,B,Aamp,VR)
            PRINT*, 'Vector residuo:'
            CALL Escribe_Vector(VR)
        CASE (2)
            CALL Gauss_Jordan(Aamp)
            PRINT*, 'Matriz:'
            CALL Escribe_Matriz(Aamp)
            CALL Vector_Residuo(A,B,Aamp,VR)
            PRINT*, 'Vector residuo:'
            CALL Escribe_Vector(VR)
        CASE (3)
            CALL Gauss_Jordan_Inversa(Asamp,Ainv)
            PRINT*, 'Matriz:'
            CALL Escribe_Matriz(Asamp)
     !       CALL Vector_Residuo(A,B,Asamp,VR)
     !      PRINT*, 'Vector residuo:'
     !       CALL Escribe_Vector(VR)
            CALL Matriz_Residuo(Aamp,Ainv,MR)
            PRINT*, 'Matriz residuo:'
            CALL Escribe_Matriz(MR)
        CASE(4)
            CALL Gauss_Jordan_Inversa(Asamp,Ainv)
            !WRITE(*,'(A9,F10.6)') 'Norma A: ',Norma_M_Matriz(A)
            WRITE(*,'(A12,F10.6)') 'Norma Ainv: ',Norma_M_Matriz(Ainv)
            C=Norma_M_Matriz(A)*Norma_M_Matriz(Ainv)
            PRINT*, 'Cond(A):'
            PRINT*,C
    END SELECT
    
    CLOSE(1, STATUS='keep')
    DEALLOCATE(Ainv)
    DEALLOCATE(A)
    DEALLOCATE(B)
    DEALLOCATE(VR)
    DEALLOCATE(Aamp)
    DEALLOCATE(Asamp)
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    CONTAINS
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!111
    SUBROUTINE Lee_Matriz(A)
        INTEGER m,n,i,j
        REAL(8), DIMENSION(:,:) :: A

        m=SIZE(A,DIM=1)
        n=SIZE(A,DIM=2)
        DO i=1, m
            DO j=1, n
                WRITE(*,'(A20,I2,A1,I2,A14)') 'Ingrese el elemento ',i,' ',j,' de la matriz:'
                READ*, A(i,j)
            END DO
        END DO
    END SUBROUTINE Lee_Matriz
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Escribe_Matriz(A)
        INTEGER m,n,i,j
        REAL(8), DIMENSION(:,:) :: A

        m=SIZE(A,DIM=1)
        n=SIZE(A,DIM=2)
        DO i=1, m
            DO j=1, n
                WRITE(1,'(F10.6,A1)', ADVANCE='no') A(i,j),' '
                WRITE(*,'(F10.6,A1)', ADVANCE='no') A(i,j),' '
            END DO
            WRITE(1,'(A1)') ' '
            WRITE(*,'(A1)') ' '
        END DO
    END SUBROUTINE Escribe_Matriz
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Lee_Vector(V)
        INTEGER n,i
        REAL(8), DIMENSION(:) :: V

        n=SIZE(V)
        DO i=1, n
            WRITE(*,'(A20,I2,A12)') 'Ingrese el elemento ',i,' del vector:'
            READ*, V(i)
        END DO
    END SUBROUTINE Lee_Vector
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Escribe_Vector(V)
        INTEGER n,i
        REAL(8), DIMENSION(:) :: V

        n=SIZE(V)
        DO i=1, n
            WRITE(1,'(F10.6, A1)', ADVANCE='no') V(i),' '
            WRITE(*,'(F10.6, A1)', ADVANCE='no') V(i),' '
        END DO
    END SUBROUTINE Escribe_Vector
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    FUNCTION Norma_M_Vector(V)
        INTEGER n,i
        REAL(8), DIMENSION(:) :: V
        REAL(8) Vmax, Norma_M_Vector

        n=SIZE(V)
        Vmax=0.0
        DO i=1, n
            IF (ABS(V(i))>Vmax) THEN
                Vmax=ABS(V(i))
            END IF
        END DO
        Norma_M_Vector=Vmax
    END FUNCTION Norma_M_Vector
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    FUNCTION Norma_E_Vector(V)
        INTEGER n, i
        REAL(8), DIMENSION(:) :: V
        REAL(8) Norma_E_Vector, s

        n=SIZE(V)
        s=0.0
        DO i=1, n
            s=s+V(i)**2.0
        END DO
        Norma_E_Vector=SQRT(s)
    END FUNCTION Norma_E_Vector
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    FUNCTION Norma_M_Matriz(A)
        INTEGER m,n,i,j
        REAL(8), DIMENSION(:,:) :: A
        REAL(8), ALLOCATABLE :: s(:)
        REAL(8) Norma_M_Matriz

        m=SIZE(A,DIM=1)
        n=SIZE(A,DIM=2)
        ALLOCATE(s(m))
        s=0.0
        DO i=1, m
            DO j=1, n
                s(i)=s(i)+ABS(A(i,j))
            END DO
        END DO
        Norma_M_Matriz=Norma_M_Vector(s)
        DEALLOCATE(s)
    END FUNCTION Norma_M_Matriz
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    FUNCTION Norma_L_Matriz(A)
        INTEGER m,n,i,j
        REAL(8), DIMENSION(:,:) :: A
        REAL(8), ALLOCATABLE :: s(:)
        REAL(8) Norma_L_Matriz

        m=SIZE(A,DIM=1)
        n=SIZE(A,DIM=2)
        ALLOCATE(s(n))
        s=0.0
        DO j=1, n
            DO i=1, m
                s(j)=s(j)+ABS(A(i,j))
            END DO
        END DO
        Norma_L_Matriz=Norma_M_Vector(s)
        DEALLOCATE(s)
    END FUNCTION Norma_L_Matriz
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    FUNCTION Norma_F_Matriz(A)
        INTEGER m, n, i, j
        REAL(8), DIMENSION(:,:) :: A
        REAL(8) Norma_F_Matriz, s

        m=SIZE(A,DIM=1)
        n=SIZE(A,DIM=2)
        s=0.0
        DO i=1, m
            DO j=1, n
                s=s+A(i,j)**2.0
            END DO
        END DO
        Norma_F_Matriz=SQRT(s)
    END FUNCTION Norma_F_Matriz
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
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

    SUBROUTINE Gauss(Aamp)
        INTEGER n,i,j
        REAL(8), DIMENSION(:,:) :: Aamp
        REAL(8) s

        n=SIZE(Aamp,DIM=1)
        DO j=1, n
            Aamp(j,:)=Aamp(j,:)/Aamp(j,j)                                        !Toda la fila j la divido por el valor de A(j,j)
            Aamp(j,j)=1.0                                                  !Fuerzo A(j,j) a ser 1 exacto
            DO i=j+1, n
                Aamp(i,:)=Aamp(i,:)-Aamp(j,:)*Aamp(i,j)                             !Resto la fila de la diagonal multiplicada por el valor del elemento de más a la izquierda de cada fila
                Aamp(i,j)=0.0                                              !Fuerzo el elemento de más a la izquierda a ser cero para minimizar el error
            END DO
        END DO
        DO i=n-1, 1, -1                                                 !Recorro las filas desde la anteúltima hacia arriba
            s=0.0                                                         !Inicializo el término s
            DO j=i+1, n                                                 !Para cada coeficiente a la derecha de la diagonal principal
                s=s+Aamp(i,j)*Aamp(j,n+1)                                     !Sumo los productos de esos coeficientes con las componentes del vector solución que ya obtuve
            END DO
            Aamp(i,n+1)=Aamp(i,n+1)-s                                         !Despejo el valor de x(i) en la columna de los términos independientes
        END DO
    END SUBROUTINE Gauss
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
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
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Gauss_Jordan_Inversa(Asamp,Ainv)
        INTEGER n,i,j
        REAL(8), DIMENSION(:,:) :: Asamp, Ainv

        n=SIZE(Asamp,DIM=1)
        DO i=1, n                                                       !Recorre todas las filas menos la de terminos independientes y la ultima de coeficientes
            Asamp(i,:)=Asamp(i,:)/Asamp(i,i)                                        !Agarra toda la fila i y la divide por el elemento de la diagonal principal
            Asamp(i,i)=1.0                                                  !Fuerzo el elemento de la diagonal principal a 1 para minimizar errores
            DO j=1, i-1                                                 !Empiezo a anular los elementos que están por encima del pivote
                Asamp(j,:)=Asamp(j,:)-Asamp(j,i)*Asamp(i,:)                             !Agarro la fila y le resto la fila de la diagonal principal multiplicada por el primer elemento de esta fila
                Asamp(j,i)=0.0                                              !Fuerzo el elemento que quiero anular a 0 para minimizar errores de representación
            END DO
            DO j=i+1, n                                                 !Empiezo a anular los elementos que estan debajo de la diagonal principal
                Asamp(j,:)=Asamp(j,:)-Asamp(j,i)*Asamp(i,:)                             !Agarro la fila y le resto la fila de la diagonal principal por el primer elemento de esta fila
                Asamp(j,i)=0.0                                              !Fuerzo el elemento que quiero anular a 0 para minimizar errores
            END DO
        END DO                                                          !Ahora la matriz debería tener la forma: (Identidad|inversa|solución)
        DO i=1, n
            DO j=1, n
                Ainv(i,j)=Asamp(i,n+j)
            END DO
        END DO
    END SUBROUTINE Gauss_Jordan_Inversa
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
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
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Matriz_Superampliada(Aamp,Asamp)
        INTEGER n, i, j
        REAL(8), DIMENSION(:,:) :: Aamp, Asamp

        n=SIZE(Aamp,DIM=1)
        Asamp=0.0
        DO i=1, n
            DO j=1, n
                Asamp(i,j)=Aamp(i,j)
            END DO
            Asamp(i,n+i)=1.0
            Asamp(i,2*n+1)=Aamp(i,n+1)
        END DO
    END SUBROUTINE Matriz_Superampliada
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Vector_Residuo(A,B,C,VR)
        INTEGER i, j, m, n
        REAL(8), DIMENSION(:,:) :: A, C
        REAL(8), DIMENSION(:) :: B, VR
        REAL(8), ALLOCATABLE :: X(:)

        m=SIZE(C,DIM=1)
        n=SIZE(C,DIM=2)
        ALLOCATE(X(m))
        DO i=1, m
            X(i)=C(i,n)
        END DO
        DO i=1, m
            DO j=1, m
                VR(i)=VR(i)+A(i,j)*X(j)
            END DO
            VR(i)=VR(i)-B(i)
        END DO
        DEALLOCATE(X)
    END SUBROUTINE Vector_Residuo
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Matriz_Residuo(A,Ainv,MR)
        INTEGER i, j, k, n
        REAL(8), DIMENSION(:,:) :: A, Ainv, MR

        n=SIZE(A,DIM=1)
        DO i=1, n
            DO j=1, n
                DO k=1, n
                    MR(i,j)=MR(i,j)+A(i,k)*Ainv(k,j)
                END DO
            END DO
            MR(i,i)=MR(i,i)-1.0
        END DO
    END SUBROUTINE Matriz_Residuo
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Thomas(u_orig, d_orig, l_orig, term_indep)
        REAL(8), DIMENSION(:,:), INTENT(IN) :: term_indep
        REAL(8), DIMENSION(:), INTENT(IN) :: u_orig, d_orig, l_orig
        REAL(8), DIMENSION(:,:), ALLOCATABLE :: b
        REAL(8), DIMENSION(:), ALLOCATABLE :: u,d,l
        INTEGER orden, cant_vec, i

        orden= SIZE(term_indep, DIM=1)
        cant_vec= SIZE(term_indep, DIM=2)

        ALLOCATE(u(orden), d(orden), l(orden))
        u=u_orig
        d=d_orig
        l=l_orig
        ALLOCATE(b(orden,cant_vec))
        b=term_indep

        DO i=1, orden-1
            u(i)=u(i)/d(i)
            b(i,:)=b(i,:)/d(i)
            d(i)=1.0

            d(i+1)=d(i+1)-l(i+1)*u(i)
            b(i+1,:)=b(i+1,:)-l(i+1)*b(i,:)
            l(i+1)=0.0
        END DO

        b(orden,:)=b(orden,:)/d(orden)
        DO i=orden-1, 1, -1
            b(i,:)=b(i,:)-u(i)*b(i+1,:)/d(i)
        END DO

     !   CALL Escribe_Matriz(b,orden)
        DEALLOCATE(u,d,l,b)
    END SUBROUTINE Thomas
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Jacobi(a, b, x, tol, max_iter)
        REAL(8), INTENT(IN), DIMENSION(:,:) :: a
        REAL(8), INTENT(IN), DIMENSION(:) :: b
        REAL(8), DIMENSION(:) :: x
        REAL(8) tol
        INTEGER max_iter
        REAL(8) error
        INTEGER iter, n, i, j
        REAL(8), ALLOCATABLE :: x_ant(:)

        n=SIZE(a, DIM=1)
        ALLOCATE(x_ant(n))

        iter=0
        error=tol

        DO WHILE ((iter<max_iter) .AND. (tol<=error))
            x_ant=x
            DO i=1, n
                x(i)=b(i)
                DO j=1, i-1
                    x(i)=x(i)-a(i,j)*x_ant(j)
                END DO
                DO j=i+1, n
                    x(i)=x(i)-a(i,j)*x_ant(j)
                END DO
                x(i)=x(i)/a(i,i)
            END DO
            iter=iter+1
     !       error=norma_m_v(x_ant-x)
        END DO
        max_iter=iter
    END SUBROUTINE Jacobi
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Gauss_Seidel(a, b, x, tol, max_iter)
        REAL(8), INTENT(IN), DIMENSION(:,:) :: a
        REAL(8), INTENT(IN), DIMENSION(:) :: b
        REAL(8), DIMENSION(:) :: x
        REAL(8) tol
        INTEGER max_iter
        REAL(8) error
        INTEGER iter, n, i, j

        iter=0
        error=tol
        DO WHILE ((iter<max_iter) .AND. (tol<=error))
            DO i=1, n
                x(i)=b(i)
                DO j=1, i-1
                    x(i)=x(i)-a(i,j)*x(j)
                END DO
                DO j=i+1, n
                    x(i)=x(i)-a(i,j)*x(j)
                END DO
                x(i)=x(i)/a(i,i)
            END DO
            iter=iter+1
          !  error=norma_m_v(MATMUL(a,x)-b)
        END DO
       max_iter=iter
    END SUBROUTINE Gauss_Seidel
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    SUBROUTINE Prod_Mat(A,B,C)
        INTEGER i, j, k, p, q, n
        REAL(8), DIMENSION(:,:) :: A, B, C

        DO i=1, p
            DO j=1, q
                DO k=1, n
                    C(i,j)=C(i,j)+A(i,k)*B(k,j)
                END DO
           END DO
       END DO
    END SUBROUTINE Prod_Mat
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!1
END PROGRAM Solver_Sist_Ec_Lineales

PROGRAM EDDP
IMPLICIT NONE

    REAL(8), PARAMETER :: Pi=3.14159265358979323846264338327950288419716939937510
    INTEGER e



    PRINT*, '¿Qué tipo de ecuación quiere resolver?'
    PRINT*, '1) Elíptica'
    PRINT*, '2) Parabólica'
    PRINT*, '3) Hiperbólica'
    READ*, e
    SELECT CASE(e)
        CASE(1)
            CALL Eliptica()
        CASE(2)
            CALL Parabolica()
        CASE(3)
            CALL Hiperbolica()
    END SELECT



    CONTAINS

        SUBROUTINE Eliptica()

            REAL(8) a, b, c, d, h, tol, error, w
            INTEGER m, n, i, j, e, iter, max_iter
            REAL(8), ALLOCATABLE :: U(:,:), UN(:,:)


            OPEN(UNIT=1, FILE='Condiciones de contorno.txt', ACCESS='sequential', ACTION='read')
            iter=0
!            PRINT*, 'Ingrese los límites del dominio:'
!            PRINT*, 'Límite izquierdo a:'
!            READ*, a
!            PRINT*, 'Límite derecho b:'
!            READ*, b
!            PRINT*, 'Límite inferior c:'
!            READ*, c
!            PRINT*, 'Límite superior d:'
!            READ*, d
            READ(1,'(F10.5)') a
            READ(1,'(F10.5)') b
            READ(1,'(F10.5)') c
            READ(1,'(F10.5)') d
            READ(1,'(F10.5)') h
            m=NINT(ABS((b-a)/h))                                        !m es el número de intervalos horizontales
            n=NINT(ABS((d-c)/h))                                        !n es el número de intervalos verticales
            ALLOCATE(U(0:m,0:n), UN(0:m,0:n) )                           !Mi matriz U va a tener tamaño (m+1)x(n+1)
            PRINT*, m
            PRINT*, n
            PRINT*, h
            U=0.0                                                       !El valor semilla tiene bastante influencia en el valor final
            PRINT*, 'Ingrese el valor de la tolerancia:'
            READ*, tol
            error=10*tol
            DO j=0, n
                READ(1,'(F10.5)', ADVANCE='no') U(0,j)                  !Condiciones de contorno del borde izquierdo
!                PRINT*, U(0,j)
            END DO
            READ(1,*)
            DO j=0, n
                READ(1,'(F10.5)', ADVANCE='no') U(m,j)                !Condiciones de contorno del borde derecho
!                PRINT*, U(m,j)
            END DO
            READ(1,*)
            DO i=0, m
                READ(1,'(F10.5)', ADVANCE='no') U(i,0)                  !Condiciones de contorno del borde inferior
!                PRINT*, U(i,0)
            END DO
            READ(1,*)
            DO i=0, m
                READ(1,'(F10.5)', ADVANCE='no') U(i,n)                !Condiciones de contorno del borde superior
!                PRINT*, U(i,n)
            END DO
            CLOSE(1)
            PRINT*, 'Seleccione el método de resolución:'
            PRINT*, '1) Jacobi'
            PRINT*, '2) Gauss-Seidel'
            PRINT*, '3) Sobrerrelajación sucesiva'
            READ*,e
            PRINT*, 'Si nunca llega a cumplir la cota de error ¿en qué iteración querés parar? (Sugerencia:100)'
            READ*, max_iter
            SELECT CASE(e)
                CASE(1) !----------------------------------------------------Jacobi
                    UN=U
                    DO WHILE ((error>=tol) .AND. (iter<=max_iter))
                        DO i=1, m-1
                            DO j=1, n-1
                                UN(i,j)=(U(i-1,j)+U(i+1,j)+U(i,j-1)+U(i,j+1))/4.0
                            END DO
                        END DO
                        error=MAXVAL(ABS(UN-U))
                        iter=iter+1
                        U=UN
                    END DO
                CASE(2) !-------------------------------------------------Gauss-Seidel
                    UN=U
                    DO WHILE ((error>=tol) .AND. (iter<=max_iter))
                        DO i=1, m-1
                            DO j=1, n-1
                                UN(i,j)=(UN(i-1,j)+UN(i+1,j)+UN(i,j-1)+UN(i,j+1))/4.0
                                !////////////////////////////////////////////////////
                                  !if(i==2)then
                                  !   UN(1,1)=50.; UN(3,1)=100. ;UN(4,1)=100. !Corrijo nodos interiores conocidos
                                  !end if
                                  !if((i==4).and.(j==5))then
                                  !   UN(4,3)=100. !Corrijo nodos interiores conocidos
                                  !end if  
                                !////////////////////////////////////////////////////
                            END DO
                        END DO
                        error=MAXVAL(ABS(U-UN))
                        U=UN
                        iter=iter+1
                    END DO
                    !///////////////////////////////////////////////////////////
                    write(*,*)'te acordaste de borrar las condiciones fijas no?'
                    write(*,*) 'error:'
                    write(*,*) error
                    write(*,*)
                    !///////////////////////////////////////////////////////////
                CASE(3)  !----------------------------------------------Sobrerrelajación sucesiva
                    w=4/(2+SQRT(4-(cos(Pi/m)+cos(Pi/n))**2))
                    PRINT*, 'w=',w
                    UN=U
                    DO WHILE ((error>=tol) .AND. (iter<=max_iter))
                        DO i=1, m-1
                            DO j=1, n-1
                                UN(i,j)=UN(i,j)+w*(UN(i+1,j)+UN(i-1,j)+UN(i,j+1)+UN(i,j-1)-4*UN(i,j))/4
                            END DO
                        END DO
                        error=MAXVAL(ABS(U-UN))
                        U=UN
                        iter=iter+1
                    END DO
            END SELECT
            OPEN(UNIT=1, FILE='Solución elíptica.dat', STATUS='replace')
            DO j=0, n
                DO i=0, m
                    WRITE(1,'(3F10.5)') a+i*h, c+j*h, U(i,j)
                    write(0,'(3F10.5)',advance='no') U(i,j) !ESCRIBE LOS PUNTOS EN LA PANTALLA
                END DO
                WRITE(1,*)
                write(0,*) !SALTO
            END DO
            CLOSE(1, STATUS='keep')
            CALL SYSTEM("C:\gnuplot\bin\gnuplot.exe -persist Eliptica_script.p")
            DEALLOCATE(U)
            DEALLOCATE(UN)
            PRINT*, iter
        END SUBROUTINE Eliptica

        SUBROUTINE Parabolica()

            REAL(8) a, b, h, k, r, tf, p
            INTEGER m, n, i, j, e
            REAL(8), ALLOCATABLE :: U(:,:), DI(:), DS(:), DP(:), TI(:)


            OPEN(UNIT=1, FILE='Condiciones iniciales parabolica.txt', ACCESS='sequential', ACTION='read')
!            PRINT*, 'Ingrese los límites del intervalo:'
!            PRINT*, 'Límite inicial a:'
!            READ*, a
!            PRINT*, 'Límite final b:'
!            READ*, b
            READ(1,'(F10.5)') a
            READ(1,'(F10.5)') b
            READ(1,'(F15.10)') h
            READ(1,'(F15.10)') p
!           p=p
            m=NINT(ABS((b-a)/h))
            PRINT*, 'Ingrese el valor de tiempo final:'
            READ*, tf
            PRINT*, '¿Va a ingresar el valor de delta t o fijar el valor de r?'
            PRINT*, '1) Delta t'
            PRINT*, '2) Fijar r'
            READ*, e
            SELECT CASE(e)
                CASE(1)
                    PRINT*, 'Ingrese el delta t'
                    READ*, k
                    r=p*k/(h**2)
                CASE(2)
                    PRINT*, 'Ingrese el valor de r'
                    READ*, r
                    k=r*h**2/p
            END SELECT
            n=NINT(tf/k)
            ALLOCATE(U(0:m,0:n))
            U=0.0
            DO i=0, m
                READ(1,'(F10.5)', ADVANCE='no') U(i,0)
            END DO
!            DO j=1, n
!                U(:,j)=U(:,0)
!            END DO
            CLOSE(1)
            WRITE(*,'(A17,F11.8,A17,F11.7,A31)') 'El valor de r es ',r,' y el delta t es ',k,' ¿qué método desea utilizar?'
            PRINT*, '1) Método explícito'
            PRINT*, '2) Método de Crank-Nicolson'
            READ*, e
            SELECT CASE(e)
                CASE(1)                                                 !Método explícito
                    DO j=0, n-1
                        
                        !U(0,j+1)=2*r*U(1,j)+(1-2*r)*U(0,j) !CONDICION DE BORDE POR DEFECTO
                        U(0,j+1)=0. !CONDICION DE BORDE PERSONALIZADA
                        
                        DO i=1, m-1
                            U(i,j+1)=r*(U(i+1,j)+U(i-1,j))+(1-2*r)*U(i,j)
                        END DO
                        
                        !U(m,j+1)=2*r*U(m-1,j)+(1-2*r)*U(m,j) !CONDICION DE BORDE POR DEFECTO
                        U(m,j+1)=0. !CONDICION DE BORDE PERSONALIZADA
                        
                    END DO
                CASE(2)                                                 !Crank-Nicolson
                    ALLOCATE(DI(m-1))
                    ALLOCATE(DP(m-1))
                    ALLOCATE(DS(m-1))
                    ALLOCATE(TI(m-1))
                    DO j=0, n
                          U(0,j+1)=0.    !CONDICION DE BORDE
                          U(m,j+1)=0.   !CONDICIONES DE BORDE
                        DI=-r
                        DS=-r
                        DI(1)=0.0
                        DS(m-1)=0.0
                        DP=2+2*r
                        DO i=1, m-1
                            TI(i)=r*U(i-1,j)+(2-2*r)*U(i,j)+r*U(i+1,j)
                        END DO
                        TI(1)=TI(1)+r*U(0,j+1)                          !Hasta acá armo las tres diagonales y el vector de términos independientes
                        TI(m-1)=TI(m-1)+r*U(m,j+1)                      !Como los términos independientes tienen metidos los valores del tiempo anterior tengo que recalcularlos cada vez que calculo un tiempo nuevo
                        DS(1)=DS(1)/DP(1)                               !Acá arranco a aplicar Thomas
                        TI(1)=TI(1)/DP(1)
                        DO i=2, m-2
                            DS(i)=DS(i)/(DP(i)-DS(i-1)*DI(i))
                        END DO
                        DO i=2, m-1
                            TI(i)=(TI(i)-TI(i-1)*DI(i))/(DP(i)-DS(i-1)*DI(i))
                        END DO                                          !Acá termina Thomas
                        U(m-1,j+1)=TI(m-1)                              !Y acá empiezo a despejar la solución que queda guardada en la siguiente columna de U que corresponde al siguiente tiempo
                        DO i=m-2, 1, -1
                            U(i,j+1)=TI(i)-DS(i)*U(i+1,j+1)
                        END DO                                          !Acá tengo los nuevos valores guardados en La siguiente colummna de U

                    END DO                                              !Y vuelvo a repetir el proceso para calcular el tiempo siguiente
         
            END SELECT
!            OPEN(UNIT=1, FILE='Solución parabólica.dat', STATUS='replace')
            PRINT*, '¿Necesitás U=f(x) o U=f(t)?'
            PRINT*, '1) U=f(x)'
            PRINT*, '2) U=f(t)'
            PRINT*, '3) Graficar el ultimo resultado'
            READ*, e
            SELECT CASE(e)
                CASE(1)
                    OPEN(UNIT=1, FILE='Solución parabólica.dat', STATUS='replace')
                    DO i=0, m
                        WRITE(1,'(F10.5)', ADVANCE='no') i*h
                        DO j=0, n
                            WRITE(1,'(F10.5)', ADVANCE='no') U(i,j)
                        END DO
                        WRITE(1,*)
                    END DO
                CASE(2)
                    OPEN(UNIT=1, FILE='Solución parabólica.dat', STATUS='replace')
                    DO j=0, n
                        WRITE(1,'(F15.10)', ADVANCE='no') j*k
                        DO i=0, m
                            WRITE(1,'(F15.10)', ADVANCE='no') U(i,j)
                        END DO
                        WRITE(1,*)
                    END DO
                 case(3)
                      OPEN(UNIT=1, FILE='Solución parabólica.dat', STATUS='old')
                      write(*,*)'vos no viste nada...'                    
            END SELECT

            CLOSE(1, STATUS='keep')
            CALL SYSTEM("C:\gnuplot\bin\gnuplot.exe -persist Parabolica_script.p")
            DEALLOCATE(U)
        END SUBROUTINE Parabolica

        SUBROUTINE Hiperbolica()

            REAL(8) a, b, h, p, tf, k, r
            INTEGER i, j, m, n
            REAL(8), ALLOCATABLE :: U(:,:), v(:)


            OPEN(UNIT=1, FILE='Condiciones iniciales hiperbolica.txt', ACCESS='sequential', ACTION='read')
!            PRINT*, 'Ingrese los límites del intervalo:'
!            PRINT*, 'Límite inicial a:'
!            READ*, a
!            PRINT*, 'Límite final b:'
!            READ*, b
            READ(1,'(F10.5)') a
            READ(1,'(F10.5)') b
            READ(1,'(F10.5)') h
            READ(1,'(F10.5)') p
!           p=p
            m=NINT(ABS((b-a)/h))
            PRINT*, 'Ingrese el valor de tiempo final:'
            READ*, tf
            PRINT*, '¿Va a ingresar el valor de delta t o fijar el valor de r?'
            PRINT*, '1) Delta t'
            PRINT*, '2) Fijar r'
            READ*, e
            SELECT CASE(e)
                CASE(1)
                    PRINT*, 'Ingrese el delta t'
                    READ*, k
                    r=p*(k/h)**2
                CASE(2)
                    PRINT*, 'Ingrese el valor de r'
                    READ*, r
                    k=SQRT(r/p)*h
            END SELECT
            n=NINT(ABS(tf/k))
            ALLOCATE(U(0:m,0:n))
            ALLOCATE(v(m-1))
            DO i=1, m-1
                READ(1,'(F10.5)', ADVANCE='no') v(i)
            END DO
            READ(1,*)
            DO i=0, m
                READ(1,'(F10.5)', ADVANCE='no') U(i,0)
            END DO
            CLOSE(1)
            U(0,:)=U(0,0)
            U(m,:)=U(m,0)
            DO i=1, m-1
                U(i,1)=r*(U(i+1,0)+U(i-1,0))/2+v(i)*k+(1-r)*U(i,0)
            END DO
            DO j=1, n-1
                DO i=1, m-1
                    U(i,j+1)=r*(U(i+1,j)+U(i-1,j))-U(i,j-1)+2*(1-r)*U(i,j)
                END DO
            END DO
            OPEN(UNIT=1, FILE='Solución hiperbólica.dat', STATUS='replace')
            PRINT*, '¿Necesitás U=f(x) o U=f(t)?'
            PRINT*, '1) U=f(x)'
            PRINT*, '2) U=f(t)'
            READ*, e
            SELECT CASE(e)
                CASE(1)
                    DO i=0, m
                        WRITE(1,'(F10.5)', ADVANCE='no') i*h
                        DO j=0, n
                            WRITE(1,'(F10.5)', ADVANCE='no') U(i,j)
                        END DO
                        WRITE(1,*)
                    END DO
                CASE(2)
                    DO j=0, n
                        WRITE(1,'(F10.5)', ADVANCE='no') j*k
                        DO i=0, m
                            WRITE(1,'(F10.5)', ADVANCE='no') U(i,j)
                        END DO
                        WRITE(1,*)
                    END DO
            END SELECT
            CALL SYSTEM("C:\gnuplot\bin\gnuplot.exe -persist Hiperbolica_script.p")
            DEALLOCATE(U)
            DEALLOCATE(v)
        END SUBROUTINE Hiperbolica
END PROGRAM EDDP

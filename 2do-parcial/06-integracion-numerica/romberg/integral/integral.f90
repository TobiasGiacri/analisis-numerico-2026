PROGRAM Integral
IMPLICIT NONE

    INTEGER n, i, e                                                     !Acá te va a tirar un warning porque si dejás el menú comentado
    REAL(8) h, Resultado, a, b, x                                       !la variable Resultado está declarada al pedo. Pero compila igual
    REAL(8), ALLOCATABLE :: v(:)


!---------------Si te dan un conjunto de puntos---------------
!    PRINT*, 'Ingrese la cantidad de puntos:'
!    READ*, n
!    PRINT*, 'Ingrese el tamaño del intervalo h:'
!    READ*, h
!    ALLOCATE(v(n))
!    DO i=1, n
!        PRINT*, 'Ingrese el valor del punto ',i,':'
!        READ*, v(i)
!    END DO

!---------------Si te dan una función---------------
    PRINT*, 'Ingrese los límites de integración'
    PRINT*, 'a'
    READ*, a
    PRINT*, 'b'
    READ*, b
    PRINT*, '¿Vas a ingresar el h o el n?'
    PRINT*, '1) Tengo el h'
    PRINT*, '2) Tengo el n'
    READ*, e
    SELECT CASE(e)
        CASE(1)
            PRINT*, 'Ingresá el valor de h'
            READ*, h
            n=1+NINT((b-a)/h)
        CASE(2)
            PRINT*, 'Ingresá el valor de n'
            READ*, n
            h=(b-a)/(n-1)
    END SELECT
    ALLOCATE(v(n))
    DO i=1, n
        x=a+(i-1)*h                                                     !Esto no se toca
        v(i)=tan(x)                                                     !Acá tenés que poner la funcion que te den en funcion de x
    END DO
!------------------Hasta acá------------------



!    PRINT*, 'Seleccione el método de integración'                       !Si descomentás esto tenés un menú para elegir el método
!    PRINT*, '1) Trapecios'                                              !Si lo dejás así como está te lo calcula por los 4 métodos
!    PRINT*, '2) Un tercio de Simpson'                                   !Prefiero dejarlo así para comparar resultados
!    PRINT*, '3) Tres octavos de Simpson'                                !Pero un tercio de simpson necesita una cantidad impar de puntos para funcionar
!    PRINT*, '4) Romberg'
!    READ*, e
!    SELECT CASE(e)
!        CASE(1)
!            Resultado=Trapecios(n,h,v)
!        CASE(2)
!            Resultado=UnoTresSimpson(n,h,v)
!        CASE(3)
!            Resultado=TresOchoSimpson(n,h,v)
!        CASE(4)
!            Resultado=Romberg(n,h,v)
!    END SELECT
!    PRINT*, 'El resultado de la integral es :', Resultado

    PRINT*, 'El resultado por trapecios es: ', Trapecios(n,h,v)
    PRINT*, 'El resultado por un tercio de Simpson es: ', UnoTresSimpson(n,h,v)
    PRINT*, 'El resultado por tres octavos de Simpson es: ', TresOchoSimpson(n,h,v)
    PRINT*, 'El resultado por Romberg es :', Romberg(n,h,v)
    DEALLOCATE(v)

CONTAINS

    FUNCTION Trapecios(n,h,v)
        INTEGER n
        REAL(8), DIMENSION(n) :: v
        REAL(8) Trapecios, S, h

        S=v(1)
        DO i=2, n-1
            S=S+2*v(i)
        END DO
        Trapecios=(S+v(n))*h/2
    END FUNCTION

    FUNCTION UnoTresSimpson(n,h,v)                                      !IMPORTANTE: n tiene que ser un número IMPAR
        INTEGER n
        REAL(8), DIMENSION(n) :: v
        REAL(8) UnoTresSimpson, S, h

        S=v(1)
        DO i=2, n-1, 2
            S=S+4*v(i)
        END DO
        DO i=3, n-2, 2
            S=S+2*v(i)
        END DO
        UnoTresSimpson=(S+v(n))*h/3
    END FUNCTION UnoTresSimpson

    FUNCTION TresOchoSimpson(n,h,v)
        INTEGER n
        REAL(8), DIMENSION(n) :: v
        REAL(8) TresOchoSimpson, S, h

        S=v(1)
        DO i=2, n-1
            S=S+3*v(i)
        END DO
        DO i=4, n-3, 3
            S=S-v(i)
        END DO
        TresOchoSimpson=(S+v(n))*3*h/8
    END FUNCTION TresOchoSimpson

    FUNCTION Romberg(n,h,v)
        INTEGER n,i,j,nt,nv,step
        REAL(8) h, Romberg, v(n)
        REAL(8), ALLOCATABLE :: t(:)

        step=n-1
        nt=NINT(LOG(REAL(step))/LOG(2.))
        ALLOCATE(t(0:nt))

        DO i=0, nt
            t(i)=Trapecios(NINT(2.**i)+1,step*h,v(::step))
            step=step/2
        END DO
        nv=nt-1
        DO j=2, nt+1
            DO i=0, nv
                t(i)=(4**(j-1)*t(i+1)-t(i))/(4**(j-1)-1)
            END DO
            nv=nv-1
        END DO
        Romberg=t(0)
        DEALLOCATE(t)
    END FUNCTION Romberg

END PROGRAM

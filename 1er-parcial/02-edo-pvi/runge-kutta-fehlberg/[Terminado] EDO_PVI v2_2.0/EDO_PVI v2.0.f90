!IMPORTANTE
!Paso este programa para que lo usen como un modelo
!Si se te ocurre usar este programa así como está en el parcial, no me hago cargo de ninguna falla que pueda llegar a tener
!Del mismo modo, si aprobás con este programa, el crédito es todo mío
!Es tu responsabilidad leer los comentarios y calentarte en entender lo que significan


PROGRAM EDO_PVI
IMPLICIT NONE

    INTEGER, PARAMETER :: cant_ec=2                                     !cant_ec es la cantidad de variables DEPENDIENTES y derivadas, menos las de mayor orden
                                                                        !Una forma facil de darte cuenta es que necesitas 'cant_ec' condiciones iniciales
                                                                        !Si cambia cant_ec hay que cambiar el script para poder graficar
                                                                        !todas las variables y sus derivadas. Hay que ver en qué columna
                                                                        !del archivo cae cada variable y corregirlo en el script
    REAL(8) h, xf, tol, alfa
    INTEGER max_iter, a, b, c, iter
    REAL(8), DIMENSION(0:cant_ec) :: vi, v, erkf, e, vh, vh2

    iter=0
    c=0

!Ingreso de condiciones iniciales                                       Descomentar y/o agregar las lineas que hagan falta
    PRINT*,'Ingrese el valor inicial de t:'
    READ*, vi(0)
    PRINT*,'Ingrese el valor inicial de y:'
    READ*, vi(1)
    PRINT*,'Ingrese el valor inicial de y prima:'
    READ*, vi(2)
    !PRINT*,'Ingrese el valor inicial de y segunda:'
    !READ*, vi(3)
    !PRINT*,'Ingrese el valor inicial de y2:'
    !READ*, vi(4)
    !PRINT*,'Ingrese el valor inicial de y2 prima:'
    !READ*, vi(5)
    !PRINT*,'Ingrese el valor inicial de y2 segunda:'
    !READ*, vi(6)
    !PRINT*,'Ingrese el valor inicial de y3:'
    !READ*, vi(7)
    !PRINT*,'Ingrese el valor inicial de y3 prima:'
    !READ*, vi(8)
    !PRINT*,'Ingrese el valor inicial de y3 segunda:'
    !READ*, vi(9)

    v=vi
    OPEN(UNIT=1, FILE='datos.dat', STATUS='replace')
    PRINT*,'¿Va a indicar el valor final o el número de iteraciones?'
    PRINT*,'1. Valor final'                                             !Recomendado
    PRINT*,'2. Iteraciones'
    READ*, a
    IF (a==1) THEN
        PRINT*,'Ingrese el valor final del intervalo:'
        READ*, xf
    ELSE IF (a==2) THEN
        PRINT*,'Ingrese el número de iteraciones:'
        READ*, max_iter
        xf=vi(0)+h*max_iter
    END IF
    PRINT*,'Seleccione el método de aproximación'
    PRINT*,'1. Euler Simple'
    PRINT*,'2. Euler Modificado'
    PRINT*,'3. Euler Mejorado'
    PRINT*,'4. Runge-Kutta'
    PRINT*,'5. Runge-Kutta-Fehlberg'
    READ*, b
    PRINT*,'Ingrese el valor del incremento h:'
    READ*, h
    PRINT*,'¿Desea ajustar el paso h? 1 (UNO) para ajustar, cualquier otro NUMERO ENTERO para no ajustar'
    READ*, c
    IF (c==1) THEN
        PRINT*,'Ingrese el valor de la tolerancia:'
        READ*, tol
        WRITE(*,'(I5,7F18.6)') iter, vi, h, e                           !En estas líneas hay que cambiar el 'X'F18.4
        WRITE(1,'(I5,7F18.6)') iter, vi, h, e                           !Donde 'X' es cant_ec+1 por las componentes de vi, 1 más para h y cant_ec+1 por las componentes de e
        SELECT CASE(b)                                                  !Total: X=2*cant_ec+3
            CASE(1)
                DO WHILE (v(0)<xf)
                    vh=Euler_Simple(v,h)
                    vh2=Euler_Simple(v,h/2.0)
                    vh2=Euler_Simple(vh2,h/2.0)
                    e=ABS(vh-vh2)
                    IF (MAXVAL(e)>tol) THEN
                        h=h/2.0
                    ELSE IF (MAXVAL(e)<=tol/100.0) THEN
                        h=2.0*h
                    ELSE
                        iter=iter+1
                        v=vh
                    END IF
                    WRITE(*,'(I5,7F18.6)') iter, v, h, e                !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,7F18.6)') iter, v, h, e                !Donde ´X´=2*cant_ec+3
                END DO
            CASE(2)
                DO WHILE (v(0)<xf)
                    vh=Euler_Modificado(v,h)
                    vh2=Euler_Modificado(v,h/2.0)
                    vh2=Euler_Modificado(vh2,h/2.0)
                    e=ABS(vh-vh2)
                    IF (MAXVAL(e)>tol) THEN
                        h=h/2.0
                    ELSE IF (MAXVAL(e)<=tol/100.0) THEN                 !Si hace un loop infinito cuando ajusta el paso h hay que agrandar el denominador
                        h=2.0*h
                    ELSE
                        iter=iter+1
                        v=vh
                    END IF
                    WRITE(*,'(I5,7F18.6)') iter, v, h, e                !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,7F18.6)') iter, v, h, e                !Donde ´X´=2*cant_ec+3
                END DO
            CASE(3)
                DO WHILE (v(0)<xf)
                    vh=Euler_Mejorado(v,h)
                    vh2=Euler_Mejorado(v,h/2.0)
                    vh2=Euler_Mejorado(vh2,h/2.0)
                    e=ABS(vh-vh2)
                    IF (MAXVAL(e)>tol) THEN
                        h=h/2.0
                    ELSE IF (MAXVAL(e)<=tol/100.0) THEN
                        h=2.0*h
                    ELSE
                        iter=iter+1
                        v=vh
                    END IF
                    WRITE(*,'(I5,7F18.6)') iter, v, h, e                !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,7F18.6)') iter, v, h, e                !Donde ´X´=2*cant_ec+3
                END DO
            CASE(4)
                DO WHILE (v(0)<xf)
                    vh=RK4(v,h)
                    vh2=RK4(v,h/2.0)
                    vh2=RK4(vh2,h/2.0)
                    e=ABS(vh-vh2)
                    IF (MAXVAL(e)>tol) THEN
                        h=h/2.0
                    ELSE IF (MAXVAL(e)<=tol/100.0) THEN
                        h=2.0*h
                    ELSE
                        iter=iter+1
                        v=vh
                    END IF
                    WRITE(*,'(I5,7F18.6)') iter, v, h, e                !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,7F18.6)') iter, v, h, e                !Donde ´X´=2*cant_ec+3
                END DO
            CASE(5)
                DO WHILE (v(0)<xf)
                    vh=RKF(v,h,erkf)
                    IF (tol>MAXVAL(ABS(erkf))) THEN
                        alfa=0.2
                    ELSE
                        alfa=0.22
                    END IF
                    iter=iter+1
                    h=h*(tol/MAXVAL(ABS(erkf)))**alfa
                    v=RKF(v,h,erkf)
                    WRITE(*,'(I5,7F18.6)') iter, v, h, erkf             !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,7F18.6)') iter, v, h, erkf             !Donde ´X´=2*cant_ec+3
                END DO
            CASE DEFAULT
                PRINT*,'Tenés que elegir un número del 1 al 5, ¿sos pelotudo o tus papás son primos? No es tan complicado'
        END SELECT
    ELSE                                                                !OJO ACÁ
        WRITE(*,'(I5,4F18.6)') iter, vi, h                              !En estas líneas hay que cambiar el ´X´F18.6
        WRITE(1,'(I5,4F18.6)') iter, vi, h                              !Donde ´X´ ahora es cant_ec+1 por vi y 1 más por h
        SELECT CASE(b)                                                  !Total: X=cant_ec+2
            CASE(1)
                DO WHILE (v(0)<xf)
                    v=Euler_Simple(v,h)
                    iter=iter+1
                    WRITE(*,'(I5,4F18.6)') iter, v, h                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,4F18.6)') iter, v, h                   !Donde ´X´=cant_ec+2
                END DO
            CASE(2)
                DO WHILE (v(0)<xf)
                    v=Euler_Modificado(v,h)
                    iter=iter+1
                    WRITE(*,'(I5,4F18.6)') iter, v, h                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,4F18.6)') iter, v, h                   !Donde ´X´=cant_ec+2
                END DO
            CASE(3)
                DO WHILE (v(0)<xf)
                    v=Euler_Mejorado(v,h)
                    iter=iter+1
                    WRITE(*,'(I5,4F18.6)') iter, v, h                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,4F18.6)') iter, v, h                   !Donde ´X´=cant_ec+2
                END DO
            CASE(4)
                DO WHILE (v(0)<xf)
                    v=RK4(v,h)
                    iter=iter+1
                    WRITE(*,'(I5,4F18.6)') iter, v, h                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,4F18.6)') iter, v, h                   !Donde ´X´=cant_ec+2
                END DO
            CASE(5)
                DO WHILE (v(0)<xf)
                    v=RKF(v,h,erkf)
                    iter=iter+1
                    WRITE(*,'(I5,7F18.6)') iter, v, h, v_prima(v)                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,7F18.6)') iter, v, h, v_prima(v)                   !Donde ´X´=cant_ec+2
                END DO
            CASE DEFAULT
                PRINT*,'Tenés que elegir un número del 1 al 5, ¿sos pelotudo o tus papás son primos? No es tan complicado'
            END SELECT
    END IF
    CLOSE(1, STATUS='keep')
    CALL SYSTEM("gnuplot -persist 'Solver_PVI_script_v2.0.p'")


CONTAINS

    FUNCTION v_prima(v)
        REAL(8), DIMENSION(0:cant_ec) :: v, v_prima                     !En este ejemplo, F es la fuerza externa
        REAL(8), PARAMETER :: k=24500.0, c=928.0, M=238.17                       !M es la masa, K es la constante del resorte y C es la del amortiguador
        REAL(8) F
        
            F=-100+750*cos(25*v(0))                                                      !No es necesario hacerlo así, pero queda más prolijo
            v_prima(0)=1.0                                              !No tocar, dx/dx=1 SIEMPRE
            v_prima(1)=v(2)
            v_prima(2)=(F-k*v(1)-c*v(2))/M                                             !Acá va la derivada de mayor orden
            !v_prima(3)=4-v(1)+2*v(2)                                          !Descomentar y/o agregar las que hagan falta
            !v_prima(4)=
            !v_prima(5)=
            !v_prima(6)=
            !v_prima(7)=
            !v_prima(8)=
            !v_prima(9)=

    END FUNCTION v_prima

    FUNCTION Euler_Simple(v,h)
        REAL(8), DIMENSION(0:cant_ec) :: v, Euler_Simple
        REAL(8), INTENT(IN) :: h

            Euler_Simple=v+h*v_prima(v)

    END FUNCTION Euler_Simple

    FUNCTION Euler_Modificado(v,h)
        REAL(8), DIMENSION(0:cant_ec) :: v, Euler_Modificado
        REAL(8), INTENT(IN) :: h

            Euler_Modificado=v+h*(v_prima(v)+v_prima(Euler_Simple(v,h)))/2.0

    END FUNCTION Euler_Modificado

    FUNCTION Euler_Mejorado(v,h)
        REAL(8), DIMENSION(0:cant_ec) :: v, Euler_Mejorado
        REAL(8), INTENT(IN) :: h

            Euler_Mejorado=v+h*v_prima(Euler_Simple(v,h/2.0))

    END FUNCTION Euler_Mejorado

    FUNCTION RK4(v,h)
        REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4, RK4
        REAL(8), INTENT(IN) :: h

            k1=h*v_prima(v)
            k2=h*v_prima(v+k1/2.0)
            k3=h*v_prima(v+k2/2.0)
            k4=h*v_prima(v+k3)
            RK4=v+(k1+2.0*k2+2.0*k3+k4)/6.0

    END FUNCTION RK4

    FUNCTION RKF(v,h,e)
        REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4, k5, k6, RKF
        REAL(8), DIMENSION(0:cant_ec), INTENT(OUT) :: e
        REAL(8), INTENT(IN) :: h

            k1=h*v_prima(v)
            k2=h*v_prima(v+k1/4.0)
            k3=h*v_prima(v+(3.0*k1+9.0*k2)/32.0)
            k4=h*v_prima(v+(1932.0*k1-7200.0*k2+7296.0*k3)/2197.0)
            k5=h*v_prima(v+439.0*k1/216.0-8.0*k2+3680.0*k3/513.0-845.0*k4/4104.0)
            k6=h*v_prima(v-8.0*k1/27.0+2.0*k2-3544.0*k3/2565.0+1859.0*k4/4104.0-11.0*k5/40.0)
            RKF=v+(25.0*k1/216.0+1408.0*k3/2565.0+2197.0*k4/4104.0-k5/5.0)
            e=k1/360.0-128.0*k3/4275.0-2197.0*k4/75240.0+k5/50.0+2.0*k6/55.0

    END FUNCTION RKF
END PROGRAM EDO_PVI

PROGRAM EDO_PVI
IMPLICIT NONE

    INTEGER, PARAMETER :: cant_ec=2                                     !cant_ec es la cantidad de variables DEPENDIENTES y derivadas, menos las de mayor orden
                                                                        
                                                                        
                                                                        
                                                                        
    REAL(8) h, xf, tol, alfa
    INTEGER b, c, iter
    REAL(8), DIMENSION(0:cant_ec) :: vi, v, erkf, e, vh, vh2

    iter=0
    c=0

    !Paso y xfinal
    h=0.1
    xf=50

    !Valores iniciales
    vi(0)=0.0
    vi(1)=120.0
    vi(2)=7.0
    !vi(3)=0.0
    !vi(4)=0.0
    !vi(5)=0.0

    v=vi

    OPEN(UNIT=1, FILE='datos.dat', STATUS='replace')
    PRINT*,'Seleccione el método de aproximación'
    PRINT*,'1. Euler Simple'
    PRINT*,'2. Euler Modificado'
    PRINT*,'3. Euler Mejorado'
    PRINT*,'4. Runge-Kutta'
    PRINT*,'5. Runge-Kutta-Fehlberg'
    READ*, b
    PRINT*,'¿Desea ajustar el paso h? (si=1)'
    READ*, c
    IF (c==1) THEN
        PRINT*,'Ingrese el valor de la tolerancia:'
        READ*, tol
        WRITE(*,'(I5,7F18.6)') iter, vi, h, e                           !En estas líneas hay que cambiar el 'X'F18.4
        WRITE(1,'(I5,7F18.6)') iter, vi, h, e                           !Total: X=2*cant_ec+3
        SELECT CASE(b)                                                 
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
                PRINT*,'Opcion incorrecta'
        END SELECT
    ELSE                                                                !OJO ACÁ (Ahora no ajusto el paso)
        WRITE(*,'(I5,4F18.6)') iter, vi, h                              !En estas líneas hay que cambiar el ´X´F18.6
        WRITE(1,'(I5,4F18.6)') iter, vi, h                              !Total: X=cant_ec+2
        SELECT CASE(b)                                                  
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
                    WRITE(*,'(I5,4F18.6)') iter, v, h, v_prima(v)                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,4F18.6)') iter, v, h, v_prima(v)                   !Donde ´X´=cant_ec+2
                END DO
            CASE DEFAULT
                PRINT*,'Opcion incorrecta'
            END SELECT
    END IF
    CLOSE(1, STATUS='keep')
    CALL SYSTEM("C:\gnuplot\bin\gnuplot.exe -persist Script2.p")


CONTAINS

    FUNCTION v_prima(v)
        REAL(8), DIMENSION(0:cant_ec) :: v, v_prima                    
        REAL(8), PARAMETER :: a=0.12, b=0.02, c=0.35, d=0.011                       
                                                               
            v_prima(0)=1.0                                              
            v_prima(1)=a*v(1)-b*v(1)*v(2)
            v_prima(2)=-c*v(2)+d*v(1)*v(2)                                       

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

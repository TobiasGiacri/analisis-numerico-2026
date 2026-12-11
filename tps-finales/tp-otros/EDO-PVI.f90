!///////////////////////////////////////////////////////////////////////////
!Programa para resolver sistemas EDO-PVI
!Última modificación: 6/7/20
!La base de este programa es el programa "EDO_PVI v2.0" que anda dando vueltas
!Aunque con ciertas modificaciones hechas por mí.

!CAMBIOS REALIZADOS:
!1) Los valores iniciales ahora se insertan via terminal.
!2) Al insertar los valores iniciales de manera manual, estos se guardan.
!3) Menú para elegir entre insertar valores de manera manual o cargar el
!   archivo mencionado antes, esto evita que en cada ejecución los tenga
!   que cargar de nuevo.

!INSTRUCCIONES DE USO:
!1) Definir el valor de cant_ec en la primer linea de programa (leer comentario)
!2) Definir las funciones derivadas en la subrutina v_prima
!3) Cambiar el script de gnuplot según sea necesario
!4) Compilar , construir y ejecutar

!///////////////////////////////////////////////////////////////////////////
PROGRAM EDO_PVI
IMPLICIT NONE

    INTEGER, PARAMETER :: cant_ec=4   !cant_ec es la cantidad de variables DEPENDIENTES y derivadas
                                      !, menos las de mayor orden.
                                      !Una forma facil de darte cuenta es que necesitas 'cant_ec'
                                      !condiciones iniciales.
                                      !Si cambia cant_ec hay que cambiar el script para poder graficar.
                                      !todas las variables y sus derivadas. Hay que ver en qué columna
                                      !del archivo cae cada variable y corregirlo en el script
    REAL(8) h, xf, tol, alfa !,error
    INTEGER max_iter, a, b, c, iter, i, op,aux
    REAL(8), DIMENSION(0:cant_ec) :: vi, v, erkf, e, vh, vh2

    iter=0
    c=0
!-----------------------------------------------------------------------    
    !Menú para el ingreso de las condiciones iniciales 
    write(*,*)'¿Acomodaste cant_ec, las derivadas y el script de gnuplot, no?'
    write(*,*)'1-Cargar valores iniciales manualmente'
    write(*,*)'2-Leer de valoresiniciales.dat'
    read(*,*) op
    select case (op)
       case(1)
          write(*,*)'Ingrese el valor inicial de t:'
          read(*,*) vi(0)
          do i=1,cant_ec  !Ingreso de condiciones iniciales 
             write(*,'(A31,I2,A2)')'Ingrese el valor inicial de v(',i,'):'
             read(*,*) vi(i)
          end do

         v=vi
         OPEN(UNIT=1, FILE='valoresiniciales.dat', STATUS='replace')
         write(1,'(I3)') cant_ec
         do i=0,cant_ec
            write(1,'(F10.6)') v(i)
         end do
         CLOSE(1, STATUS='keep')
       case(2)
         open(UNIT=1, FILE='valoresiniciales.dat', ACCESS='sequential', ACTION='read')
         read(1,'(I3)') aux 
         if (aux.NE.cant_ec) then
            write(*,*)'La cantidad de ecuaciones definidas en el archivo es'
            write(*,*)'distinta de la del programa, deberías corregirlo y recompilar.'
         end if
!acá deberia leer cant_ec directamente, pero cant_ec está puesto como parametro y todos los arrays del
!programa son de dimension fija. Para poder poner un valor de cant_ec sin necesidad de compilar de nuevo
!debería cambiar todo el código del programa para hacer que todos los vectores sean allocatables, cosa que
!no vale mucho la pena sabiendo que de todas formas voy a tener que recompilar cuando cambie las derivadas. 
         do i=0,cant_ec
            read(1,'(F10.6)') vi(i)
         end do
         v=vi
         CLOSE(1, STATUS='keep')
        case default
            write(*,*)'Había que elegir entre 1 y 2...' 
        end select
        
!-----------------------------------------------------------------------
    OPEN(UNIT=1, FILE='datos.dat', STATUS='replace')
    !OPEN(UNIT=11, FILE='error.dat', STATUS='replace')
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
    PRINT*,'4. Runge-Kutta-4'
    PRINT*,'5. Runge-Kutta-Fehlberg'
    READ*, b
    PRINT*,'Ingrese el valor del incremento h:'
    READ*, h
    PRINT*,'¿Desea ajustar el paso h?'
    write(*,*)'1-Si'
    write(*,*)'2-No'
    READ*, c
    
    IF (c==1) THEN   !CON AJUSTE DE PASO ###############################
        PRINT*,'Ingrese el valor de la tolerancia:'
        READ*, tol
        WRITE(*,'(I5,11F18.6)') iter, vi, h, e                          !En estas líneas hay que cambiar el 'X'F18.4
        WRITE(1,'(I5,11F18.6)') iter, vi, h, e                          !Donde 'X' es cant_ec+1 por las componentes de vi, 1 más para h y cant_ec+1 por las componentes de e
        SELECT CASE(b)                                                  !Total: X=2*cant_ec+3
            CASE(1) !EULER SIMPLE --------------------------------------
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
                    WRITE(*,'(I5,11F18.6)') iter, v, h, e                !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,11F18.6)') iter, v, h, e                !Donde ´X´=2*cant_ec+3
                END DO
            CASE(2) !EULER MODIFICADO ----------------------------------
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
                    WRITE(*,'(I5,11F18.6)') iter, v, h, e                !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,11F18.6)') iter, v, h, e                !Donde ´X´=2*cant_ec+3
                END DO
            CASE(3) !EULER MEJORADO ------------------------------------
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
                    WRITE(*,'(I5,11F18.6)') iter, v, h, e                !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,11F18.6)') iter, v, h, e                !Donde ´X´=2*cant_ec+3
                END DO
            CASE(4) !RUNGE-KUTTA 4TO ORDEN -----------------------------
                DO WHILE (v(0)<xf)
                    vh=RK4(v,h)
                    vh2=RK4(v,h/2.0)
                    vh2=RK4(vh2,h/2.0)
                    e=abs(vh-vh2)
                    !error=maxval(e)
                    IF (MAXVAL(e)>tol) THEN
                    !if (error>tol) then
                        h=(h/2.0)
                    ELSE IF (MAXVAL(e)<=tol/100.0) THEN
                    !else if (error<=tol/2.) then
                        h=(2.0*h)
                    ELSE
                        iter=iter+1
                        v=vh
                    END IF
                    WRITE(*,'(I5,11F18.4)') iter, v, h, e                !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,11F18.4)') iter, v, h, e                !Donde ´X´=2*cant_ec+3
                END DO
            CASE(5) !RUNGE-KUTTA FEHLBERGH -----------------------------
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
                    WRITE(*,'(I5,11F18.6)') iter, v, h, erkf             !En estas líneas hay que cambiar el ´X´F18.4
                    WRITE(1,'(I5,11F18.6)') iter, v, h, erkf             !Donde ´X´=2*cant_ec+3
                END DO
            CASE DEFAULT
                PRINT*,'Tenés que elegir un número del 1 al 5, No es tan complicado'
        END SELECT
    ELSE             !SIN AJUSTE DE PASO , OJO ACÁ #####################
       WRITE(*,'(I5,6F18.6)') iter, vi, h                               !En estas líneas hay que cambiar el ´X´F18.6
       WRITE(1,'(I5,6F18.6)') iter, vi, h                               !Donde ´X´ ahora es cant_ec+1 por vi y 1 más por h
        SELECT CASE(b)                                                  !Total: X=cant_ec+2
            CASE(1) !EULER SIMPLE --------------------------------------
                DO WHILE (v(0)<xf)
                    v=Euler_Simple(v,h)
                    iter=iter+1
                    WRITE(*,'(I5,6F18.6)') iter, v, h                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,6F18.6)') iter, v, h                   !Donde ´X´=cant_ec+2
                END DO
            CASE(2) !EULER MODIFICADO ----------------------------------
                DO WHILE (v(0)<xf)
                    v=Euler_Modificado(v,h)
                    iter=iter+1
                    WRITE(*,'(I5,6F18.6)') iter, v, h                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,6F18.6)') iter, v, h                   !Donde ´X´=cant_ec+2
                END DO
            CASE(3) !EULER MEJORADO ------------------------------------
                DO WHILE (v(0)<xf)
                    v=Euler_Mejorado(v,h)
                    iter=iter+1
                    WRITE(*,'(I5,6F18.6)') iter, v, h                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,6F18.6)') iter, v, h                   !Donde ´X´=cant_ec+2
                END DO
            CASE(4) !RUNGE-KUTTA 4TO ORDEN -----------------------------
                DO WHILE (v(0)<xf)
                    v=RK4(v,h)
                    iter=iter+1
                    WRITE(*,'(I5,6F18.6)') iter, v, h                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,6F18.6)') iter, v, h                   !Donde ´X´=cant_ec+2
                END DO
            CASE(5) !RUNGE-KUTTA FEHLBERG ------------------------------
                DO WHILE (v(0)<xf)
                    v=RKF(v,h,erkf)
                    iter=iter+1
                    WRITE(*,'(I5,11F18.6)') iter, v, h, v_prima(v)                   !En estas líneas hay que cambiar el ´X´F18.6
                    WRITE(1,'(I5,11F18.6)') iter, v, h, v_prima(v)

                END DO
            CASE DEFAULT
                PRINT*,'Tenés que elegir un número del 1 al 5,No es tan complicado'
            END SELECT
    END IF
   
    CLOSE(1, STATUS='keep')
    CLOSE(11, STATUS='keep')
    CALL SYSTEM("gnuplot -persist 'scriptEDO.p'")

!-----------------------------------------------------------------------------------
CONTAINS

!//////////////////////FUNCION DERIVADA//////////////////////////////////////////////
    FUNCTION v_prima(v)
        REAL(8), DIMENSION(0:cant_ec) :: v, v_prima
        REAL(8), PARAMETER :: ki=0.000163, kd=0.000476
            v_prima(0)=1.0 !siempre es 1 la derivada del termino independiente
            v_prima(1)=ki*v(3)*v(4)-kd*v(1)*v(2) !d[H]/dt
            v_prima(2)=ki*v(3)*v(4)-kd*v(1)*v(2) !d[OH]/dt
            v_prima(3)=kd*v(1)*v(2)-ki*v(3)*v(4) !d[E]/dt
            v_prima(4)=kd*v(1)*v(2)-ki*v(3)*v(4) !d[W]/dt
            !v_prima(5)=
            !v_prima(6)=
            !v_prima(7)=

    END FUNCTION v_prima
    
!/////////////////////////EULER SIMPLE//////////////////////////////////////////////
    FUNCTION Euler_Simple(v,h)
        REAL(8), DIMENSION(0:cant_ec) :: v, Euler_Simple
        REAL(8), INTENT(IN) :: h

            Euler_Simple=v+h*v_prima(v)

    END FUNCTION Euler_Simple
    
!///////////////////////EULER MODIFICADO////////////////////////////////////////////
    FUNCTION Euler_Modificado(v,h)
        REAL(8), DIMENSION(0:cant_ec) :: v, Euler_Modificado
        REAL(8), INTENT(IN) :: h

            Euler_Modificado=v+h*(v_prima(v)+v_prima(Euler_Simple(v,h)))/2.0

    END FUNCTION Euler_Modificado
    
!///////////////////////EULER MEJORADO//////////////////////////////////////////////
    FUNCTION Euler_Mejorado(v,h)
        REAL(8), DIMENSION(0:cant_ec) :: v, Euler_Mejorado
        REAL(8), INTENT(IN) :: h

            Euler_Mejorado=v+h*v_prima(Euler_Simple(v,h/2.0))

    END FUNCTION Euler_Mejorado
    
!///////////////////////RUNGE-KUTTA 4TO ORDEN///////////////////////////////////
    FUNCTION RK4(v,h)
        REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4, RK4
        REAL(8), INTENT(IN) :: h

            k1=h*v_prima(v)
            k2=h*v_prima(v+k1/2.0)
            k3=h*v_prima(v+k2/2.0)
            k4=h*v_prima(v+k3)
            RK4=v+(k1+2.0*k2+2.0*k3+k4)/6.0

    END FUNCTION RK4
    
!////////////////////////RUNGE-KUTTA FEHLBERG//////////////////////////////////////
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
!///////////////////////////////////////////////////////////////////////////////////////
END PROGRAM EDO_PVI

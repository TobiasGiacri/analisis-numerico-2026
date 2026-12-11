PROGRAM EDO
IMPLICIT NONE
!DEFINIR ANTES DE EJECUTAR:
!lim,cantec,vi,vderivada,script
!m de metodo p de paso
!cambiar la cantidad de columnas al escribir. Es decir, la primera es el tiempo, y la ultima siempre es el error.

INTEGER, PARAMETER :: cantec=1 !cantidad de elementos en cada vector menos 1
REAL(8), DIMENSION (0:cantec) :: vi,v,vaux1,vaux2,e
REAL(8) :: h,lim,tol,alfa
INTEGER :: m, p


 lim=0.09   !hasta donde llega el intervalo de t o x

!!!!!!!!!!VALORES INICIALES
 vi(0)=0.
 vi(1)=5.
 !vi(2)=0.
 !vi(3)=0.
 !vi(4)=0.

v=vi
PRINT*,'Seleccione el método de aproximación'
   PRINT*,'1. Euler Simple'
   PRINT*,'2. Euler Modificado'
   PRINT*,'3. Euler Mejorado'
   PRINT*,'4. Runge-Kutta'
   PRINT*,'5. Runge-Kutta-Fehlberg'
   READ*, m
   PRINT*,'Ingrese el valor del incremento h:'
   READ*, h
   
        
SELECT CASE(m)
CASE (1) !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!EULER SIMPLE
   OPEN (10, FILE='eulersimple.dat')
   write(10,'(4F15.5)') vi, vi(1),0.0                    
   PRINT*,'¿Desea ajustar el paso h? 1 para ajustar'
   READ*, p
   IF (p==1) THEN
      PRINT*,'Ingrese el valor de la tolerancia:'
      READ*, tol
      DO WHILE (v(0)<lim)
       vaux1=eulersimple(v,h)
       vaux2=eulersimple(v,h/2.0)
       vaux2=eulersimple(vaux2,h/2.0)
       e=ABS(vaux1-vaux2)
       IF (MAXVAL(e)>tol) THEN 
          h=h/2.0
       !ELSE IF (MAXVAL(e)<tol/100.0) THEN
       !   h=h*2.0
       ELSE
          v=vaux1
          write(10,'(6F15.5)') v, exp((v(0)**2)/2.)    
       END IF
      END DO
   ELSE
      DO WHILE (v(0)<lim)
        v=eulersimple(v,h)
        write(10,'(6F15.5)') v!, !exp((v(0)**2)/2.)       
  END DO 
END IF

CASE (2) !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!EULER MODIFICADO
   OPEN (20, FILE='eulermodificado.dat')
   write(20,'(3F15.5)') vi, vi(1)                        
   PRINT*,'¿Desea ajustar el paso h? 1 para ajustar'
   READ*, p
   IF (p==1) THEN
      PRINT*,'Ingrese el valor de la tolerancia:'
      READ*, tol
      DO WHILE (v(0)<lim)
       vaux1=eulermodificado(v,h)
       vaux2=eulermodificado(v,h/2.0)
       vaux2=eulermodificado(vaux2,h/2.0)
       e=ABS(vaux1-vaux2)
       IF (MAXVAL(e)>tol) THEN 
          h=h/2.0
       !ELSE IF (MAXVAL(e)<tol/100.0) THEN
       !   h=h*2.0   
       ELSE
          v=vaux1
          write(20,'(3F15.5)') v, exp((v(0)**2)/2.)  
       END IF
      END DO   
   ELSE
      DO WHILE (v(0)<lim)
        v=eulermodificado(v,h)
        write(20,'(3F15.5)') v, exp((v(0)**2)/2.)   
  END DO    
END IF
  
CASE (3) !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!EULER MEJORADO
   OPEN (30, FILE='eulermejorado.dat')
   write(30,'(3F15.5)') vi, vi(1)                       
   PRINT*,'¿Desea ajustar el paso h? 1 para ajustar'
   READ*, p
   IF (p==1) THEN
      PRINT*,'Ingrese el valor de la tolerancia:'
      READ*, tol
      DO WHILE (v(0)<lim)
       vaux1=eulermejorado(v,h)
       vaux2=eulermejorado(v,h/2.0)
       vaux2=eulermejorado(vaux2,h/2.0)
       e=ABS(vaux1-vaux2)
       IF (MAXVAL(e)>tol) THEN 
          h=h/2.0
       !ELSE IF (MAXVAL(e)<tol/100.0) THEN
       !   h=h*2.0   
       ELSE
          v=vaux1
          write(30,'(3F15.5)') v, exp((v(0)**2)/2.)   
       END IF
      END DO
   ELSE
      DO WHILE (v(0)<lim)
        v=eulermejorado(v,h)
        write(30,'(3F15.5)') v, exp((v(0)**2)/2.)     
  END DO
  
END IF


CASE (4) !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!RUNGE KUTTA 4
   OPEN (40, FILE='RK4.dat')
   write(40,'(3F15.5)') vi, vi(1)                  
   PRINT*,'¿Desea ajustar el paso h? 1 para ajustar'
   READ*, p
   IF (p==1) THEN
      PRINT*,'Ingrese el valor de la tolerancia:'
      READ*, tol
      DO WHILE (v(0)<lim)
       vaux1=RK4(v,h)
       vaux2=RK4(v,h/2.0)
       vaux2=RK4(vaux2,h/2.0)
       e=ABS(vaux1-vaux2)
       IF (MAXVAL(e)>tol) THEN 
          h=h/2.0
       !ELSE IF (MAXVAL(e)<tol/100.0) THEN
       !   h=h*2.0   
       ELSE
          v=vaux1
          write(40,'(6F15.5)') v, exp((v(0)**2)/2.)    
       END IF
      END DO
   ELSE
      DO WHILE (v(0)<lim)
        v=RK4(v,h)
        write(40,'(6F15.5)') v, exp((v(0)**2)/2.)   
  END DO
  
END IF


CASE(5)!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!RUNGE KUTTA FEHLBERG
OPEN (50, FILE='RKF.dat')
write(50,'(6F18.9)') vi, vi(1)                      
PRINT*,'¿Desea ajustar el paso h? 1 para ajustar'
READ*, p
IF (p==1) THEN
   PRINT*,'Ingrese el valor de la tolerancia:'
   READ*, tol
   DO WHILE (v(0)<lim)
     CALL RKF(v,h,e)
     IF (tol>MAXVAL(ABS(e))) THEN
       alfa=0.2
     ELSE
       alfa=0.22
     END IF
   h=h*(tol/MAXVAL(ABS(e)))**alfa
   CALL RKF(v,h,e)
   write(50,'(6F18.9)') v, exp((v(0)**2)/2.)       !CAMBIAR LA CANTIDAD DE COLUMNAS
   END DO
ELSE
   DO WHILE (v(0)<lim)
      CALL RKF(v,h,e)
      write(50,'(6F18.9)') v, exp((v(0)**2)/2.)        !CAMBIAR LA CANTIDAD DE COLUMNAS
  END DO
END IF

END SELECT

CALL SYSTEM ("gnuplot -persist 'script.p'")     !CAMBIAR EL SCRIPT



CONTAINS

FUNCTION vderivada(v)
   REAL(8), DIMENSION (0:cantec) ::v, vderivada
   vderivada(0)=1.0 !LA DERIVADA DEL TERMINO INDEPENDIENTE SIEMPRE ES 1
   vderivada(1)= ((-20)*v(1))+7*exp((-0.5)*v(0))
   !vderivada(2)= 0.0135*v(1)-0.0112*v(2)
   !vderivada(3)= 0.0112*v(2)
   !vderivada(4)=(-21*v(4)-8.80*(v(3)-v(1))-5.80*v(3))/132
  !vderivada(5)=
  !vderivada(6)=
END FUNCTION vderivada


FUNCTION eulersimple(v,h)
   REAL(8), DIMENSION(0:cantec):: v, eulersimple
   REAL(8):: h
   eulersimple=v+h*vderivada(v)
END FUNCTION


FUNCTION eulermodificado(v,h)
   REAL(8), DIMENSION(0:cantec):: v, eulermodificado
   REAL(8):: h
   eulermodificado=v+h*(vderivada(v)+vderivada(eulersimple(v,h))/2.0)
END FUNCTION


FUNCTION eulermejorado(v,h)
   REAL(8), DIMENSION(0:cantec):: v, eulermejorado
   REAL(8):: h
   eulermejorado=v+h*vderivada(eulersimple(v,h/2.0))
END FUNCTION


FUNCTION RK4(v,h)
   REAL(8), DIMENSION(0:cantec):: v, k1, k2, k3, k4, RK4
   REAL(8):: h
   k1=h*vderivada(v)
   k2=h*vderivada(v+k1/2.0)
   k3=h*vderivada(v+k2/2.0)
   k4=h*vderivada(v+k3)
   RK4=v+(k1+2.0*k2+2.0*k3+k4)/6.0
END FUNCTION


SUBROUTINE RKF(v,h,e)
   REAL(8), DIMENSION(0:cantec):: v, k1, k2, k3, k4, k5, k6,e
   REAL(8):: h
   k1=h*vderivada(v)
   k2=h*vderivada(v+k1/4.0)
   k3=h*vderivada(v+(3.0*k1+9.0*k2)/32.0)
   k4=h*vderivada(v+(1932.0*k1-7200.0*k2+7296.0*k3)/2197.0)
   k5=h*vderivada(v+439.0*k1/216.0-8.0*k2+3680.0*k3/513.0-845.0*k4/4104.0)
   k6=h*vderivada(v-8.0*k1/27.0+2.0*k2-3544.0*k3/2565.0+1859.0*k4/4104.0-11.0*k5/40.0)
   v=v+(25.0*k1/216.0+1408.0*k3/2565.0+2197.0*k4/4104.0-k5/5.0)
   e=k1/360.0-128.0*k3/4275.0-2197.0*k4/75240.0+k5/50.0+2.0*k6/55.0
END SUBROUTINE


END PROGRAM

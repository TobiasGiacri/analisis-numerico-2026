PROGRAM RUNGEKUTTAF
IMPLICIT NONE
!DEFINIR ANTES DE EJECUTAR:
!lim,cantec,vi,vderivada

INTEGER, PARAMETER :: cantec=2 !cantidad de elementos en cada vector menos 1
REAL(8), DIMENSION (0:cantec) :: vi,v,e
REAL(8) :: h,lim,sol !,ecdif

write(*,*) 'Ingrese el valor de h y el límite de cálculo'
read(*,*) h,lim

!Defino los valores iniciales. El programa original estaba
!hecho para mas de 2 dimensiones.

 vi(0)= 0.!<<<<<<<<<<<<<<<<<<<<CONDICIONES INICIALES
 vi(1)= 4.!<<<<<<<<<<<<<<<<<<<<CAMBIAR CAMBIAR CAMBIAR
 vi(2)= 6.
 !vi(3)=0.
 !vi(4)=0.
 v=vi
 
!Abrir el archivo--------------------------------------
open(1, file='resultados.dat',status='replace')

!El archivo resultados.dat es el que grafica gnu plot.
!Hago otro archivo igual para que quede guardado el inciso y no tener que ir
!cambiando el script de gnuplot o renombrando el de resultados en cada inciso.
!Es solo una solucion temporal hasta que arme para que tire el gnuplot sin el script.
open(10, file='resultado inciso.dat',status='replace')

!Escribir tablas---------------------------------------
write(*,*) '      x       y(rkf)   y(analítico)    Error'
write(*,*) ' '

!Calcular los valores y grabarlos en el archivo---------
 DO WHILE (v(0)<lim)
        !v=eulersimple(v,h)
        !v=eulermodificado(v,h)
        CALL RKF(v,h,e)
        sol= ((-exp(-0.2*v(0))+2.8)/(0.3*exp(0.3*v(0))))-((0.4*exp(-0.5*v(0)))/(0.3))+(4*0.3)!Solución analítica

        !write(20,'(3F15.5)') v, sol
        write(*,'(6F15.11)') v,sol,(sol-v(2))!Graba en pantalla para leer comodo
        write(1,'(6F15.11)') v,sol,(sol-v(2))!Graba en el que va a gnuplot
        write(10,'(6F15.11)') v,sol,(sol-v(2))!Graba en el del inciso
        !write(*,'(6F12.7)') v,sol,(sol-v(1))!Graba en pantalla para leer comodo
        !write(1,'(6F12.7)') v, sol,(sol-v(1))!Graba en el que va a gnuplot
        !write(10,'(6F12.7)') v,sol,(sol-v(1))!Graba en el del inciso
 end do
 
!Cerrar el archivo--------------------------------------
close(1)
close(10)
!Graficar-----------------------------------------------
CALL SYSTEM ("gnuplot -persist 'script.p'") 
CALL SYSTEM ("gnuplot -persist 'error.p'") 
!-------------------------------------------------------    
contains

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

FUNCTION eulersimple(v,h)
   REAL(8), DIMENSION(0:cantec):: v, eulersimple
   REAL(8):: h
   eulersimple=v+h*vderivada(v)
END FUNCTION

!FUNCTION eulermodificado(v,h)
!   REAL(8), DIMENSION(0:cantec):: v, eulermodificado
!   REAL(8):: h
!   eulermodificado=v+h*(vderivada(v)+vderivada(eulersimple(v,h))/2.0)
!END FUNCTION

FUNCTION vderivada(v)
   REAL(8), DIMENSION (0:cantec) ::v, vderivada
   vderivada(0)=1.0 !la derivada del t.indep es siempre=1
   vderivada(1)=-0.5*(v(1)) !<<<<<ACA VA LA FUNCION<<<<<<
   vderivada(2)= 4-0.1*v(1)-0.3*(v(2))
   !NOTAR QUE v(0) ES X y v(1) es y


END FUNCTION vderivada

end program



PROGRAM RUNGEKUTTA4
IMPLICIT NONE
!DEFINIR ANTES DE EJECUTAR:
!lim,cantec,vi,vderivada

INTEGER, PARAMETER :: cantec=1 !cantidad de elementos en cada vector menos 1
REAL(8), DIMENSION (0:cantec) :: vi,v
REAL(8) :: h,lim,sol !,ecdif

write(*,*) 'Ingrese el valor de h , el valor inicial y el límite de cálculo'
read(*,*) h,lim

!Defino los valores iniciales. El programa original estaba
!hecho para mas de 2 dimensiones.

 vi(0)= 0.!<<<<<<<<<<<<<<<<<<<<CONDICIONES INICIALES
 vi(1)= 1.!<<<<<<<<<<<<<<<<<<<<CAMBIAR CAMBIAR CAMBIAR
 !vi(2)=0.
 !vi(3)=0.
 !vi(4)=0.
 v=vi
 
!Abrir el archivo--------------------------------------
open(1, file='resultados.dat',status='replace')

!Escribir tablas---------------------------------------
write(*,*) '      x       y(euler)   y(analítico)    Error'
write(*,*) ' '

!Calcular los valores y grabarlos en el archivo---------
 DO WHILE (v(0)<lim)
        !v=eulersimple(v,h)
        !v=eulermodificado(v,h)
        v=RK4(v,h)
        sol= -v(0)+(4./3.)-((v(1)**3)/3)!Solución analítica
        !ecdif= ((v(1)*v(1))+v(1))/v(0)!Ecuación diferencial original
        !write(20,'(3F15.5)') v, sol
        write(*,'(6F12.5)') v, sol,(sol-v(1))!'(6F15.5)' '(6F12.9)'
        write(1,'(6F12.5)') v, sol,(sol-v(1))!,ADVANCE='NO'

 end do
 
!Cerrar el archivo--------------------------------------
close(1)
!Graficar-----------------------------------------------
CALL SYSTEM ("gnuplot -persist 'script.p'") 
!-------------------------------------------------------    
contains

FUNCTION RK4(v,h)
   REAL(8), DIMENSION(0:cantec):: v, k1, k2, k3, k4, RK4
   REAL(8):: h
   k1=h*vderivada(v)
   k2=h*vderivada(v+k1/2.0)
   k3=h*vderivada(v+k2/2.0)
   k4=h*vderivada(v+k3)
   RK4=v+(k1+2.0*k2+2.0*k3+k4)/6.0
END FUNCTION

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
   vderivada(1)= -1/(1+(v(1)**2)) !20*v(1)+7*exp((-0.5)*v(0)) !<<<<<ACA VA LA FUNCION<<<<<<
   !NOTAR QUE v(0) ES X y v(1) es y
   !vderivada(2)= 0.0135*v(1)-0.0112*v(2)

END FUNCTION vderivada

end program



PROGRAM RUNGEKUTTA4P
IMPLICIT NONE
!DEFINIR ANTES DE EJECUTAR:
!lim,cantec,vi,vderivada

INTEGER, PARAMETER :: cantec=1 !cantidad de elementos en cada vector menos 1
REAL(8), DIMENSION (0:cantec) :: vi,v,vaux
REAL(8) :: h,lim,sol,tol !,ecdif

write(*,*) 'Ingrese el valor de h, el límite de cálculo, y la tolerancia'
read(*,*) h,lim,tol

!Defino las condiciones iniciales.
 vi(0)= 0.!<<<<<<<<<<<<<<<<<<<<CONDICIONES INICIALES*****************
 vi(1)= 1.!<<<<<<<<<<<<<<<<<<<<CAMBIAR CAMBIAR CAMBIAR****************
 !vi(2)=0.
 v=vi
 
!Abrir el archivo--------------------------------------
open(1, file='resultados.dat',status='replace')
open(10, file='variaciondeh.dat',status='replace')
!Escribir tablas---------------------------------------
write(*,*) '      x       y(euler)   y(analítico)    Error'
write(*,*) ' '

!Calcular los valores y grabarlos en el archivo---------
!Graba un archivo con los valores del metodo y otro con los valores de h.
!Tambien escribe los resultados en la pantalla para verlos con comodidad.
 DO WHILE (v(0)<lim)
        v=RK4(v,h)
        !Estrategia de ajuste 1
        vaux=RK4((RK4(v,(h/2.0))),(h/2.0))
        
        if (abs(v(1)-vaux(1)) > tol) then
           h=h/2
        end if
        
        if (abs(v(1)-vaux(1)) < (tol/2.0)) then
           h=2*h
        end if  
            
        sol= exp(-atan(v(0)))!Solución analítica*********
        write(*,'(6F12.9)') v, sol,(sol-v(1))
        write(1,'(6F12.9)') v, sol,(sol-v(1))
        write(10,'(6F12.9)') v(0),h

 end do
 
!Cerrar el archivo--------------------------------------
close(1)
close(10)
!Graficar-----------------------------------------------
CALL SYSTEM ("gnuplot -persist 'script.p'") 
CALL SYSTEM ("gnuplot -persist 'variacion de h.p'")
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



FUNCTION vderivada(v)
   REAL(8), DIMENSION (0:cantec) ::v, vderivada
   vderivada(0)=1.0
   vderivada(1)= -v(1)/(1+(v(0)**2))!<<<<<ACA VA LA FUNCION**********
   !NOTAR QUE v(0) ES X y v(1) es y

END FUNCTION vderivada

end program



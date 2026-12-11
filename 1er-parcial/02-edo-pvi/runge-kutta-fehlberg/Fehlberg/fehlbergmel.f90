program RUNGEKUTTA6TO
IMPLICIT NONE
integer, parameter:: n=3 !! dimensión del vector (arranca en 0)

OPEN (unit=2, file='datos.dat')
CALL HACERK6TO
CLOSE (2)
CALL SYSTEM ("gnuplot -persist 'graficos.p'")


CONTAINS
SUBROUTINE HACERK6TO
REAL, DIMENSION (0:n) :: v,k1,k2,k3,k4,k5,k6,aux  
REAL :: h, tol, error
LOGICAL validador
tol=0.00001 !tolerancia
h=1.!paso
v(0)= 0.0!valor inicial en x
v(1)= 1.0!valor inicial en y
v(2)=0.0
v(3)=0.0

DO WHILE (v(0)<10.) !valor hasta el que se incrementa x
validador=.true.
DO WHILE (validador)
k1=h*vp(v)
k2=h*vp(v+k1/4.)
k3=h*vp(v+3*k1/32.+9*k2/32.)
k4=h*vp(v+1932*k1/2197.-7200*k2/2197.+7296*k3/2197.)
k5=h*vp(v+439*k1/216.-8*k2+3680.*k3/513.-845*k4/4104.)
k6=h*vp(v-8*k1/27.+2*k2-3544*k3/2565.-1859*k4/4104.-11*k5/40.)
error=k1(1)/360.-128*k3(1)/4275.-2197*k4(1)/75240.+k5(1)/50.+2*k6(1)/55. 
aux=v+25*k1/216.+1408*k3/2565.+2197*k4/4104.-k5/5.


IF (error<=tol) THEN
h=h*abs(tol/error)**0.2
else
 h=h*abs(tol/error)**0.22
 END IF
 validador=.false.
 v=aux
END DO
write (*,*) v,h,error
write (2,*) v,h    !si no funciona pedir escribir las k

END DO
write (*,*) '6to orden'
END SUBROUTINE


FUNCTION vp(v)
REAL, DIMENSION (0:n) :: v,vp    
real(8), parameter:: k11=1.5, k22=1.0

vp(0)=1.
vp(1)=-v(1)*k11
vp(2)=v(1)*k11-k22*v(2)
vp(3)=-k22*v(2)


END FUNCTION
END PROGRAM

!se realixan 6 evaluaciones funcionales por interaccion
! error global de O(h**6) y local de h**7
!calcula una ESTIMACION DEL ERROR LOCAL en cada paso- es posible entonces que si el error excede la tolerancia el valor de h se reduce 

!estrategias de ajuste del paso h:
!la exactitud del metodo depende fuertemente del paso h elegido. No todods los pasos ajujstan bien con un mismo valor de h inicial
!estrategias para ajustar h y mantener el erroe por debajo de una cierta tolerancia

!ESTRATEGIA DE AJUSTE 1:(RK4)
!se utiliza en todos los casos en quue el metodo no calcule el error
!1)se calcula yn+1 utilizando h
!2)se calcula yn+1* utilizando h/2 dos veces.la differencia entre esos dos valores es el ERRROR ESTIMADO. si esa diferencia en valor abs es mayor que la tolerancia, utilizo h/2 cmo nuevo h, y se vuelve al primer paso. hasta que la diferencia sea menos al error
!3)si la diferencia en valor abs es menor a Tol/2 entonces mi nuevo h es 2.h y se vuelve al paso 1
!4) si la diferencia es mayor a tol/2 y menos a tolerancia sigo con el mismo h

!ESTRATEGIA DE FELHBERG formula empirica (estrategia 2)
!a partir de una estimacion del error obtenido por medio de un metodo, podemos ajustar el valor de h en cada paso
!h nuevo= hactual * (abs (tolprob/estimaciondelerrorporRKF))°alfa
!alfa relaciona el valor estimado del error y la tolerancia establecida
!siempre da un h distinto
!si tol> error alfa 0.2 y h aumenta
!si tol< error alfa 0.22. y h disminuye

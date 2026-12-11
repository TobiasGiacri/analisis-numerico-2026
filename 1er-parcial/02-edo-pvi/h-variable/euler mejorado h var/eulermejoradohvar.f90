!######### MODIFICACIONES EN EL PROGRAMA ########
!	-Cambiar la cantidad de ecuaciones en var (arranca en 1)
!	-Condiciones inciales en el vector v
!	-Cambiar xf y el h
!	-Escribir la funcion vprima
!	-En la funcion ajustapaso modificar la tolerancia

!######### MODIFICACIONES EN EL SCRIPT #########
!	-Desbloquear la cantidad de variables segun el problema.
!	-Desde plot hasta la anteultima linea, agregar ",\" despues de lines.


PROGRAM EulerMejorado
implicit none 

real, allocatable::  v(:)
real xf,h
integer n,var 
REAL, PARAMETER :: ee=2.71828
 
 var= 2   !cantidad de componentes del vector
 allocate (v(var))
 v(1)=0. !arranca en 1
 v(2)=5.
 xf=3.
 h=1.
    
 
 n=int((xf-v(1))/h+0.5)
 open(unit=2, file='puntos.dat', status='replace')
 write(2,*) v 
 call calculador(v,var,h)
 write(*,*) h
 deallocate(v)
 close(2)
 call system ("gnuplot -persist puntos.p")
 read(*,*) 
 
 CONTAINS
 
 FUNCTION vprima (v,var)
   integer var
   real :: v(var), vprima(var)
   vprima(1)= 1 !la derivada de x siempre es 1
   vprima(2)= -20*v(2)+ 7*(ee**(-0.5*v(1)))
  END FUNCTION vprima
 
 SUBROUTINE calculador (v,var,h) !subrutina euler mejorado
  real:: v(var),h,vp(var)
  integer var
 
   do while (v(1)<=xf)
    h=ajustapaso(h, v)
    vp=v +(h/2.0)*vprima(v,var)    
    v= v+h*vprima(vp,var)
    write(2,*) v
   end do 
  end subroutine calculador
  
  
     
    
FUNCTION ajustapaso(h,v) !aca ajusta el paso. Avanza 2 veces h/2 y 1 vez h, luego calcula la diferencia y compara con una tolerancia
  real:: h, tol, v(0:1), vec1 (0:1), vec2(0:1), ajustapaso
  logical ok 

  tol=0.005
  ok=.true.
  do while (ok)
    vec1= v+h*vprima(v,var)
    vec2= v+(h/2)*vprima(v,var)

  !print*,maxval(abs(vec2-vec1))
    if (maxval(abs(vec2-vec1))>=tol) then !aca compara con la tolerancia
      h=h/2.
      else
      ok=.false.
    end if
  end do
  ajustapaso=h
END FUNCTION ajustapaso

END PROGRAM 


!#######################################################################

!Se obtiene a partir de los tres primeros terminos de la serie de Taylor
!Tiene un error local de O(h^3) (igual que Euler Modificado)

!El esquema iterativo de Euler Mejorado es el siguiente:

!  Y~n+1/2 = Yn + (h/2)*f'(Xn;Yn)
!  Yn+1 = Yn + h* f'(Xn+h/2;Y~n+1/2)

!El metodo de Euler mejorado calcula el valor de la funcion a partir 
! de la derivada en un punto intermedio. Predice el valor de Y en el 
! punto medio del intervalo.
!Ventajas
! -Este metodo utiliza menor cantidad de operaciones para llegar a la 
!solucion, ya que evalua solo una derivada para encontrar yn+1.
! -Posee una elevada presicion ya que para calcular la pendiente de un 
!punto que se encuentra a la mitad del intervalo aumenta el paso h/2 
!para calcular la pendiente en (Xn+h/2;Y~n+1/2)
! -El metodo no permite tener una idea acerca de la precision con la que 
!se esta calculando la solucion se debe utilizar un h pequeno.
! Una desventaja frente a Euler modificado es que pierde presicion en 
!el amplio espectro por estar dividido por dos el paso.


! Para ajustar el paso se aplica el esquema, es decir se avanza una sola 
! vez h y 2 veces h/2.
! Se calcula la diferencia entre ambas.
! Si esa diferencia es menos a la tolerancia establecida el paso que
! asegura dicha tolerancia es h. 
! En cambio si esa diferencia es mayor a la tolerancia, se establece como
! nuevo h a h/2 y se repite el esquema hasta que se cumpla que la diferencia
! es menor a la tolerancia.

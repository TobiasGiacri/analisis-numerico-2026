!######### MODIFICACIONES EN EL PROGRAMA ########
!	-Cambiar la cantidad de ecuaciones en var (arranca en 1)
!	-Condiciones inciales en el vector v
!	-Cambiar xf y el h
!	-Escribir la funcion vprima
!	-En la funcion ajustapaso modificar la tolerancia

!######### MODIFICACIONES EN EL SCRIPT #########
!	-Desbloquear la cantidad de variables segun el problema.
!	-Desde plot hasta la anteultima linea, agregar ",\" despues de lines.


PROGRAM Eulersimple
implicit none 

real, allocatable::  v(:)
real xf,h
integer n,var 
REAL, PARAMETER :: ee=2.71828
 
 var=4 !cantidad de componentes del vector
 allocate (v(var))
 v(1)=0  !arranca en 1
 v(2)=0
 v(3)=0
 v(4)=0
! v(5)=0
 !v(6)=0
 
 xf=10
 h=0.1
    
 
 n=int((xf-v(1))/h+0.5)
 open(unit=2, file='puntos.dat', status='replace')
 write(2,*) v 
 call calculador(v,var,h)
 write(*,*) 'El valor de h es:', h
 deallocate(v)
 close(2)
 call system ("gnuplot -persist puntos.p")
 read(*,*) 
 
 CONTAINS
 
 FUNCTION vprima (v,var)
   integer var
   real :: v(var), vprima(var)
   vprima(1)= 1 !la derivada de x siempre es 1
     vprima(2)=v(3)
    vprima(3)=v(4)
    vprima(4)=sin(v(1))-v(2)
   !-9.8+1/100*(v(3)**2)
   !vprima(2)= -0.0000034*v(2)*v(4)-0.00000034*v(2)*v(5)
   !vprima(3)= 0.0000034*v(2)*v(4)+0.00000034*v(2)*v(5)-0.25*v(3)-0.25*v(3)
   !vprima(4)= 0.25*v(3)-v(4)*(1/6)
   !vprima(5)=0.25*v(3)-0.25*v(5)
   !vprima(6)=(1/6)*v(4)-0.25*v(5)
   !vprima(4)=cos(-10*v(1))-v(2)+2*v(3) 
   !vprima(4)=4+2*v(3)-v(2)
   !vprima(3)= 0.0112*v(2)
   


   
  END FUNCTION vprima
 
 SUBROUTINE calculador (v,var,h)
  real:: v(var),h
  integer var
 
   do while (v(1)<=xf)
    h=ajustapaso(h, v)
    v= v+h*vprima(v,var)
    write(2,*) v
   end do 
  end subroutine calculador
  
FUNCTION ajustapaso(h,v) !aca ajusta el paso. Avanza 2 veces h/2 y 1 vez h, luego calcula la diferencia y compara con una tolerancia
  real:: h, tol, v(0:1), vec1 (0:1), vec2(0:1), ajustapaso
  logical ok 

  tol=0.0001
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

! Se obtiene a partir de los 2 primeros terminos de la serie de Taylor.
! Error local O(h^2)(global de O(h)), el error global aumenta a medida que nos alejamos 
! del valor inicial. (el error se le atribuye a que supone que la derivada 
! es la misma en todo el intervalo)
!
! El esquema iterativo de Euler Simple es el siguiente:
! Xn+1 = Xn + h
! Yn+1 = Yn + Y`(Xn;Yn)*h

! Utiliza la pendiente que pasa por el extremo izquiero del intervalo 
! para determinar el incremento de la funcion.
! 
!Ventajas
! Es un metodo sencillo. (facil de implementar)
!Desventajas
! La serie truncada sirve para aproximar la solucion y(x), pero como se 
!utilizan los dos primeros terminos de la serie de taylor, es necesario
!utilizar un valor de h pequeno para lograr cierta exactitud.
! presenta que es necesario utilizar un valor pequeno de


! Para ajustar el paso se aplica el esquema, es decir se avanza una sola 
! vez h y 2 veces h/2.
! Se calcula la diferencia entre ambas.
! Si esa diferencia es menos a la tolerancia establecida el paso que
! asegura dicha tolerancia es h. 
! En cambio si esa diferencia es mayor a la tolerancia, se establece como
! nuevo h a h/2 y se repite el esquema hasta que se cumpla que la diferencia
! es menor a la tolerancia.






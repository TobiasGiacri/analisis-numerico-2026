!######### MODIFICACIONES EN EL PROGRAMA ########
!	-Cambiar la cantidad de ecuaciones en var (arranca en 1)
!	-Condiciones inciales en el vector v
!	-Cambiar xf y el h
!	-Escribir la funcion vprima
!	-En la funcion ajustapaso modificar la tolerancia

!######### MODIFICACIONES EN EL SCRIPT #########
!	-Desbloquear la cantidad de variables segun el problema.
!	-Desde plot hasta la anteultima linea, agregar ",\" despues de lines.


PROGRAM Eulermodificado
implicit none 

real, allocatable::  v(:)
real xf,h
integer n,var 
REAL, PARAMETER :: ee=2.71828
 
 var= 4   !cantidad de componentes del vector
 allocate (v(var))
 v(1)=0.0
v(2)=0.0
v(3)=0.0
v(4)=0.0
 xf=10.
 h=0.01
    
 
 n=int((xf-v(1))/h+0.5)
 open(unit=2, file='puntos.dat', status='replace')
 write(2,*) v 
 call calculador(v,var,h)
 write(*,*)'El valor de h es:', h
 deallocate(v)
 close(2)
 call system ("gnuplot -persist puntos.p")
 read(*,*) 
 
 CONTAINS
 
 FUNCTION vprima (v,var)
   integer var
   real :: v(var), vprima(var)
   vprima(1)=1.0 !###########NO SE MODIFICA ESTE NUMERO UNO
    vprima(2)=v(3)
    vprima(3)=v(4)
    vprima(4)=sin(v(1))-v(2)
  END FUNCTION vprima
 
 SUBROUTINE calculador (v,var,h) !subrutina euler modificado
  real:: v(var),h,vp(var)
  integer var
 
   do while (v(1)<=xf)
    h=ajustapaso(h, v)
    vp=h*vprima(v,var)    
    v= v+h*0.5*(vprima(v,var)+vprima(v+vp,var))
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

!#####################################################################!

!Calculo del paso h para asegurar un error local determinado

! El esquema iterativo de Euler Modificado es el siguiente:

!   Y~n+1=Yn + h*Y`(Xn;Yn)
!    Y n+1=Yn + (h/2)*(Y`(Xn;Yn)+Y`(Xn+1;Y~n+1))

!Utiliza el promedio de las pendientes que pasan por ambos extremos del 
! intervalo para determinar el incremento de la funcion. Mejora la exactitud
! respecto a Euler simple ya que realiza la evaluacion de dos derivadas en
! lugar de una sola para hallar la solucion.
! Se obtiene a partir de los tres primero terminos de la serie de Taylor.
! Tiene un error local de O(h^3)
! Como desventaja posee que al realizar un promedio de derivadas utiliza
! mayor cantidad de operaciones para llegar a la solucion.

! Para ajustar el paso se aplica el esquema, es decir se avanza una sola 
! vez h y 2 veces h/2.
! Se calcula la diferencia entre ambas.
! Si esa diferencia es menos a la tolerancia establecida el paso que
! asegura dicha tolerancia es h. 
! En cambio si esa diferencia es mayor a la tolerancia, se establece como
! nuevo h a h/2 y se repite el esquema hasta que se cumpla que la diferencia
! es menor a la tolerancia.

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
 
 var= 2   !cantidad de componentes del vector
 allocate (v(var))
 v(1)=0.  !arranca en 1
 v(2)=5.
 xf=10.
 h=1.
    
 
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
   vprima(2)= -20*v(2)+ 7*(ee**(-0.5*v(1)))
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

! El esquema iterativo de Euler Simple es el siguiente:
! Xn+1 = Xn + h
! Yn+1 = Yn + Y`(Xn;Yn)*h

! Utiliza la pendiente que pasa por el extremo izquiero del intervalo 
! para determinar el incremento de la funcion.
! Se obtiene a partir de los 2 primeros terminos de la serie de Taylor.
! Error local O(h^2), el error global aumenta a medida que nos alejamos 
! del valor inicial.
! Es un metodo sencillo.
! Como desventaja presenta que es necesario utilizar un valor pequeno de
! h para lograr cierta exactitud.

! Para ajustar el paso se aplica el esquema, es decir se avanza una sola 
! vez h y 2 veces h/2.
! Se calcula la diferencia entre ambas.
! Si esa diferencia es menos a la tolerancia establecida el paso que
! asegura dicha tolerancia es h. 
! En cambio si esa diferencia es mayor a la tolerancia, se establece como
! nuevo h a h/2 y se repite el esquema hasta que se cumpla que la diferencia
! es menor a la tolerancia.






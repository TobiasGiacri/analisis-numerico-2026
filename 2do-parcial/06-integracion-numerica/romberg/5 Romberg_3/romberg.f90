PROGRAM ROMBERG
IMPLICIT NONE
integer g,n,i,j
real(8) ,allocatable :: T(:) ,T1(:)
real(8) a,b,suma

a=0.3000                                      !Limites de integracion
b=1.8000 

print*, ' Ingrese hasta que grado del polinomio '
print*, ' interpolante quiere llegar'
read*, g
allocate(T(0:g-1))

if (g>1) then
   allocate(T1(0:g-2))
end if

T(0) = (b-a)*0.5 * (f(a) + f(b))

do n=1,g-1
   suma=0
   do i = 1,((2**n)-1),2  
      suma = suma + f(a+((((b-a)/(2**n))*i)))
   end do
   T(n) = 0.5*(T(n-1)+(((b-a) *suma))/(2**(n-1)))

end do

print*, T
read*

do j=2,g
   do n=0,g-j
      T1(n) = (((4**(j-1))*T(n+1) )-T(n))/((4**(j-1) - 1))
   end do
   T(0:g-2) = T1
   print*, T
   read*

end do

print*, ' La integral vale ' , T(0)
read* 


CONTAINS


function f(x)
real(8) f,x

!f=x**2                                                                     !ACA VA LA FUNCION
f = 149648.59284549320 - 1924049.2324594799 * x + 10774333.918737657 * (x**2) &
- 34430565.708365954 * (x**3) + 69523878.054842964 * (x**4) &
- 92801819.694493666 * (x**5) + 83060240.309512585 * (x**6) &
- 49307822.309272282 * (x**7) + 18615428.075094819 * (x**8) &
- 4043966.9488580888 * (x**9) + 384625.31723133678 * (x**10)
end function


END PROGRAM

!>>TRAPECIOS
!Es sencillo de aplicar.
!Puede utilizarse con cualquier cantidad de puntos.
!No integra con demasiada exactitud, a menos que la distancia entre puntos sea muy peque�a.

!>>1/3 de SIMPSON
!Es sencillo de aplicar.
!Solo puede utilizarse con una cantidad impar de puntos.
!El error de integraci�n es muy peque�o.

!>>3/8 de SIMPSON
!Su f�rmula es apenas un poco m�s complicada que la de 1/3 de Simpson. 
!Solo puede utilizarse con una cantidad de puntos igual a 3*n+1, siendo n el n�mero de arcos.
!Tiene un error ligeramente mayor que 1/3 de Simpson.

!>>ROMBERG
!Se inicia con valores obtenidos por Trapecios.
!Solo puede utilizarse con una cantidad de puntos igual a (2**n)+1, siendo n el n�mero de trapecios.
!El error de integraci�n es muy peque�o.

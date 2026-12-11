PROGRAM TRAPECIOCOMPUESTO
IMPLICIT NONE
integer n,i,opc
real(8) h,x,b
real(8), ALLOCATABLE :: V(:)


n=6                                                                     !Número de trapecios
n=n+1         !nº puntos=nºtrap+1
print *, 'Indique que dato posee:'
print *, '1) intervalo a-b'
print *, '2) h'
read *, opc
select case(opc)
  case(1)
       print *, 'Ingrese el valor de a y b'
       read *, x, b
       h=(b-x)*1./(n-1.)
  case (2)
       print *, 'Ingrese el valor de h'
       read *, h
       print *, 'Ingrese el valor de x0'
       read *, x
end select
ALLOCATE(V(n))

Do i=1,n
  V(i)=f(x)
  x=x+h
end do 
print *, 'El valor aproximado de la integral es:'
print *, trapecios(n,h,V)
DEALLOCATE(V)

CONTAINS

FUNCTION f(x)
real(8) x,f, pi,e
  e = 2.718281 
  pi = 3.141592
  
  f=(1/SQRT(2*pi))*e**(-(x**2)/2)                                                      !FUNCION

END FUNCTION


FUNCTION trapecios(n,h,V)
integer  n
real(8) h,trapecios
real (8), DIMENSION(n) :: V

    trapecios=h*(v(1)+2*sum(v(2:(n-1)))+V(n))/2.

END FUNCTION


END PROGRAM

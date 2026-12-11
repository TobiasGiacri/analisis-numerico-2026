PROGRAM TrapecioCompuesto
IMPLICIT NONE
integer, parameter :: nt=8                                             !Cant de trapecios
integer  n,i,a,b
real(8) h,x
real(8), ALLOCATABLE :: V(:)



a=1. !xo
b=9.   !xf
n=nt+1                                      !nº puntos=nºtrap+1
h=(b-a)*1./(n-1.)                                                                    !Paso

ALLOCATE(V(n))

x= a
Do i=1,n
  V(i)=f(x)
  x=x+h
end do 


print *, 'El valor aproximado de la integral es:'
print *, trapecios(n,h,V)

DEALLOCATE(V)


CONTAINS

function f(x)
real(8) f,x

f= (sin(x)/x)+ cos(x)*log(x)                                    !Función

end function

FUNCTION trapecios(n,h,V)
integer  n
real(8) h,trapecios,V(n)

  trapecios=h*(v(1)+2*sum(v(2:(n-1)))+V(n))/2.

END FUNCTION trapecios


END PROGRAM


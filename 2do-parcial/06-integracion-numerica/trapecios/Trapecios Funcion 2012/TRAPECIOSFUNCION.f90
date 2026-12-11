PROGRAM TRAPECIOCOMPUESTO
!Integraci�n por trapecios para funci�n DADA
  IMPLICIT NONE

! DECLARACION DE VARIABLES
integer n, i, opc
real(8) h,x,b
real(8), ALLOCATABLE :: V(:)

! SECCION EJECUTABLE
print *, 'Ingrese el n�mero de trapecios, OSEA EL NUMERO DE INTERVALOS'
read *, n
n=n+1 !n� puntos=n�trap+1 
print *, 'Indique que dato posee 1- para intervalo a-b 2- para h'
read *, opc
select case(opc)
  case(1)
       print *, 'Ingrese el valor de a y b'
       read *, x, b
       h= (b- x)*1. / (n-1.)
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

! SUBRUTINAS Y FUNCIONES INTERNAS
FUNCTION f(x)
real  (8)  x,f

  f = (97000.d0 * x) / (5.d0 * x**2 + 570000.d0)  !================COMPLETAR VOS================

END FUNCTION f  
FUNCTION trapecios(n,h,V)
integer  n
real(8) h,trapecios
real (8), DIMENSION(n) :: V

trapecios=h*(v(1) + 2*sum(v(2:(n-1))) + V(n))/2.
END FUNCTION trapecios
END PROGRAM


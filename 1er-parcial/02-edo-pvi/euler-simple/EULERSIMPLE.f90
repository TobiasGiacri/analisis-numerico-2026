PROGRAM ESimple                   !!yp=-20y+7e-0.5x    y(0)=5

IMPLICIT NONE
Integer, parameter:: n=3.  !! componentes en el vector, arranca de 0

OPEN (unit=2,FILE='puntos.dat')

CALL EULERSIMPLE
CALL SYSTEM ("gnuplot -persist 'grafico.p'")
CLOSE (2)  


CONTAINS

SUBROUTINE EULERSIMPLE
Real :: h, xf
Real v (0:n) !el vector tiene dos elementos vo y v1
Integer i

  h=0.25 !paso de la funcion en x

  xf=10. !! valor final de x

  v(0)=0.0  !!condiciones iniciales en x
  v(1)=1.0
  v(2)=0.0  !!condiciones iniciales en y
  v(3)=0.0
  
  i=0.
  
DO WHILE (v(0)<xf)
  v=v+h*vp(v)
  i=i+1     !!cuento las iteraciones 
  Write (2,*) v,h
  Write (*,*) v,h,i

END DO

END SUBROUTINE

FUNCTION vp(v)
real vp(0:n)
real v(0:n)
real(8), parameter:: k1=1.5, k2=1.0   !! especifico del ejercicio

vp(0)=1.
vp(1)=-v(1)*k1
vp(2)=v(1)*k1-k2*v(2)
vp(3)=-k2*v(2)

END FUNCTION 

END PROGRAM 

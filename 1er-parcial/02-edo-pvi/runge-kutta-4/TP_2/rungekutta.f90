Program RUNGEKUTTA4to

IMPLICIT NONE
integer, parameter:: n=3         !! dimensiÃ³n del vector (arranca en 0)

OPEN (UNIT=2,FILE='datos.dat')
CALL RK4to
CLOSE (2)
CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist graficos.p ") 

CONTAINS

SUBROUTINE RK4to
REAL :: h,xf
REAL, DIMENSION (0:n) :: v,k1,k2,k3,k4 

h=0.01          !paso

xf=10.          !valor final en x

v(0)=0.0        !valor inicial en x
v(1)=0.0        !valor inicial en y
v(2)=0.0
v(3)=0.0
!v(4)=

Do while (v(0)<xf)     
h=ajustapasoh(h,v)  !funcion que ajusta el paso de h
k1=h*vp(v)
k2=h*vp(v+k1/2.)
k3=h*vp(v+k2/2.)
k4=h*vp(v+k3)
v=v+(1/6.)*(k1+2*k2+2*k3+k4)

write (2,*) v,h       !escribe en el archivo
write (*,*) v,h     !escribe por pantalla



END DO
write (*,*) 'Runge Kutta de 4to Orden'
END SUBROUTINE

FUNCTION vp(v)
real:: vp(0:n), v(0:n)   
!~ real(8), parameter:: k11=1.5, k22=1.0   !! específico del ejercicio

vp(0)=1.
vp(1)=v(2)
vp(2)=v(3)
vp(3)=sin(v(0))-v(1)

!vp(4)=
END FUNCTION 

FUNCTION ajustapasoh(h,v)
REAL, DIMENSION (0:n) :: v,v1,v2,k1,k2,k3,k4   
REAL :: h, tol, ajustapasoh
LOGICAL validator

tol=0.0001
validator=.true.
DO WHILE (validator) !valor final igual al de rungek
k1=h*vp(v)
k2=h*vp(v+k1/2.)
k3=h*vp(v+k2/2.)
k4=h*vp(v+k3)
v1=v+(1/6.)*(k1+2*k2+2*k3+k4)

k1=h/2.*vp(v)
k2=h/2.*vp(v+k1/2.)
k3=h/2.*vp(v+k2/2.)
k4=h/2.*vp(v+k3)
v2=v+(1/6.)*(k1+2*k2+2*k3+k4)

k1=h/2*vp(v2)
k2=h/2*vp(v2+k1/2.)
k3=h/2*vp(v2+k2/2.)
k4=h/2*vp(v2+k3)
v2=v2+(1/6.)*(k1+2*k2+2*k3+k4)

if (maxval(abs(v2-v1))>=tol) then   !!compara con la tolerancia
  h=h/2.
 else
  validator=.false.
END IF
!~  write (2,*) h
!~  write (*,*) h
END DO
ajustapasoh=h
END FUNCTION
END PROGRAM


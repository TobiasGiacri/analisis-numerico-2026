PROGRAM Ej2
IMPLICIT NONE

REAL xi,tol
INTEGER it

!Modificar x inicial graficando en konsole (gnuplot, llamo al programa. set grid, me grafica las lineas. set xrange[...:...]
!fijarse si cambiar tolerancia
!modificar funcion, y=f(x) y su derivada

Xi=3.0
it=100
tol=0.0001

call newton(xi,tol,it)

CONTAINS

FUNCTION f(x)
REAL f,x

F=sin(x)*exp(x-4.023)

END FUNCTION

FUNCTION df(x)
REAL df,x

df=cos(x)*exp(x-4.023)+sin(x)*exp(x-4.023)

END FUNCTION

SUBROUTINE newton (x,tol,it)
REAL x,tol,e
INTEGER it,i

e=2*tol
i=0
DO WHILE ((i<=it).and.(e>=tol))
 x=x-f(x)/df(x)
 i=i+1
 e=abs(f(x))
WRITE(*,'(A11,I3)')'iteracion:',i
WRITE(*,'(A14,f10.8,A2,f10.8)')'la raiz es: f(',x,')=',f(x)
PRINT*
END DO 

END SUBROUTINE

END PROGRAM


PROGRAM EJ3_PFSis
IMPLICIT NONE

REAL tol,xi,x,a,b
INTEGER it

!modificar funcion y derivada
!graficar f(x) y estimar un valor inicial para la raiz y para el intervalo, set yrange

a=0.1
b=1.0
xi=0.5
tol=0.001
it=10000
 
CALL PFS(x,xi,tol,it,a,b) 

CONTAINS

FUNCTION F(x)
REAL x,f

f=sin(x)-0.5*sqrt(x)

END FUNCTION

FUNCTION df(x)
REAL x,df

df=cos(x)-(0.25/sqrt(x))

END FUNCTION

FUNCTION maxdf (a,b)
REAL a,b,x, maxdf
x=a
maxdf=df(a)
DO WHILE (x<=b)
  X=X+0.1
  IF (abs(df(x))>abs(maxdf)) THEN
  maxdf=df(x)
  END IF
END DO  
END FUNCTION
 

SUBROUTINE PFS(x,xi,tol,it,a,b)
REAL tol,x,xi,e,lambda,m,a,b,aux
INTEGER it,i

x=xi
e=2*tol
i=0
m=maxdf(a,b)
lambda=1/m 
print*,m
DO WHILE ( (i<=it).and.(e>=tol))
 aux=f(x)
 x=x-lambda*f(x)
 i=i+1
 Write(*,*) f(x),aux,lambda
 e=ABS(aux-f(x))
 WRITE(*,'(A19,I3)')'nro de iteraciones: ',i
 WRITE(*,'(A11,3f10.5)')'la raiz es ',X
 WRITE(*,'(A12,f10.5)')'el error es ',e
END DO 

END SUBROUTINE

END PROGRAM



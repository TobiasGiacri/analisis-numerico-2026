PROGRAM cap3eja
IMPLICIT NONE
REAL(8) x,tol,error
INTEGER iter,maxiter
!graficar y=x y todas las posibles g(x)
!buscar el punto de interseccion de y=x con la g(x) tal que la pendiente de g(x) sea menor a 1(convergencia)
!modificar punto inicial
!modificar la funcion y la g(x)

x=0.5
tol=0.001
maxiter=100
CALL pf(x,iter,maxiter,error,tol)
Write(*,*) f(x)
COntains

FUNCTION f(x)
REAL(8) f,x
f=sin(x)-0.5*sqrt(x)
END FUNCTION

FUNCTION g(x)
REAL(8) g,x
g=asin(0.5*sqrt(x))
END FUNCTION
 
   
SUBROUTINE pf(x,iter,maxiter,error,tol)
REAL(8) x,error,tol,aux
INTEGER iter,maxiter
error=2.0*tol
iter=0
DO WHILE ((iter.LE.maxiter).AND.(error>=tol))
  aux=f(x)
 x=g(x)
 iter=iter+1
 error=ABS(aux-f(x))
 WRITE(*,*)iter,x,error  
END DO
END SUBROUTINE
END PROGRAM

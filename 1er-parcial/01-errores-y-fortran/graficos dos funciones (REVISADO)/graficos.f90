PROGRAM graficos

REAL(8) xinicial,h
INTEGER iter,i

OPEN(3,file='grafico.dat',status='replace')

xinicial=0.0
h=0.01
iter=1000
i=0

DO WHILE (i<iter)
    WRITE(3,*) xinicial, f1(xinicial),f2(xinicial)
    xinicial=xinicial+h
    i=i+1
END DO

CLOSE (3)

call system ("gnuplot -persist 'graficos.p' ")

CONTAINS

FUNCTION f1(x)
!En esta funcion se coloca la funcion a analizar.
REAL(8) x,f1
    !f1=cos(x)*cosh(x)-1
    f1=cos(x)
    !f1=3*exp(-x)*cos(log(x**2)*x)
END FUNCTION 


FUNCTION f2(x)                                                  !si quiero graficar esta funcion
!En esta funcion se coloca la funcion a analizar.
REAL(8) x,f2
    !f2=X(2)-exp(-x(1))
    f2=sin(x)
END FUNCTION 

END PROGRAM

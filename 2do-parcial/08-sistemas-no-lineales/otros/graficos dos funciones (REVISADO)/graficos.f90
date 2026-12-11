PROGRAM graficos

REAL(8) xinicial,h,ee
INTEGER iter,i

OPEN(3,file='vrabiescu.txt',status='replace')

xinicial=-1
h=0.1
iter=100
i=0
ee=2.71823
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
    !f1=tan(x(2))+2*x(1)-ee**x
    f1=atan(-1*x+(2.71828**x))
    !f1=3*exp(-x)*cos(log(x**2)*x)
    !f1=-898.99+12620.27*x-19177.66*x**2+2852.66*x**3-69.18*x**4
    !f1=29.87+4.7998*(x-77.14)+0.4328*(x-77.14)**2-0.0718*(x-77.14)**3
    !f1=x**7-28.002*x**6+322*x**5-1960*x**4+6769*x**3-13132*x**2+13068*x-5040
    !log(x**2+1)-(2.718281828**(x/2))*cos(3.14159*x)
    !f1=52.94+4.510094*(x-81.47)-0.499723*(x-81.47)**2+0.0105*(x-81.47)**3
END FUNCTION 


FUNCTION f2(x)                                                  !si quiero graficar esta funcion
!En esta funcion se coloca la funcion a analizar.
REAL(8) x,f2
    !f2=X(2)-exp(-x(1))
    f2=Sqrt(4-x**2)
   ! f2=4*x**7-28*x**6+322*x**5-1960*x**4+6769*x**3-13132*x**2+13068*x-5040
    !sin(x)
    !f2=-0.0009*x**3+0.1697*(x)**2-10.663*x+269.08
     !f2=-889.96-12050.66*x+50504.4*x**2
END FUNCTION 

END PROGRAM

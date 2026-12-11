PROGRAM raices
IMPLICIT NONE
REAL(8) :: a,b
REAL(8),PARAMETER :: tolerancia=0.001         !tolerancia = 10**-4
INTEGER,PARAMETER :: maxiter=100

OPEN(UNIT=1,FILE='resolucion.dat',STATUS='REPLACE')

a=0.                                           !x0
b=10.                                           !xf
CALL grafica(a,b)
CALL biseccion(a,b)
WRITE(*,*)'La resolucion se encuentra en archivo resolucion.dat'
CLOSE(UNIT=1,STATUS='KEEP')

CONTAINS

SUBROUTINE grafica(a,b)
REAL(8) :: a,b
OPEN(UNIT=2,FILE='grafica.p',STATUS='REPLACE')

WRITE(2,*)'set xrange[',a,':',b,' ]'
WRITE(2,*)'unset log                              # quita la escala logaritmica (si la hubiera)'
WRITE(2,*)'unset label                            # quita los titulos anteriores'
WRITE(2,*)'set xtic auto                          # establece automaticamente las divisiones del eje x'
WRITE(2,*)'set ytic auto                          # establece automaticamente las divisiones del eje y'
WRITE(2,*)'set grid'
WRITE(2,*)'set title " Grafico de f(t)"'
WRITE(2,*)'set xlabel "t [hs]"'
WRITE(2,*)'set ylabel "T [°C]"'
WRITE(2,'(a)',ADVANCE='NO')'plot '
WRITE(2,'(a)',ADVANCE='NO')'60.0 * sin(3*x)*cos(2*x)+ 55.0 '
WRITE(2,'(a)',ADVANCE='NO')' with lines'
call system ("gnuplot -persist grafica.p")

CLOSE(UNIT=2,STATUS='KEEP')
END SUBROUTINE grafica

FUNCTION f(x)
REAL(8) x,t,f
  t= 60.0 * sin(3*x)*cos(2*x)+ 55.0                    !Funcion de temperatura
  f= t-100                                     !Funcion disminuida para encontrar T=100
  
END FUNCTION f

SUBROUTINE biseccion(a,b)

INTEGER :: i,n
REAL(8) :: a,b,a2,b2,m,errorenx,erroreny,raiz, xant, errorpaso

n=FLOOR((LOG(ABS(b-a)/tolerancia))/(LOG(2.0))+0.5)

WRITE(*,'(A,I4,A/)')'Se realizaran aproximadamente ',n,' iteraciones.'
a2=0.
b2=1.8
erroreny=99999.0
i=0
m=(a2+b2)/2.0
errorpaso=1000.0
DO WHILE (tolerancia<ABS(erroreny))
    i=i+1
    xant=m
    errorenx=(abs(b2-a2)/2.0)
    erroreny=f((a2+b2)/2.0)
    WRITE(1,*)'------------------------------------------------------------------'
    WRITE(1,*)'Iteración: ',i
    WRITE(1,'(A,F20.7,A,F20.7,A)')'Se analiza intervalo: [ ',a2,' , ',b2,' ]'
    WRITE(1,'(A,F20.7)')'El error en x es: ',errorenx
    WRITE(1,'(A,F20.7)')'El error en y es: ',erroreny
    WRITE(1,*)
    IF (f(a2)*f(m)<0) THEN
        b2=m
        WRITE(1,*)'B pasara a ser: ',b2
        WRITE(1,*)'------------------------------------------------------------------'
    ELSE
        a2=m
        WRITE(1,*)'A pasara a ser: ',a2
        WRITE(1,*)'------------------------------------------------------------------'
    END IF
    m=(a2+b2)/2.0
    errorpaso= xant-m
END DO
IF ((ABS(erroreny)<tolerancia)) THEN
    errorenx=(abs(b2-a2)/2.0)
    erroreny=f(m)
    raiz=m
    WRITE(1,*) '------------------------------------------------------------------'
    WRITE(1,'(A,F20.7)')'La raiz encontrada es: ',raiz
    WRITE(1,'(A,F20.7)')'El error en x es: ',errorenx
    WRITE(1,'(A,F20.7)')'El error en y es: ',erroreny
ELSE
    WRITE(1,'(A/)')'No hay raices reales en el intervalo o se trata de una SINGULARIDAD'
END IF
WRITE(*,'(A,F20.7/)')'La raiz encontrada es: ',raiz

END SUBROUTINE biseccion

END PROGRAM


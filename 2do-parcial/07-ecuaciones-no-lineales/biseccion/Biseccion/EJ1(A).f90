PROGRAM EJ1_A

IMPLICIT NONE
REAL a,b,tol
INTEGER raices,i
!graficar en konsole u= f(x) y mirar las raices, set yrange
!cambiar la funcion, numero de raices y tolerancia
!para esta funcion en el intervalo [0;3] hay dos raices.En [0,1] y en[1,3]

raices=5

tol=0.001

DO i=1,raices
 WRITE(*,'(A16,I3)')'para la raiz nro',i
 PRINT*, 'ingrese los valores de a y b del intervalo'
 READ*,a,b
 CALL bis(a,b,tol)
END DO
 

CONTAINS

FUNCTION f(x)
REAL x,f

f=0.5*exp(x/3.0)-sin(x)

END FUNCTION

SUBROUTINE bis(a,b,tol)
REAL a,b,tol,m
INTEGER n,i

n=floor(((log10((b-a)/tol))/(log10(2.0)))+0.5)
i=0
DO WHILE ( (i<=n).and.(f(a)/=0) .and. (f(b)/=0))
 m=(a+b)/2.0
  IF ((f(a)*f(m))<0) THEN
   b=m
  ELSE
   a=m
  END IF
 i=i+1
 WRITE(*,'(A11,I3)')'iteracion:',i
 WRITE(*,'(A12,f8.5,A2,f8.5,A2)') 'intervalo: [',a,';',b,']'
 WRITE(*,'(A21,f8.5)')'tamaño del intervalo:',abs(a-b)
 WRITE(*,'(A14,f8.5,A2,f8.5)')'la raiz es: f(',m,')=',f(m)
 PRINT*
END DO

END SUBROUTINE

END PROGRAM

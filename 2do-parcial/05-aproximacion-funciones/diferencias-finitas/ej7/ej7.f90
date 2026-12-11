program ej7
IMPLICIT NONE
INTEGER, PARAMETER:: N=6
REAL xi,hi,x(0:N-1),y(0:N-1),P(0:N-1),VAsc(0:N-1)
real(8)::val1,val2
INTEGER i
CALL CargaDatos(x,y)
xi=X(0)
hi=0.5
CALL IniciaVecAsc(n,y,VAsc)
CALL NewtonAscendente(P,VAsc,xi,hi)
WRITE(*,'(A34)',ADVANCE='NO')'Vector de coeficientes de Newton: '
val1=0.
val2=0.
write(*,*)"pol",P
DO i=N-1,0,-1
  WRITE(*,'(F11.4,A2,I1,X)',ADVANCE='NO')P(i),' X',i
	val1=val1+P(i)*(1.28)**i
	val2=val2+P(i)*(2.3)**i
END DO
write(*,*)
write(*,'(A,F11.4,A,F11.3)')"p(1.28)=",val1," p(2.3)=",val2
CONTAINS

!CARGO LOS DATOS DE LA TABLA
SUBROUTINE CargaDatos(x,y)
  REAL x(0:N-1),y(0:N-1)
	x=[0.5,1.0,1.5,2.,2.5,3.]
	y=[1.143,1.,0.828,0.667,5.33,0.428]
END SUBROUTINE

!INICIA VECTOR DE DIFERENCIAS ASCENDENTES
SUBROUTINE IniciaVecAsc(n,y,VAsc)
 INTEGER i,j,n
 REAL VAsc(0:N-1),y(0:N-1),A(0:N-1),B(0:N-1)
 A=y
 VAsc(0)=A(0)
 DO i=1,n
  B=0
  DO j=0,n-i
   B(j)=A(j+1)-A(j)
  END DO
  VAsc(i)=B(0)
  A=B
 END DO
END SUBROUTINE

!LA CLAVE
SUBROUTINE MultVecBin(j,p,a)
  REAL a,p(0:N-1),Vaux(0:N-1)
  INTEGER i,j
  Vaux=p
  Vaux=Vaux*a
  DO i=j,0,-1 !Hacemos un corrimiento del vector, yendo de atrás hacia adelante para no pisar ningún dato.
    p(i+1)=p(i)
  END DO
  p(0)=0
  p=p+Vaux
END SUBROUTINE

!CALCULA EL FACTORIAL DE UN NUMERO
FUNCTION Factorial(n)
  INTEGER n,i,Factorial
  Factorial=1
  DO i=n,1,-1
    Factorial=Factorial*i  
  END DO
END FUNCTION

!METODO DE NEWTON-DIFERENCIAS ASCENDENTES
SUBROUTINE NewtonAscendente(P,VAsc,xi,horig)
  REAL VAsc(0:N-1),P(0:N-1),s(0:N-1)
  REAL xi,horig,hact
  INTEGER i
  P=0
  !Preparamos el polinomio cargando los dos primeros términos de la fórmula
  P(0)=(-xi*VAsc(1)/horig)+VAsc(0)
  P(1)=VAsc(1)/horig
  hact=horig*horig
  s=0 !Cargamos el s inicial
  s(0)=-xi
  s(1)=1
  DO i=2,N-1 !Vamos hasta N-1 que es la cantidad de términos del polinomio
    !La función llama con el opuesto, es decir, si tenemos X-1 debemos llamar con -1
    CALL MultVecBin(i-1,s,-(xi+(i-1)*horig)) !Vamos multiplicando s 
    P=P+s*VAsc(i)/(Factorial(i)*hact)
    hact=hact*horig
  END DO

end subroutine NewtonAscendente
end program

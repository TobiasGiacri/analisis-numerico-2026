program test
implicit none
INTEGER,PARAMETER :: N=5-1,P=100
REAL(8),dimension(0:N):: x,y,DI(0:N),DS(0:N),DP(0:N),TI(0:N),b(0:N),c(0:N),d(0:N)
REAL(8),dimension(0:N-1)::h !METODO SPLINES CUBICOS
integer::i
!ENCUENTRA COEFICIENTES
CALL CargaDatos(x,y)
!CALCULA VECTOR PASOS
DO i=0,N-1
  h(i)=x(i+1)-x(i)
END DO
!OBTENCION COEFICIENTES A,B,C,D 
CALL SplineCubicoNatural(DS,DP,DI,TI,h,b,c,d)


CONTAINS 

!CARGO LOS DATOS DE LA TABLA
SUBROUTINE CargaDatos(x,y)
	real(8),intent(inout),dimension(1:5)::x,y
	x=[0.,1.,2.,3.,4.]
	y=[-8.,-7.,0.,19.,56.]
END SUBROUTINE

!METODO DE SPLINES CUBICOS
SUBROUTINE SplineCubicoNatural(DS,DP,DI,TI,h,b,c,d)
  REAL(8) DI(0:N),DS(0:N),DP(0:N),TI(0:N),h(0:N-1),b(0:N),c(0:N),d(0:N)
  DI=0
  DS=0
  DP=1
  TI=0
  DO i=1,N-1
    DI(i)=h(i-1)
    DP(i)=2*(h(i-1)+h(i))
    DS(i)=h(i)
    TI(i)=3*(y(i+1)-y(i))/h(i)-3*(y(i)-y(i-1))/h(i-1)
  END DO
  DS(0)=DS(0)/DP(0)
  TI(0)=TI(0)/DP(0)
  DO i=1,N-1
    DS(i)=DS(i)/(DP(i)-DS(i-1)*DI(i))
    TI(i)=(TI(i)-TI(i-1)*DI(i))/(DP(i)-DS(i-1)*DI(i))
  END DO
  c(n)=0
  DO i=N-1,0,-1
    c(i)=TI(i)-DS(i)*c(i+1)
  END DO
  c(0)=0
  DO i=0,N
    b(i)=(y(i+1)-y(i))/h(i)-(2*c(i)+c(i+1))*h(i)/3.0
    d(i)=(c(i+1)-c(i))/(3*h(i))
  END DO
  write(*,*)y
  write(*,*)b
  write(*,*)c
  write(*,*)d
END SUBROUTINE


end program

PROGRAM EJ8
IMPLICIT NONE
INTEGER, PARAMETER:: n=9 !NRO COMPONENTES MATRIZ TRIDIAGONAL
INTEGER, PARAMETER:: ITER=500
REAL(8),PARAMETER::k=0.99,r=1.,Dx=1.,pc=0.827904,Dt=r*pc*(dx**2)/k, pi=3.1415926,TOL=0.0000000001
REAL(8), PARAMETER::C1=0.,C2=0., C2P=100. !CONDICIONES DE FRONTERA
REAL(8) t,x
INTEGER i
REAL(8), DIMENSION(n):: u0,d0,l0,b,sol

!INICIALIZA TRIDIAGONALES
CALL ELIPTICA(SOL)
WRITE(*,*)SOL
b=TERMIND(SOL)
write(*,*)b
WRITE(*,*)

do i=1,n
 d0(i)=4.
 select case (i)
  case(1)
   l0(i)=0.
   u0(i)=-1.
  case(n)
   l0(i)=-1.
   u0(i)=0.
  case default
   l0(i)=-1.
   u0(i)=-1.
 end select
enddo

!CALCULA Y ESCRIBE EN ARCHIVO VALORES U
open(1,file='DATOS.dat',status='replace')
t=0.
x=0.
write(1,'(F4.2)') 0.
write(1,*)
write(1,'(2F15.6)') x,c1
do i=1,n
 x=x+dx
 write(1,'(2F15.6)') x,sol(i)
enddo
write(1,'(2F15.6)') x+dx,c2

do while(t<10*Dt)
 x=0.
 t=t+dt
 write(1,'(F4.2)') t
 write(1,*)
 write(1,'(2F15.6)') x,C1
 call SolThomas(u0,d0,l0,b,sol)
 do i=1,n
  x=x+dx
  write(1,'(2F15.6)') x,sol(i)
 enddo
 write(1,'(2F15.6)') x+dx,C2
 b= TERMIND(SOL) !RECALCULA VECTOR TERMINOS INDEPENDIENTES CON NUEVOS VALORES ANTERIORES
 write(*,*)b
enddo
close(1,status='keep')  
        
!call system('C:\gnuplot\bin\gnuplot.exe -persist script.p') (OJO SCRIP NO ADAPTADO)


CONTAINS

!ELIPTICA
SUBROUTINE ELIPTICA(T)
 REAL(8) T(n),Tant(n),error
 INTEGER j
 I=0
 error=2*tol
 do while ((error.gt.tol).and.(k.lt.iter)) !Comienza el ciclo de jacobi
  Tant=T !Guardo u en iteracion anterior
   T(1) = (C1 + T(2))/2.
   do j=2,n-1
    T(j) = (T(j-1) + T(j+1))/2. !ojo solo trasnmision lateral/    T(i,j) = (T(i-1,j) + T(i+1,j) + T(i,j-1) + T(i,j+1))/4.
   enddo
   T(n) = (C2P + T(n-1))/2.
 error = MAXVAL(ABS(Tant - T)) !Recalculo el error
 I=I+1
 enddo
end subroutine

FUNCTION TERMIND(SOL)
REAL(8) SOL(n),TERMIND(n)
TERMIND(1)=SOL(2)+C1
DO i=2, n-1
TERMIND(i)=SOL(i-1)+SOL(i+1)
END DO
TERMIND(n)=SOL(n-1)+C2
END FUNCTION

!METODO THOMAS
!    A - sub-diagonal (means it is the diagonal below the main diagonal)
!    B - the main diagonal
!    C - sup-diagonal (means it is the diagonal above the main diagonal)
!    D - right part(TERMINOS INDEPENDIENTES)
!    X - the answer
!    n - number of equations
SUBROUTINE SOLTHOMAS(a,b,c,d,sol)
 REAL(8),dimension(n),intent(in) :: a,b,c,d
 REAL(8),dimension(n),intent(out) :: sol
 REAL(8),dimension(n) :: cp,dp
 REAL(8) :: m
 INTEGER i
! INICIALIZA C-prima y D-prima
 cp(1) = c(1)/b(1)
 dp(1) = d(1)/b(1)
! CALCULA C-prima and D-prima
 DO i = 2,n
  m = b(i)-cp(i-1)*a(i)
  cp(i) = c(i)/m
  dp(i) = (d(i)-dp(i-1)*a(i))/m
 END DO
! initialize x
  sol(n) = dp(n)
! solve for x from the vectors c-prime and d-prime
  DO i = n-1, 1, -1
   sol(i) = dp(i)-cp(i)*sol(i+1)
  END DO
END SUBROUTINE

END PROGRAM

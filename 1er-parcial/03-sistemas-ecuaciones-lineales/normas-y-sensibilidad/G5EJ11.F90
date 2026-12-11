PROGRAM EJ11
INTEGER, PARAMETER::n=9
REAL(8),PARAMETER::TGW=4.,L=48.,DX=L/8.,DT=DX/SQRT(TGW), V=0.
REAL(8) U(n),U0(n),U1(n),X,t
INTEGER i

OPEN(UNIT=2,FILE='DATOS.DAT',STATUS='REPLACE')

!CONDICIONES INICIALES
u(1)=0.
u(n)=0.
X=0
WRITE(2,'(F5.2)')0.
WRITE(2,'(2F12.4)')0.,U(1)
DO i=2,n-1
 X=X+DX
 U(i)=X*(X-L)/(L**2)
 WRITE(2,'(2F12.4)')X,U(i)
END DO
WRITE(2,'(2F12.4)')L,U(n)
WRITE(2,'(X)')

!PRIMER PASO
X=0.
U0=U
t=DT
WRITE(2,'(F5.2)')t
WRITE(2,'(2F12.4)')0.,U(1)
DO i=2,n-1
X=X+DX
select case(i)
 case(2)
  U(i)=2.
 case(5)
  U(i)=-1.
 case default
  U(i)=(U0(i+1)+U0(i-1))/2.
 end select
WRITE(2,'(2F12.4)')X,U(i)
END DO
WRITE(2,'(2F12.4)')L,U(n)
WRITE(2,'(X)')
!RESTO DE ITERACIONES

do while(t<100)
 t=t+dt
 x=0.
 WRITE(2,'(F5.2)') t
 WRITE(2,'(2F12.4)')0.,U(1)
 U1=U
 do i=2,n-1
  X=X+DX
  U(i)=U1(i+1)+U1(i-1)-U0(i)
  WRITE(2,'(2F12.4)')X,U(i)
 enddo
 WRITE(2,'(2F12.4)')L,U(n)
 WRITE(2,'(X)')
 U0=U1
enddo

CLOSE (2,STATUS='KEEP')
END PROGRAM

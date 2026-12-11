PROGRAM PUNTO6a
IMPLICIT NONE
INTEGER,PARAMETER::nx=6
REAL(8),PARAMETER::k=1.,r=1/5.,Dx=1/5.,cp=1.,Dt=r*cp*(dx**2)/k, pi=3.1415926
REAL(8) u(nx),x
INTEGER m

!ASIGNO CONDICIONES INICIALES Y FRONTERA
x=0
DO m=2,nx-1
  x=x+dx
 u(m)=sin(x*pi)
END DO
u(1)=0 
u(6)=0

!RESUELVE SISTEMA
open(unit=3,file='sol.dat',status='replace')
 Call PARABOLICA(u)
close(3,status='keep')

CONTAINS

!PARABOLICA
SUBROUTINE PARABOLICA(T)
 REAL(8)tf,T(nx),TANT(nx),dist
 INTEGER i
 dist=0
 do i=1,nx
 WRITE(3,'(3F7.2)')dist, 0., T(i)
 dist=dist+dx
 end do
 WRITE(3,'(X)')
 tf=0
 dist=0
 do while (tf.lt.0.14) !ojo limite tiempo
  TANT=T
  tf=tf+Dt
  WRITE(3,'(3F7.2)')0.,tf, T(1)
  do i=2,nx-1
   dist=dist+dx
   T(i)=r*(TANT(i-1)+TANT(i+1))+(1.0-2.0*r)*TANT(i)
   WRITE(3,'(3F7.2)')dist, tf, T(i)
  end do
  WRITE(3,'(3F7.2)')1.,tf, T(nx)
  WRITE(3,'(X)')
 end do
end subroutine

END PROGRAM


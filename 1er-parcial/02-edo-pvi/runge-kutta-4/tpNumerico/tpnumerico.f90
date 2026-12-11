Program VigaIsostatica
  integer, parameter:: cantec=2,n=3!n= CANTIDAD DE SECCIONES, !E=Modulo de Young
  real(8), parameter:: tol=1E-6, E=2.7E9, pi=3.14159,I=4.3E-7
  real(8), dimension(0:cantec)::v
  real(8) xf,fuerza
  write(*,*)'Ingrese el largo de la viga'
  read(*,*)xf
  write(*,*)'Ingrese la fuerza, en kgf, ubicada en la mitad de la viga'
  read(*,*)fuerza
  call RungeKutta(v,xf,fuerza)
  call EulerModificado(v,xf,fuerza)
  call eulersimple(v,xf,fuerza)
  call system("C:\gnuplot\bin\gnuplot.exe -persist script.p")
contains

subroutine RungeKutta(v,xf,fuerza)
  real(8), dimension(0:cantec)::v 
  real(8) h,xf,error,fuerza
  integer iter
  iter=0
  v(0)=0.   !x
  v(1)=0.   !y
  v(2)=0.   !y'
  h=0.001
  open(unit=1,file='rk4.dat',status='replace')
  write(1,'(4F30.20)')v,h
  write(*,*)tol
  error=2.*tol 
  write(*,*)error
  do while (v(0)<=xf)
    iter=iter+1
    call rk4(v,h,fuerza)
    write(1,'(4F30.20)')v,h
    call rktol(v,h,error,fuerza)
  end do
  close(1)
  write(*,'(A35,I5)')'Iteraciones Runge Kutta 4to Orden:  ',iter
end subroutine


function f(v,fuerza)
  real(8), dimension(0:cantec):: v, f
  real(8) M,fuerza
  M=fuerza*(v(0)-xf/2)
  f(0)=1.
  f(1)=v(2)
  f(2)=(M/(I*E))*(1.+(v(2))**2.)**(3./2.)
end function

subroutine rk4(v,h,fuerza)
  real(8), dimension(0:cantec)::v,k1,k2,k3,k4
  real(8) h,fuerza
  k1=h*f(v,fuerza)
  k2=h*f(v+k1/2.,fuerza)
  k3=h*f(v+k2/2.,fuerza)
  k4=h*f(v+k3,fuerza)
  v=v+(k1+2.*k2+2.*k3+k4)/6.
end subroutine 

subroutine rktol(v,h,error,fuerza)
  real(8), dimension(0:cantec)::v,v1,v2
  real(8) error,h,fuerza
  v1=v; v2=v
  do while (error>tol)
    call rk4(v1,h,fuerza)
    call rk4(v2,h/2.,fuerza)
    call rk4(v2,h/2.,fuerza)
    error=maxval(abs(v1-v2))
    if (error>tol) then
      h=h/2.
    end if
  end do
end subroutine  


subroutine eulersimple(v,xf,fuerza)
real(8), dimension(0:cantec)::v
real(8) xf,h,fuerza
integer iter
  iter=0
  v(0)=0.   !x
  v(1)=0.   !y
  v(2)=0.   !y'
  h=0.001
open(UNIT=3,FILE='EULERsimple.dat',STATUS='REPLACE')
 WRITE (3,'(4F30.20)')v,h
  do while (v(0)<=xf)
  iter=iter+1
  v=v+h*f(v,fuerza) 
  WRITE (3,'(4F30.20)')v,b
  end do
    write(*,'(A35,I5)')'Iteraciones Euler Simple         :  ',iter
close(3)
end subroutine

SUBROUTINE EulerModificado(v,xf,fuerza)
REAL(8), DIMENSION(0:cantec) :: v,vp
REAL(8) ::h,xf,fuerza
integer iter
  iter=0
  v(0)=0.   !x
  v(1)=0.   !y
  v(2)=0.   !y'
  h=0.001
open(UNIT=2,FILE='datosEULER.dat',STATUS='REPLACE')
 WRITE (2,'(4F30.20)')v,h
 DO WHILE (v(0)<=xf)
 iter=iter+1
 vp = f(v,fuerza)
 v = v + h*(vp + f(v + h*vp,fuerza))/2.0
 WRITE (2,'(4F30.20)')v,h
 END DO
close(2)
  write(*,'(A35,I5)')'Iteraciones Euler Modificado     :    ',iter
end SUBROUTINE
   
end program


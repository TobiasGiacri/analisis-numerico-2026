Program ParabolicaImplicito
  real(8),allocatable :: vec(:)
  real(8), parameter :: tol=0.0001, long=2., tf=1.
  integer, parameter :: n=9
  integer i
  real(8) deltat,r,x,dx,capacidad,conductividad,densidad !c,k,p respectivamente
  allocate (vec(n))
  r=1.5; dx=long/(n-1) !o deltat=...
  capacidad=0.11; densidad=7.8; conductividad=0.13
  deltat=r*capacidad*densidad*(dx**2)/conductividad !si conoces deltat
  !r=(deltat*conductividad)/capacidad*densidad*(dx**2) si conoces r
  open(unit=2,file='vectorinicial.txt',status='replace')
  x=0.
  do i=1,n !armo vector inicial y lo guardo en archivo
    if (x<=1) then
      vec(i)=100.*x
    else
      vec(i)=100.*(2.-x)
    end if
    write(2,*)x,vec(i)
    x=x+dx
  end do
  close(2)
  open(unit=2,file='vector.txt',status='replace')
  call parabol(vec,r,tf,deltat)
  x=0.
  do i=1,n !guardo en archivo el vector solucion
    write(2,*)x,vec(i)
    x=x+dx
  end do
  close(2)
  !ploteo
  open(unit=2,file='plotear.p',status='replace')
  write(2,'(A)',advance='no')'plot "vector.txt" with points lt 7, "vectorinicial.txt" with lines'
  call system("gnuplot -persist 'plotear.p'")
  
contains

subroutine parabol(vec,r,tf,deltat)
  real (8),allocatable :: vecant(:),veciter(:)
  real(8) e,vec(n),r,deltat,t,tf
  integer i
  allocate (vecant(n),veciter(n))
  t=0.
  do while (t<tf)
    vecant=vec
    e=2*tol
    write(*,'(10f10.4)')t,vec
    do while (e>tol)
      veciter=vec
      do i=2,n-1
        vec(i)=(r*vecant(i-1)+(2-2*r)*vecant(i)+r*vecant(i+1)+r*vec(i+1)+r*vec(i-1))/(2+2*r)
      end do
      e=maxval(abs(veciter-vec))
    end do     
    t=t+deltat
  end do
end subroutine 
end program

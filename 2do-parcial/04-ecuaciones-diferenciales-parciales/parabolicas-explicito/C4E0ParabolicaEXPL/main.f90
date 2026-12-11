Program Parabolica
  real(8),allocatable :: vec(:)
  real(8), parameter :: tol=0.001, long=2., tf=1.
  integer, parameter :: n=9
  integer i
  real(8) deltat,r,x,dx,capacidad,conductividad,densidad !c,k,p respectivamente
  allocate (vec(n))
  r=0.5; dx=long/(n-1) !o deltat=...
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
  call parabol(vec,r,tf,deltat,conductividad)
  x=0.
  do i=1,n !guardo en archivo el vector solucion
    write(2,*)x,vec(i)
    x=x+dx
  end do
  close(2)
  !ploteo
  open(unit=2,file='plotear.p',status='replace')
  write(2,'(A)',advance='no')'plot [0:2][0:110]"vector.txt" with points lt 7, "vectorinicial.txt" with lines'
  call system("gnuplot -persist 'plotear.p'")
  
contains

subroutine parabol(vec,r,tf,deltat,conductividad)
  real (8),allocatable :: vecsig(:)
  real(8) e,vec(n),r,deltat,t,tf,conductividad !k,h=... coef de transferencia calor,tcamb=... temperatura cambiante
  integer i
  allocate (vecsig(n))
  e=2*tol
  t=0.
  vecsig=vec
  do while (t<tf)
    !si la izq tiene una condicion de Neumann:
    !si la derivada es igual a 0
    !vecsig(1)=vec(2)
    !si es distinta de 0
    !vecsig(1)=vec(2)-(vec(1)-tcamb)*h*dx/k
    
    !si la der tiene una condicion de Neumann:
    !si la derivada es igual a 0
    !vecsig(n)=vec(n-1)
    !si es distinta de 0
    !vecsig(n)=vec(n-1)-(vec(n)-tcamb)*h*dx/k
    write(*,'(10f10.4)')t,vec
    do i=2,n-1
      vecsig(i)=r*(vec(i+1)+vec(i-1))+(1-2.*r)*vec(i)
    end do
    t=t+deltat
    vec=vecsig
  end do
  conductividad=conductividad !solo para que no diga unnused variable
end subroutine 
end program

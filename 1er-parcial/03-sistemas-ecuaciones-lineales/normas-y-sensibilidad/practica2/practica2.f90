Program Parabolica
  real(8),allocatable :: vec(:)
  real(8), parameter :: tol=0.001, long=1.5!, pi=3.1415
  integer, parameter :: n=31
  integer i
  real(8) deltat,r,tf,x,dx,capacidad,conductividad,densidad !c,k,p respectivamente
  allocate (vec(n))
  r=0.5; dx=long/(n-1); !seria deltax !o deltat=...
  capacidad=457; densidad=7848; conductividad=50
  deltat=r*capacidad*densidad*(dx**2)/conductividad !si conoces r
  !r=(deltat*conductividad)/capacidad*densidad*(dx**2) si conoces deltat 
  tf=200.*deltat
  
  open(unit=2,file='vectorinicial.txt',status='replace')
  x=0.
  do i=1,n !armo vector inicial y lo guardo en archivo
    if (x<1.48999) then
      vec(i)=24.
    else
      vec(i)=800.
    end if
    write(2,*)x,vec(i)
    x=x+dx!iteracion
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
  write(2,'(A)',advance='no')'plot [0:2.5][0:2]"vector.txt" with linespoints lt 7, "vectorinicial.txt" with lines'
  call system("C:\gnuplot\bin\gnuplot.exe -persist plotear.p")
  
contains

subroutine parabol(vec,r,tf,deltat,conductividad)
  real (8),allocatable :: vecsig(:)
  real(8) e,vec(n),r,deltat,t,tf,conductividad !k,h=... coef de transferencia calor,tcamb=... temperatura cambiante
  integer i
  allocate (vecsig(n))
  e=2.*tol
  t=0.
  vecsig=vec
  write(*,'(A,36f10.4)')'Tiempo   ',0.,0.+dx,0+2*dx,0+3.*dx,0+4.*dx,0+5.*dx,0+6.*dx,0+7.*dx,0+8.*dx,0+9.*dx,0+10.*dx,0+11.*dx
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
    write(*,'(36f10.4)')t,vec
    do i=2,n-1
      vecsig(i)=r*(vec(i+1)+vec(i-1))+(1-2.*r)*vec(i)!expresion general del metodo explicito
    end do
    t=t+deltat
    !vecsig(n)=25.-(t/10.)
    vecsig(n)=350.+(t/10.)
    vec=vecsig
  end do
  conductividad=conductividad !solo para que no diga unnused variable
end subroutine 
end program

Program ParabolicaImplicito
  real(8),allocatable :: vec(:)
  real(8), parameter :: tol=0.0001, long=80., tf=0.001
  integer, parameter :: n=9
  integer i
  real(8) deltat,x,dx,ten,g,w !tension, gravedad,peso respectivamente
  allocate (vec(n))
  dx=long/(n-1)
  ten=80.*40000. !tension= longitud x fuerza (cm x gr)
  g=980. !cm
  w=1. !gr
  deltat=dx*sqrt(w/(ten*g))
  open(unit=2,file='vectorinicial.txt',status='replace')
  x=0.
  do i=1,n !armo vector inicial y lo guardo en archivo
    if (x<=20) then
      vec(i)=3.*x/100.
    else
      vec(i)=(80.-x)/100.
    end if
    write(2,*)x,vec(i)
    x=x+dx
  end do
  close(2)
  call parabol(vec,deltat)
  
contains

subroutine parabol(vec,deltat)
  real (8),allocatable :: vecsig(:),vecinicial(:),vecant(:),v(:) !de vel inicial
  real(8) e,vec(n),deltat,t
  integer j,pasos,perio
  allocate (vecsig(n),v(n),vecinicial(n),vecant(n))
  e=2*tol
  vecinicial=vec
  v=0.
  t=0.
  do pasos=1,20
    if (pasos==1) then
      do j=1,n
        if (j.ne.1 .and. j.ne.n) then
          vecsig(j)=(vec(j+1)+vec(j-1))/2.+v(j)*deltat
        end if
      end do    
    else
      do j=1,n
         if (j.ne.1 .and. j.ne.n) then
           vecsig(j)=vec(j-1)+vec(j+1)-vecant(j)   
         end if
       end do 
    end if        
    t=t+deltat
    !if (pasos==3) then !si queres plotear alguna iteracion en especial
    !if (abs(tf-t)<tol) then !si queres plotear en algun tiempo determinado
    !  call plotear(vec,dx)
    !  write(*,*)pasos
    !end if  
    vecant=vec
    vec=vecsig
    write(*,'(i0,9f8.4)')pasos,vec !escribo vector temperatura
    if (maxval(abs(vecinicial-vec))<tol) then
      perio=pasos
      write(*,'(A,i0)')'Posible periodo de pasos: ',perio
    end if  
  end do
  call plotear(vec,dx) !si se quiere plotear la ultima iteracion
  write(*,'(A,f10.8)')'Delta tiempo: ',deltat
  write(*,'(A,f8.2)')'Frecuencia (Hz): ',(1./(perio*deltat))
end subroutine 

subroutine plotear(vec,dx)
  real(8) vec(n),dx,x
  open(unit=2,file='vector.txt',status='replace')
  x=0.
  do i=1,n !guardo en archivo el vector solucion
    write(2,*)x,vec(i)
    x=x+dx
  end do
  close(2)
  !ploteo
  open(unit=2,file='plotear.p',status='replace')
  write(2,'(A)',advance='no')'plot [0:80][-0.4:0.8]"vector.txt" with lines title "despues" lt 7, '
  write(2,*)'"vectorinicial.txt" title "inicial" with lines lt 3'
  call system("gnuplot -persist 'plotear.p'")
end subroutine
  
end program

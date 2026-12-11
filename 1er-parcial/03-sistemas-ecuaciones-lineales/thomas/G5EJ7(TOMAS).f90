program ejercicio_7a
implicit none
    integer,parameter:: n=4     !Número de componentes de los vectores de la matriz Tri-Diagonal
    real(8),dimension(n):: u0,d0,l0,b
    real(8),parameter:: dx=0.2,r=1.,pi=3.141592654
    real(8) t,dt,x
    integer i
    
        dt=r*dx**2
        
        open(1,file='flujo.dat',status='replace')
        x=0.
        write(1,'(F4.2)') 0.
        write(1,*)
        write(1,'(2F15.6)') x,0.
        
        do i=1,n
            d0(i)=4.
            x=x+dx
            b(i)=sin(pi*x)
            write(1,'(2F15.6)') x,b(i)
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
        
        write(1,'(2F15.6)') x+dx,0.
        write(1,*)
        
        t=0.
        do while(t<0.5)
            t=t+dt
            x=0.
            write(1,'(F4.2)') t
            write(1,*)
            write(1,'(2F15.6)') x,0.
            call Thomas(u0,d0,l0,b)
            do i=1,n
                x=x+dx
                write(1,'(2F15.6)') x,b(i)      !Graba en un archivo el flujo de calor
            enddo
            write(1,'(2F15.6)') x+dx,0.
            write(1,*)
        enddo
        
        !call system('C:\gnuplot\bin\gnuplot.exe -persist script.p')
        close(1,status='keep')

contains

subroutine Thomas(u_org,d_org,l_org,b)
    real(8),dimension(:),intent(in):: u_org,d_org,l_org
    real(8),dimension(:),intent(inout):: b
    real(8),dimension(:),allocatable:: u,d,l    !Definicion de copias de los vectores
    integer k
    
        allocate(u(n),d(n),l(n))
        u=u_org; l=l_org; d=d_org
        
        do k=1,n-1
            u(k)=u(k)/d(k)
            b(k)=b(k)/d(k)
            d(k)=1.
            d(k+1)=d(k+1)-l(k+1)*u(k)
            b(k+1)=b(k+1)-l(k+1)*b(k)
            l(k+1)=0.
        enddo
        
        b(n)=b(n)/d(n)
        do k=n-1,1,-1
            b(k)=b(k)-u(k)*b(k+1)/d(k)      !Cálculo de la Solución
        enddo
        
        deallocate(u,l,d)

end subroutine Thomas

end program

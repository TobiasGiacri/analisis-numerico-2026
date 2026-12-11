module ej14
    implicit none
    contains
        subroutine ingresamat(mat,n)
            implicit none
            integer, intent(in)::n
            real, intent(out),dimension(n,n)::mat
            integer i,j
            do i=1,n,1
                do j=1,n,1
                    mat(i,j)=1.0
                end do
            end do
        end subroutine ingresamat
        
        subroutine escribemat(mat,n)
            implicit none
            integer, intent(in)::n
            real, intent(in),dimension(n,n)::mat
            integer i,j
            do i=1,n,1
                do j=1,n,1
                    write(*,*)mat(i,j)
                end do
            end do
        end subroutine escribemat
        
        subroutine matarch(mat,n)
            implicit none
            integer, intent(in)::n
            real, intent(in), dimension(n,n)::mat
            integer i,j
            open(unit = 1, file = 'matriz.dat')
            do i=1,n,1
                do j=1,n,1
                    if(i .eq. n)then
                        write(1,'(F4.2,/)')mat(i,j)
                    else
                        write(1,'(F4.2)')mat(i,j)
                    end if
                end do
            end do
            close(1)
        end subroutine matarch
        
        subroutine ingresavec(v,n)
            implicit none
            integer, intent(in) :: n
            real, intent(out), dimension(n) :: v
            integer i
            do i=1,n
                v(i)=1.0
            end do
        end subroutine ingresavec
        
        subroutine imprimevec(v,n)
            implicit none 
            integer, intent(in) :: n
            real, intent(in),dimension(n) :: v
            
            print *, v
        end subroutine imprimevec
        
        subroutine vecarch(v,n)
            implicit none
            integer, intent(in)::n
            real, intent(out),dimension(n)::v
            integer i
            open(unit = 2,file = 'vector.dat')
            do i=1,n
                write(1,'(F4.2)')v(i)
            end do
        end subroutine vecarch
end module ej14

program g1e14
    use ej14
    implicit none
    integer n
    real, allocatable :: mat(:,:),v(:)
    write(*,*)'ingrese la dimension de la matriz'
    read(*,*)n
    allocate(mat(n,n))
    call ingresamat(mat,n)
    call escribemat(mat,n)
    call matarch(mat,n)
    print *,'ingrese la dimension del vector'
    read *,n
    allocate(v(n))
    call ingresavec(v,n)
    call imprimevec(v,n)
    call vecarch(v,n)
    deallocate(mat)
    deallocate(v)
end program


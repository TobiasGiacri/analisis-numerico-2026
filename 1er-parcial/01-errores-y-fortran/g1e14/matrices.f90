module ej14
    implicit none
    contains
        subroutine ingresamat(mat,n)
		    integer n,i,j
            real mat(n,n)
            do i=1,n,1
                do j=1,n,1
                    m(i,j)=1.0
                end do
            end do
        end subroutine ingresamat
        
        subroutine escribemat(mat,n)
            integer i,j,n
            real mat(n,n)
            do i=1,n,1
                do j=1,n,1
                    write(*,*)m(i,j)
                end do
            end do
        end subroutine escribemat
        
        subroutine matarch(mat,n)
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
end module

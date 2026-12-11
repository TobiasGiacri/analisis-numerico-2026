module utiles
    implicit none
    
contains
    
    subroutine ingresaMatriz(mat,  n)
        implicit none
        integer, intent(in) :: n
        real(8), intent(inout) :: mat(n, n)
        integer i, j

        do i = 1, n
            do j = 1, n
                write(*, *) 'Ingrese el elemento ',i,' ',j,' de la matriz: '
                read(*, *) mat(i,j)
            end do
        end do
    end subroutine ingresaMatriz

    subroutine ingresaVector(vec,  n)
        implicit none
        integer, intent(in) :: n
        real(8), intent(inout) :: vec(n)
        integer i
    
        do i = 1, n
            write(*, *) 'Ingrese el elemento ',i,' del vector: '
            read(*, *) vec(i)
        end do
    end subroutine ingresaVector
        
    subroutine muestraMatriz(mat,  n)
        implicit none
        integer, intent(in) :: n
        real(8), intent(in) :: mat(n, n)
        integer i, j

        do i = 1, n
            do j = 1, n
                write(*, '(F10.5)', advance = 'no') mat(i, j)
            end do
            write(*, '(A)', advance = 'yes')''
        end do
    end subroutine muestraMatriz

    subroutine muestraVector(vec,  n)
        implicit none
        integer, intent(in) :: n
        real(8), intent(in) :: vec(n)
        integer i

        do i = 1, n
            write(*, '(F10.5)') vec(i)
        end do
    end subroutine muestraVector

    subroutine grabaMatriz(mat,  n)
        implicit none
        integer, intent(in) :: n
        real(8), intent(in) :: mat(n, n)
        integer i, j

        open(2, file = 'matriz.dat')
        do i = 1, n
            do j = 1, n
                write(2, '(F10.5)', advance = 'no') mat(i, j)
            end do
            write(2, '(A)', advance = 'yes')''
        end do
        close(2)
    end subroutine grabaMatriz

    subroutine grabaVector(vec,  n)
        implicit none
        integer, intent(in) :: n
        real(8), intent(in) :: vec(n)
        integer i

        open(2, file = 'vector.dat')
        do i = 1, n
            write(2, '(F10.5)') vec(i)
        end do
        close(2)
    end subroutine grabaVector

end module utiles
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

program menu
    implicit none
    character op
    integer n
    real(8), allocatable :: mat(:, :), vec(:)

    op = '1'
    do while(op /= '7')
        write(*,*)'1 - Graba un matriz en un archivo'
        write(*,*)'2 - Graba un vector en un archivo'
        write(*,*)'3 - Ingresa una matriz'
        write(*,*)'4 - Ingresa un vector'
        write(*,*)'5 - Muestra una matriz'
        write(*,*)'6 - Muestra un vector'
        write(*,*)'7 - Finalizar el programa'
        write(*,*)'Ingrese la opción deseada: '
        read(*,*) op
        select case(op)
        case('1')
            call grabaMatriz(mat, n)
        case('2')
            call grabaVector(vec, n)
        case('3')
            write(*,*) 'Ingrese el tamaño de la matriz: '
            read(*,*) n
            allocate(mat(n, n))
            call ingresaMatriz(mat, n)
        case('4')
            write(*,*) 'Ingrese el tamaño del vector: '
            read(*,*) n
            allocate(vec(n))
            call ingresaVector(vec, n)
        case('5')
            call muestraMatriz(mat, n)
        case('6')
            call muestraector(vec, n)
        case default
            write(*,*) 'Opción incorrecta'
        end select
    end do
    deallocate(mat, vec)
end program menu
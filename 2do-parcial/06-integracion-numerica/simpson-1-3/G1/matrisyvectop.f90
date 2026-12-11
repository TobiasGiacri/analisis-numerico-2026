module MatrisyVectOp

implicit none

contains

subroutine cargaM(mat)
real(8) :: mat(n,n)
! Valores de ejemplo para la matriz
mat = reshape((/ 1.0, 12.0, 3.0, &
                 8.0, 10.0, 5.0, &
                 3.0, 5.0, 6.0 /), shape(mat))
end subroutine cargaM

subroutine imprimeM(mat)
real(8) :: mat(n,n)
integer i, j
do i = 1, n
  do j = 1, n
    write(*,'(F8.4)')mat(i,j)
  end do
end do
end subroutine imprimeM

subroutine GrabaM(mat)
real(8) :: mat(n,n)
integer i, j
open(unit = 1, file ='matriz.dat')
do i = 1, n
  do j = 1, n
    write(1,'(F8.4)')mat(i,j)
  end do
end do
close(1)
end subroutine GrabaM

subroutine cargaV(array)
real(8) :: array(n)
data staticVector / 1.0, 2.0, 3.0, 4.0, 5.0 /
end subroutine cargaV

subroutine imprimeV(array)
real(8) :: array(n)
open (unit =2, file = 'vect.dat')
integer i
do i = 1, n
  write (2,'(F8:4)') array(i)
end do
close(2)
end subroutine imprimeV

subroutine GrabaV(array)
real(8) :: array(n)
integer i
    do i = 1, n
        write (*,'(F8:4)') array(i)
    end do
end subroutine GrabaV

end module MatrisyVectOp

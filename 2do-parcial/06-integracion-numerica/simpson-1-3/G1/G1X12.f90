program G1X12

implicit none

!declaracion de variables

integer , parameter :: n = 3
real(8) :: mat(n,n)
logical :: istrue

!programa

call cargaM(mat)
istrue = esdiag(mat,n) 
if (istrue) then
  write (*,'(A6)') "cumple"
else
  write(*,'(A9)') "no cumple"
end if

contains

!subrutina de carga de matriz 

subroutine cargaM(mat)
real(8) :: mat(n,n)
! Valores de ejemplo para la matriz
mat = reshape((/ 1.0, 12.0, 3.0, &
                 8.0, 10.0, 5.0, &
                 3.0, 5.0, 6.0 /), shape(mat))
end subroutine cargaM

!funcion es diagonal

logical function esdiag(mat, n)
!declaracion de variables
real(8) mat(:,:)
integer n
integer i,j
real(8) suma
!funcion
logical aux
aux = .TRUE.
i = 2
do while ((aux .eqv. .TRUE.).AND.(i < n))
  j = 1
  suma = 0
  do while ((j < i) .AND. (suma < mat(i,i)))
    suma = suma + mat(i,j)
    j = j + 1
  end do
  if (suma < mat(i,i)) then
    i = i + 1
  else
    aux = .FALSE.
  end if
end do
esdiag = aux
end function esdiag

end program G1X12

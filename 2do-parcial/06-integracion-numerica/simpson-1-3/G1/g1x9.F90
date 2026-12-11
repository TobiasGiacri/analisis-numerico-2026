program G1X9

implicit none

!declaracion de variables
character :: rta
real(8) :: x
integer :: i
!programa
i = 0
OPEN(UNIT=1, FILE='valores.dat')
write(*,'(A28)') "desea ingresar un valor? s/n"
read (*,*) rta
do while (rta /= 'n')
  i = i + 1
  write(*,'(A16)') "ingrese un valor"
  read (*,*) x
  write(1,'(I3, F3.5, 3F5.5)')i, x, sin(x), cos(x), tan(x)
  write(*,'(I3, ES3.5, 3ES5.5)')i, x, sin(x), cos(x), tan(x)!preguntar por como se muestra en pantalla, quiza es cambio de formato
  write(*,'(A28)') "desea ingresar un valor? s/n"
  read (*,*) rta
end do
close(1)
end program G1X9

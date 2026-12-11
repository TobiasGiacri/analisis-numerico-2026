program G1X13a15
use matrisyvectOp !como declarar modulo

implicit none

!declaracion de variables
real(8), allocatable  :: mat(:,:)
real(8), allocatable :: array(:)
integer n
character op
read (*,*) n
allocate (mat(n,n))
allocate (array(n))
!programa
write (*,('A70'))"CargaM 1|imprimeM 2| GrabaM 3| cargaV 4|imprimeV 5| GrabaM 6| salir 7"
read (*,*)op
do while (op /= '7')
  Select case (op)
    case('1')
      cargaM(mat)
    case('2')
      imprimeM(mat)
    case('3')
      GrabaM(mat)
    case('4')
      cargaV(array)
    case('5')
      imprimeV(array)
    case('6')
      GrabaV(array)
  end select
  write (*,('A70'))"CargaM 1|imprimeM 2| GrabaM 3| cargaV 4|imprimeV 5| GrabaM 6| salir 7"
  read (*,*)op
end do
deallocate (mat)

end program G1X13a15


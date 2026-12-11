program norma_de_un_vector

  implicit none
  integer i,j,n
  real maxi, suma
  real,allocatable :: m(:,:)
  write(*,*)'Ingrese la dimension de la matriz'
  read(*,*)n
  allocate (m(n,n))
  
  do i=1,n
    do j=1,n
    write(*,*)'Ingrese el elemento de la fila',i,'columna',j
    read(*,*)m(i,j)
    end do
  end do
  
  maxi=-99999
  do i=1,n
    suma = 0;
    do j=1,n
      suma = suma + m(i,j)
    end do
    write(*,'(F10.3)')suma
    if (suma > maxi) then
      maxi = suma
    end if
  end do
  write(*,'(F10.3)') 'Norma M',maxi
  end program    
  
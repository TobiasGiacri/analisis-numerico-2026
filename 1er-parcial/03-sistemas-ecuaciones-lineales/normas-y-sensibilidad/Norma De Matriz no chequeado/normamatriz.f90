program norma_de_un_vector

implicit none
integer i,j,n
real maxi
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
  do j=1,n
  if (m(i,j)>maxi) then
  maxi=m(i,j)
  end if
  end do
end do
write(*,'(F10.3)')maxi
end program    

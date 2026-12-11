
program norma_vector

implicit none
integer i,n
real maxi
real,allocatable::v(:)
write(*,*)'Ingrese la dimension del vector'
read(*,*)n

do i=1,n
 write(*,*)'Ingrese el valor del lugar',i
 read(*,*)v(i)
end do

do i=1,n
if (v(i)>maxi) then
maxi=v(i)
end if
end do
write(*,*)maxi
end program

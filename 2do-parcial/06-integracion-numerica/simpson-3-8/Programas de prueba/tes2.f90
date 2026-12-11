program siete
implicit none
integer A(10),i

write(*,*) 'introducir valores'
do i=0,10
read(*,*) A(i)
end do

write(*,*) 'los valores son'
do i=0,10
write(*,*) A(i)
end do

end program

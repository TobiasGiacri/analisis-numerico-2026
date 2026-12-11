Program factorial
integer fact,i,n

fact=1
write(*,*)'Ingrese numero natural'
read(*,*)n
do i=1,n
  fact=fact*i
end do
write(*,*)'El factorial de',n,'es:', fact
end program 

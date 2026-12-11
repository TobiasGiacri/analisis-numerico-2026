program seis
implicit none

integer n,res

write(*,*) 'Ingrese un número N'
read(*,*) n
res=n

do while (n>1)
  res=res*(n-1)
  n=(n-1)
end do

write(*,*) 'El factorial es',res

End

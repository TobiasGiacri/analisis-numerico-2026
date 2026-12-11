program cinco
implicit none
real(8) numero,aux
integer signo,i,mantisa_dec

write(*,*) 'Ingrese numero'
read(*,*) numero
   
signo=(numero/abs(numero))
write(*,*) signo
   aux=abs(numero)
   i=1
   do while (aux<1)
      aux=aux*2
      i=i+1
      write(*,*) aux
   end do
   mantisa_dec=floor(aux)!(1-aux)*10
write(*,*) mantisa_dec

End program cinco

program cinco
implicit none
real(8) numero
integer e(8),i,aux,ex,signo,m(22)

!///////////ANOTAR EL SIGNO/////////////////////////////////////
write(*,*) 'Ingrese signo'
read(*,*) signo
if (signo == 1) then
   signo=-1
end if

if (signo == 0) then
   signo=1
end if
!//////////////ANOTAR EL EXPONENTE/////////////////////////////
write(*,*) 'Ingrese exponente'
read(*,*)  e(1),e(2),e(3),e(4),e(5),e(6),e(7),e(8)
numero=0
do i=1,8
   numero=numero+(e(i))*(2**i)
end do
write(*,*) numero
ex=int(numero)-127
write(*,*) ex
!///////////////ANOTAR MANTISA//////////////////////////////////
m=0
write(*,*) 'Ingrese mantisa, un entero mayor a 1 para finalizar'

i=21
aux=0
do while ((aux<2).and.(i>=0))
   read (*,*) m(i)
   aux=int(m(i))
   i=i-1
end do
m(i+1)=0

numero=0
aux=22-ex
if (m(21)==0) then !ESTA PARTE ES PARA LOS NUMEROS MENORES A 0, ANDA MAL
  m(22)=0
  do i=1,22
   numero=numero+(m(22-i))*(2**(-i))
  end do
  numero=numero*10
end if
  
if (m(21)==1) then !ESTA PARTE ES PARA LOS NUMEROS MAYORES A 1, ANDA BIEN
  m(22)=1
  do i=0,22
   numero=numero+(m(i))*(2**(i-aux))
  end do

end if  
write(*,*) 'mantisa'
write(*,*) numero

!//////////////////ESCRIBIR RESULTADO////////////////////////
write(*,*) 'el numero en decimal es: '
write(*,*) (signo*numero) 

End program cinco
!TERMINAR DE HACER

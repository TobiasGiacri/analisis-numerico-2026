Program nueve
implicit none !fuerza a que declares todas las variables de manera explicita
real(8) x
integer i

open(unit=2,file='valores.dat',status='replace')
read(*,*)i,x !el segundo asterisco es para q fortran determine q tipo de dato es
write(2,'(i3,f8.3,3f10.5)') i,x,sin(x),cos(x),tan(x)
!3f10.5 el 3 del inicio es q son 3 con ese formato
close(2,status='keep')
end program

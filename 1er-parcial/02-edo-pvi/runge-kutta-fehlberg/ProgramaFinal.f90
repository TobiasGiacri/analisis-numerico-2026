module edo
!▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼
integer,parameter :: cant_ec=1
!▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
real(8),parameter :: e=2.71828182845904523536
contains

function vp(v)
real(8),dimension(0:cant_ec) :: vp, v
!▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼
vp(0)=1.0
vp(1)=(1/v(0))*(v(1)**2 + v(1))
!▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
end function

end module

program ProgramaFinal

use edo
implicit none

!▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼
real(8),dimension(0:cant_ec),parameter :: vi=(/1.,-2./)
!▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
integer,parameter :: largo=20
integer opcion
  ! #### menu ####
opcion=-1
do while (opcion.ne.0)

 call system ("clear")
 write(*,'(A22)') "Seleccione una opcion:"
 write(*,'(A25)') "1) Metodo de euler simple"
 write(*,'(A29)') "2) Metodo de euler modificado"
 write(*,'(A36)') "3) Metodo de runge-kutta (4to orden)"
 write(*,'(A33)') "4) Metodo de runge-kutta-fehlberg"  
 write(*,'(A36)') "5) Comparar con la funcion analitica"
 write(*,'(A10)') "6) Plotear"
 write(*,'(A8)') "0) Salir"
 
 read (*,'(I2)') opcion
 call system ("clear")
 
 select case (opcion)
  case(1)
    write(*,'(A16)') "- euler simple -"
    call ciclo(eulersimple,vi)
  case(2)
    write(*,'(A20)') "- euler modificado -"
    call ciclo(eulermodificado,vi)
  case(3)
    write(*,'(A27)') "- runge-kutta (4to orden) -"
    call ciclo(rungekutta4,vi)
  case(4)
    write(*,'(A24)') "- runge-kutta-fehlberg -"
    call rungekuttafehlberg(vi)
  case(5)
    call ciclo(funcion_analitica,vi)
  case(6)
    call system("gnuplot -persist 'script.p'")
  case(0)
  case default
    write(*,'(A16)') "Opcion no valida"
        
 end select
end do

contains
! ························································· !
!                          metodos                          !
! ························································· !
subroutine ciclo(metodo,vi)

external metodo
real(8),dimension(0:cant_ec),intent(IN) :: vi
real(8),dimension(0:cant_ec) :: v,vaux1,vaux2,error
real(8) h,b,tolerancia,maxerror
integer estrat
character(len=largo) :: nomb

! #### especificaciones ####
write(*,'(A11)',advance='NO') "Ingrese h: "
read (*,*) h
write(*,'(A26)',advance='NO') "Usar estrategia 1? (1/0): "
read (*,*) estrat
if (estrat.eq.1) then
  write(*,'(A23)',advance='NO') "Ingrese la tolerancia: "
  read (*,*) tolerancia
end if
write(*,'(A27)',advance='NO') "Ingrese el limite derecho: "
read (*,*) b
write(*,'(A28)',advance='NO') "Ingrese nombre del archivo: "
read (*,*) nomb

! #### comienzo ####
v=vi
open(1,file=nomb,action='write',status='replace')
write (1,'(2F15.6)') vi

do while (v(0)<b)
! # con correcion de h #
 if (estrat.eq.1) then 
  !comienzo de la evaluacion
  vaux1=v
  vaux2=v
  call metodo(vaux1,h)
  call metodo(vaux2,h/2)
  call metodo(vaux2,h/2)
  error=abs(vaux1-vaux2)
  maxerror=maxval(error)
  if (maxerror>tolerancia) then
    h=h/2.0
  else
    v=vaux1
    write (1,'(2F15.6)') v
  end if
! #### sin correcion de h ####
 else
  call metodo(v,h)
  write (1,'(2F15.6)') v
 end if

end do
close(1,status='keep')

end subroutine
!@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
subroutine eulersimple(v,h)

real(8),dimension(0:cant_ec),intent(INOUT) :: v
real(8),intent(IN) :: h

v=v+h*vp(v)

end subroutine
!@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
subroutine eulermodificado(v,h)

real(8),dimension(0:cant_ec),intent(INOUT) :: v
real(8),intent(IN) :: h
real(8),dimension(0:cant_ec) :: aux

aux=v
call eulersimple(aux,h)
v=v+h*(vp(v)+vp(aux))/2.0

end subroutine
!@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
subroutine rungekutta4(v,h)

real(8),dimension(0:cant_ec),intent(INOUT) :: v
real(8),intent(IN) :: h
real(8),dimension(0:cant_ec) :: k1,k2,k3,k4

k1=h*vp(v)
k2=h*vp(v+k1/2.0)
k3=h*vp(v+k2/2.0)
k4=h*vp(v+k3)
v=v+(k1+2*k2+2*k3+k4)/6.0

end subroutine
!@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
!es una subrutina a parte ya que también devuelve el error e
subroutine rungekuttafehlberg(vi)

real(8),dimension(0:cant_ec),intent(IN) :: vi
real(8) h,b,maxerror,tolerancia,a
real(8),dimension(0:cant_ec) :: v,k1,k2,k3,k4,k5,k6,e
integer estrat
character(len=largo) :: nomb

! #### especificaciones ####
write(*,'(A11)',advance='NO') "Ingrese h: "
read (*,*) h
write(*,'(A28)',advance='NO') "¿Usar estrategia 2? (1/0): "
read (*,*) estrat
if (estrat.eq.1) then
  write(*,'(A23)',advance='NO') "Ingrese la tolerancia: "
  read (*,*) tolerancia
end if
write(*,'(A28)',advance='NO') "Ingrese el límite derecho: "
read (*,*) b
write(*,'(A28)',advance='NO') "Ingrese nombre del archivo: "
read (*,*) nomb
! #### comienzo ####
v=vi
e=0
open(1,file=nomb,action='write',status='replace')
write (1,'(2F15.6)') vi
do while(v(0)<b)
 k1=h*vp(v)
 k2=h*vp(v+k1/4.0)
 k3=h*vp(v+(3*k1+9*k2)/32.0)
 k4=h*vp(v+(1932*k1-7200*k2+7296*k3)/2197.0)
 k5=h*vp(v+439*k1/216.0-8*k2+3680*k3/513.0-845*k4/4104.0)
 k6=h*vp(v-8*k1/27.0+2*k2-3544*k3/2565.0-1859*k4/4104.0-11*k5/40.0)
 e=k1/360.0-128*k3/4275.0-2197*k4/75240.0+k5/50.0+2*k6/55.0
 maxerror=maxval(abs(e)) 
 v=v+25*k1/216.0+1408*k3/2565.0+2197*k4/4104.0-k5/5.0
 write (1,'(2F15.6)') v
 ! #### con correcion de h ####
 if (estrat.eq.1) then
   if (maxerror>tolerancia) then
     a=0.22
   else
     a=0.2
   end if
 h=h*abs(tolerancia/maxerror)**a
 end if
end do
close(1,status='keep')

end subroutine
!@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
subroutine funcion_analitica(v,h)

real(8),dimension(0:cant_ec) :: v
real(8),intent(in) :: h

v(0)=v(0)+h
v(1)=5.*exp(-20.*v(0))+(7.*(exp(-0.5*v(0))-exp(-20.*v(0))))/19.5

end subroutine

end program 

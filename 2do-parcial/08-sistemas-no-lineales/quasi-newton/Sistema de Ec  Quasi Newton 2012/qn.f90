PROGRAM QuasiNewton

  IMPLICIT NONE

! DECLARACION DE VARIABLES
INTEGER (4), parameter :: orden =2 !!!!!!!!!!CANTIDAD DE ECUACIONES!!!

integer(4) i, opc
real(8) cota!,a,b
real(8), dimension(orden) :: x

! SECCION EJECUTABLE
print *,'Indique como desea controlar el error'
print *,'-1- Nro de Iteraciones'
print *,'-2- Cota para // F(X) //M'
print *,'-3- Cota para //Xi+1 - Xi//'
read *,opc
IF ((opc == 2).or. (opc ==3)) THEN
   print *,'Ingrese cota máxima de error'
   read *,cota
End IF
print *, '________________________________________________________'
print *,
!print *,'Ingrese los limites del intervalo a,b'
!read *,a,b
print *,'Escriba una estimacion de la solución'
Do i=1, orden
    Write (*,*) "X(",i,")"
    Read *, x(i)
end do
call QN (x,orden,cota)


CONTAINS

! SUBRUTINAS Y FUNCIONES INTERNAS
FUNCTION func(x,orden)
integer (4) orden
real (8), dimension(orden) :: x,func
 
 func(1) = exp(X(1)) - X(2)
 func(2) = X(1)*X(2) -exp(X(1))
! !func(3) =
! !func(4) = 
! !func(5) =
 
END FUNCTION func



FUNCTION derivada(x,orden)
integer (4) orden
real (8), dimension(orden) :: x,derivada
 
 derivada (1)=exp(X(1))                              !con respecto a X(1)
 derivada (2)=x(1)                                   !con respecto a X(2)
! !derivada (3)=                                    !con respecto a X(3)
! !derivada (4)=                                    !con respecto a X(4)
! !derivada (5)=                                    !con respecto a X(5)
 
END FUNCTION derivada



Subroutine QN (x,orden,cota)
  real (8) cota, e
  integer(4) maxiter,iter,orden,r
  real (8), dimension(orden) :: x,s
    
  print *,'Ingrese número máximo de iteraciones'
  read *,maxiter
  OPEN (2,FILE='quasiniu.dat',STATUS='REPLACE')
  
  iter=0
  Do i=1,orden
     write(2,'(F25.10)', advance = 'no') x(i)
  end do
  write(2,*)
  
  select case (opc)
  case (1)
     cota = 5.
     e =100.
   do while ((iter < maxiter) .and. (e > cota))
     s=x-(func(x,orden)/derivada(x,orden))
     
     Do i=1,orden
        write(2,'(F25.10)', advance = 'no') s(i)
      end do
     write (2,*)
     x=s
     iter=iter+1
   end do
  case (2)
     e = normavec (func(x, orden), orden)
     
     do while ((iter < maxiter) .and. (e > cota))
       s=x-(func(x,orden)/derivada(x,orden))
       e = normavec (func(s, orden), orden)
       write(2,*) "Error:", e
       print*,
       Do i=1,orden
         write(2,'(F25.10)', advance = 'no') s(i)
       end do
       write (2,*)
       x=s
       iter=iter+1
     end do
  case (3)
     e = 2* cota
          
     do while ((iter < maxiter) .and. (e > cota))
       s=x-(func(x,orden)/derivada(x,orden))
       e = normavec ( x- s, orden)
       write(2,*) "Error:", e
       print*,
       Do i=1,orden
         write(2,'(F25.10)', advance = 'no') s(i)
       end do
       write (2,*)
       x=s
       iter=iter+1
     end do
  end select

 
 
CLOSE(2,STATUS='KEEP')

call system ("clear")
print *,'La raíz más aproximada es '
Do r=1,orden
  Write (*,*) "X(",r,")",X(r)
end do
print *,
print *, 'El número de iteraciones es ', iter
print *,
print *,
print *,
print *, 'VER ITERACIONES EN EL ARCHIVO!!!!!!!!'
END SUBROUTINE QN

FUNCTION normavec(V,cantec)
 
 integer(4) cantec,i
 real(8) maxi,normavec
 real(8), DIMENSION(cantec) :: V
 
 maxi=-1
 Do i=1,cantec 
   If (abs(V(i)).gt.maxi) then
     maxi=abs(V(i))
   end if
 end do
 normavec=maxi
 
END FUNCTION normavec

END PROGRAM


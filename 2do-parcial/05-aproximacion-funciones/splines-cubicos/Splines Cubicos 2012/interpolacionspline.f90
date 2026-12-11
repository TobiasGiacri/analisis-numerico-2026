PROGRAM SplinesCubicos

  IMPLICIT NONE


! Ingrese aquí el nro de puntos dato!!!!!!!!!!!!!!!!!!!!!!!!!!
integer, parameter:: np = 7
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
integer  n, i, yyy,cant,s
real (8) xp, yp!, xor, yor, hor
real (8), dimension (0: np-1) :: x, a
real (8), dimension (0: np-2) :: h
real(8), allocatable, dimension (:) :: b,c,d
real(8), allocatable, dimension (:,:) :: P
logical ans, noenc

ans=.true.

do while (ans)
  call system ("clear")
  write (*,*) ' Ingrese 0 si quiere encontrar los coeficientes de polinomios de Spline'
  write (*,*) ' Ingrese 1 si quiere plotear (previamente debera obtener los coeficientes)'
  write (*,*) ' Ingrese 2 si quiere encontrar el valor de la funcion aproximada en un punto'
  read (*,*) yyy

select case (yyy)

  case (0)
  call system ("clear")
  n=np-1

  !do i=0,n
  !write (*,*) ' Ingrese el punto ',i
  !read (*,*) x(i), a(i) !x es abscisas y a es ordenadas
  !Ingreso de datos 
  X(0)=0
  a(0)=6.67
  X(1)=6
  a(1)=17.33
  X(2)=10
  a(2)=42.67
  X(3)=13
  a(3)=37.33
  X(4)=17
  a(4)=30.10
  X(5)=20
  a(5)=29.31
  X(6)=28
  a(6)=28.74
!  X(7)=210
!  a(7)=0.325 
!  X(8)=240
!  a(8)=0.225
!  X(9)=270
!  a(9)=0.154
!!!!!!!!!!Si tengo la funcion original puedo comparar con la aprox!!!!! 
 ! open (4, file='original.dat', status='replace')
 ! hor = (X(n)- X(0)) / (10*n)
 ! do I=1, 10*n
 !  xor = xor+ hor
 !   yor = xor**3 -8
 !  write (4,'(2F15.6)') xor, yor
 ! end do
 ! close (4, status= 'keep')
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! 

  open (2, file='interp.dat', status='replace')
   write (2,'(2F15.6)') x(0), a(0)
   do i=1,n
     h(i-1)=x(i)-x(i-1)
     write (*,'(A2,I2,A4,F10.6)') 'h(',i-1,') = ',h(i-1)
     write (2,'(2F15.6)') x(i), a(i)
   end do
  close (2, status='keep')


  call splineCubico(a, b, c, d, h)

  open (3, file='coefi.dat', status='replace')
  write (3,*) ' Polinomio Sj(x)=Aj+Bj*(X-Xj)+Cj*(X-Xj)**2+Dj*(X-Xj)**3'
   do i=0,n-1
     write (3,*) ' El polinomio correspondiente a h',i,'es:'
     write (3,'(F10.6,A1,F10.6,A4,F10.6,A2,F10.6,A5,F10.6)',advance='no')  a(i),'+',b(i),'*(X-',x(i),')+',c(i),'*((X-',x(i)
     write (3,'(A6,F10.6,A5,F10.6,A5)')')**2)+',d(i),'*((X-',x(i),')**3)'
   end do
  close (3, status='keep')

   do i=0,n-1
     write (*,*) ' El polinomio correspondiente a h',i,'es:'
     write (*,'(F10.6,A1,F10.6,A4,F10.6,A2,F10.6,A5,F10.6)',advance='no')  a(i),'+',b(i),'*(X-',x(i),')+',c(i),'*((X-',x(i)
     write (*,'(A6,F10.6,A5,F10.6,A5)')')**2)+',d(i),'*((X-',x(i),')**3)'
   end do


 case (1)
  !creo la matriz P con los coeficientes
  !n es la cantidad de puntos menos 1, =>la cantidad de polinomios es n
  !entonces si voy a empezar de cero le resto 1
  cant=n-1
  allocate(P(0:cant,4))
  do i=0,cant
    P(i,1)=a(i)
    P(i,2)=b(i)
    P(i,3)=c(i)
    P(i,4)=d(i)
  end do
  call graficaspline(P,cant,x)
  
 case (2) 
  write (*,*) ' Ingrese el valor de X'
  read (*, *), xp
  
  i = 0
  noenc = .true.
  do while (noenc .and. (i <= n))
     If (xp >= x(i)) THEN
       i= i+1
     else 
       noenc =.false.
     End If
  end do 
  
  IF ((i == 0) .or. (i== n+1)) THEN
     write (*, *) "El punto no esta en el intervalo de aproximacion"
  ELSE
yp=P(i-1,1)+(P(i-1,2))*(xp-X(i-1))+(P(i-1,3))*((xp-X(i-1))**2)+(P(i-1,4))*((xp-X(i-1))**3)
     write (*,*) "f( ", xp, " ) = ", yp
  End IF
  
end select

 write (*,*)
 write (*,*) ' Presione una tecla para continuar'
 read (*,*)
 call system ("clear")
 write (*,*) ' Si desea volver al menu presione 1'
 write (*,*) ' Presione otra tecla para terminar'
 read (*,*) S
 if (S==1) then
  ans=.true.
 else
  ans=.false.
 end if 
end do


Contains

!forma de polinomio de spline cubico
!
!Sj(x)=Aj+Bj*(X-Xj)+Cj*(X-Xj)**2+Dj*(X-Xj)**3
!
!La a tiene 1 mas que los demas porque son los "Y" de los puntos 
!y su dimension es el numero de puntos y los poli son d dim num de ptos-1. 
!La h es la separacion cada 2 puntos o sea es num puntos-1

!Entra A y H, sale A,B,C,D!!! y hay que construir los polinomios

SUBROUTINE splineCubico(a, b, c, d, h)
REAL(8) a(0:), h(0:)
REAL(8), ALLOCATABLE :: b(:), c(:), d(:), uD(:), dD(:), lD(:)
INTEGER n, i, info
 n = SIZE(a)-1
 ALLOCATE(b(0:n), c(0:n), d(0:n))
 ALLOCATE(uD(0:n-1), dD(0:n), lD(0:n-1))
 uD(0) = 0
 dD(0) = 1
 lD(0) = h(0)
 c(0) = 0
 DO i=1, n-1
  uD(i) = h(i)
  dD(i) = 2*(h(i-1)+h(i))
  lD(i) = h(i)
  c(i) = 3*((a(i+1)-a(i))/h(i) - (a(i)-a(i-1))/h(i-1))
 END DO
 dD(n) = 1
 lD(n-1) = 0
 c(n) = 0
 CALL DGTSV( n, 1, lD, dD, uD, c, n, INFO )
 DO i=0, n-1
  b(i) = (a(i+1)-a(i))/h(i) - h(i)*(2*c(i)+c(i+1))/3
  d(i) = (c(i+1)-c(i))/(3*h(i))
 ENDDO
 DEALLOCATE(uD, dD, lD)
END SUBROUTINE



subroutine graficaspline(P,cant,Xo)
  integer cant, i, j
  real(8) P(0:cant,4), h,Xo(0:cant), x,y

 open (2,file='poli.dat',status='replace')

  do i=0,cant
    h=abs(Xo(i)-Xo(i+1))/10 !Paso entre los valores de cada polinomio
    !tomo 10 valores de cada polinomio...
   do j=0,9
     x=Xo(i)+j*h
     y=P(i,1)+(P(i,2))*(x-Xo(i))+(P(i,3))*((x-Xo(i))**2)+(P(i,4))*((x-Xo(i))**3)
     write (2,'(2F15.6)') x,y
   end do
  end do
     x=Xo(cant)+10*h
     y=P(cant,1)+(P(cant,2))*(x-Xo(cant))+(P(cant,3))*((x-Xo(cant))**2)+(P(cant,4))*((x-Xo(cant))**3)
  write (2, '(2F15.6)')  x, y
  
 close(2,status='keep')

 call system ("gnuplot -persist 'script3_original.p'")

end subroutine

END PROGRAM


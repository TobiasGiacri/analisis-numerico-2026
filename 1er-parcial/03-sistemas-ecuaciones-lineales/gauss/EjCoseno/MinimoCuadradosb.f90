
PROGRAM Cuad_Min
IMPLICIT NONE
integer n,k,i
real(8), allocatable :: x(:),y(:),m(:,:),a(:),e(:)
real(8) var,rms, error

n=4                               !Grado de polinomio aproximante
k=6                               !Cantidad de puntos

allocate(x(k),y(k),m(n+1,n+2),a(n+1),e(k)) 

call ingreso_datos(k,x,y)
call sistema_lineal(k,n,x,y,m)
call gauss(m,a,n+1)
call grafica(n,k,x,a)
call errores(n,k,x,y,a,e)

write(*,*) 'Polinomio aproximante:'
write(*,*)
write(*,*) 'P(x)=a0 + a1 x + a2 x^2 + ... + an x^n'
write(*,*)
do i=1, n+1
   write(*,'(A2,I1,A2)',advance='no') 'a(',i-1,')='
   write(*,*) a(i)
end do

var=sum(e**2)/(k-n-1)
rms=sqrt(sum(e**2)/k)

write(*,*)
write(*,*) 'La varianza al cuadrado es', var
write(*,*) 
write(*,*) 'El error cuadratico medio (RMS) es', rms
WRITE(*,*)'la funcion en el punto ingresado es ' 
write(*,'(F20.6)') calculopunto(a)

error = ABS( COS(4.5)*LOG(10*4.5) - calculopunto(a) )
WRITE(*,*)'El error exacto en el punto es de '  
write(*,'(F20.6)') error


CONTAINS

subroutine ingreso_datos(k,x,y)

integer i,k
real(8) x(k),y(k)

open(unit=2,file='puntos.dat',status='old')

write(*,*) 'Ingresando datos desde el archivo puntos.dat'
write(*,*)

do i=1, k
   read(2,*) x(i),y(i)
end do

close(unit=2)

end subroutine

subroutine sistema_lineal(k,n,x,y,m) 

integer k,n,i,j
real(8) x(k),y(k),m(n+1,n+2)

m(1,1)=k
do j=2, n+1
   m(1,j)=sum(x**(j-1))
end do

do i=2, n+1
   do j=1, n+1   
      m(i,j)=sum(x**(i+j-2))
   end do
end do

do i=1, n+1
   m(i,n+2)=sum(y*x**(i-1))
end do

end subroutine

subroutine gauss(m,x,n)   ! algoritmo Gauss

integer i,k,n
real(8) m(n,n+1), x(n)

  do i=1,n
    if (m(i,i).ne.0) then
       m(i,:)=m(i,:)/m(i,i)
      if (i.ne.n) then
       do K=i+1,n
         m(k,:)=m(k,:)-m(k,i)*m(i,:)
       end do
      end if
     end if
  end do
call regreg(m,x,n)

end subroutine

subroutine regreg(m,x,n) 

integer i,k,n
real(8) m(n,n+1), x(n), s

x(n)=m(n,n+1)/m(n,n)
i=n-1
do while (i>=1)
 s=0
 do k=i+1,n
  s=m(i,k)*x(k)+s
 end do
 x(i)=(m(i,n+1)-s)/m(i,i) 
 i=i-1
end do  

end subroutine

subroutine grafica(n,k,x,a)

integer n,i,k
real(8) x(k),a(n+1),xx,dx,p, cos_x
open(unit=3,file='polinomio.dat',status='unknown')
open(unit=4,file='funcion_original.dat',status='replace')

!incorporo mas valores para que se note la aproximacion del polinomio
xx=minval(x)-1
dx=0.01                                !Paso para graficar

do while (xx<=maxval(x)+1)
   p=0
   do  i=1, n+1
       p=a(i)*(xx**(i-1)) + p
   end do
   cos_x = cos(xx)*Log(10*xx)
   write(3,'(2F20.10)',advance='no') xx,p
   write(4,'(2F20.10)',advance='no') xx,cos_x
   write(3,*)
   write(4,*)
   xx=xx + dx
end do
close(unit=3)
close(unit=4)
call system ("gnuplot -persist grafica_pol.p ")

end subroutine

subroutine errores(n,k,x,y,a,e)

integer n,k,i,j
real(8) x(k),y(k),a(n+1),e(k),p

do j=1, k
   p=0
   do  i=1, n+1
      p=a(i)*(x(j)**(i-1)) + p
   end do
   e(j)=y(j)-p
end do

end subroutine

FUNCTION calculopunto(a)
REAL(8) calculopunto, suma
REAL(8), PARAMETER:: punto=4.5         !ingreso el punto donde deseo evaluar la funcion
REAL(8) a(n+1)
INTEGER i
suma=a(1)
DO i=2, n+1 
    suma=suma+ a(i)*(punto**(i-1))
END DO
calculopunto=suma
END FUNCTION 

END PROGRAM


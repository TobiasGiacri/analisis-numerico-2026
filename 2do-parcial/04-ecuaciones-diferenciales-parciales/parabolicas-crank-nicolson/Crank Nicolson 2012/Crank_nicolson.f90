PROGRAM CN

!!!!!!!!!!!!!!Modificar condiciones de contorno e iniciales!!!!!!!!!!!!!

!d2u/dx2=(c.p/k)du/dt

  IMPLICIT NONE

! DECLARACION DE VARIABLES

integer(4) orden,tmax,k,c,op,j,i,conjsol
real(8) largo,deltax,deltat,Cp,cond,r,p,orden1
real(8), ALLOCATABLE :: M(:,:),A(:,:)
real(8), ALLOCATABLE :: L(:),D(:),U(:),B(:),X(:),vecsol(:)

print *,'Ingrese el largo del objeto'
read *,largo

print *,'Ingrese el deltax'
read *,deltax
orden1=largo/deltax 
orden1=orden1+0.5
orden=int(orden1)
print*,'La cantidad de divisiones es: ',orden
print *,'Ingrese Cp'
read *,Cp
print*,'Ingrese la densidad'
read*,p
print *,'Ingrese la conductividad'
read *,cond
print *,'Ingrese la opcion segun el dato que conozca'
print*,'1- Radio'
print*,'2-Delta t'
read*,op

select case (op)
  case(1)
  print*,'Ingrese el radio'
  read*,r
  deltat=(r*Cp*p*(deltax**2.))/cond
  case(2)
  print*,'Ingrese el delta t'
  read*,deltat
  r=(deltat*cond)/(Cp*p*(deltax**2.))
end select
print *,'El delta t resulta'
print *,deltat
print *,'El radio resulta'
print *,r

print *,'Ingrese numero maximo de iteraciones temporales'
read *,tmax  !tmax es el número de iteraciones en el tiempo

ALLOCATE(M(0:tmax,0:orden))
ALLOCATE(A(orden-1,orden-1))   
ALLOCATE(L(orden-1),B(orden-1),vecsol(orden-1),U(orden-1),X(orden-1))
ALLOCATE(D(orden))
A(:,:)=0


do i=1,orden-1
  do j=1,orden-1
    if (j==i) then
    A(i,j)=2.+2.*r
    else if ((j==i+1).or.(j==i-1)) then
    A(i,j)=-r
    end if
  enddo
enddo

M=matriz(orden,tmax,deltax,largo)

OPEN(2,FILE='Crank_Nicolson.dat',STATUS='REPLACE')

!call escrmatriz(tmax+1,orden+1,M)

Do k=1,tmax
  B=vectorB(M,orden,tmax,k,r)
  conjsol=1
  call thomas(A,orden-1,conjsol,B,vecsol)
  Do c=1,orden-1
    M(k,c)=vecsol(c)
  end do

end do
call escrmatriz(tmax+1,orden+1,M,deltat)
CLOSE(2,STATUS='KEEP')   
print*,'LA SOLUCION ESTA EN EL ARCHIVO'
! SECCION EJECUTABLE

CONTAINS

FUNCTION matriz(orden,tmax,deltax,largo) !Armo la matriz con  las condiciones iniciales y condiciones de contorno

 integer(4) i,orden,tmax,j
 real(8), DIMENSION(0:tmax,0:orden) :: M, matriz
 real(8) x,deltax,largo
 
M(:,:)=0
 Do j=0,orden      !CONDICIONES INICIALES
 If ((x.ge.0).and.(x.le.largo)) then
  M(0,j)=2.0 
  end if
  x=x+deltax
 enddo
  Do i=0,tmax !CONDICIONES DE CONTORNO
   M(i,0)=0.
   M(i,orden)=10.
 end do
 x=0
!M(0,0)=0.
!M(0,orden)=10.
 matriz=M
 
 END FUNCTION matriz
 
 FUNCTION vectorB(M,orden,tmax,t,r1)
 
 integer(4) j,orden,t,tmax
 real(8) r1
 real(8), DIMENSION(0:tmax,0:orden) :: M
 real(8), DIMENSION(orden-1) :: vectorB,B
 
   Do j=2,orden-2
     B(j)=r1*M(t-1,j-1)+(2-2*r1)*M(t-1,j)+r1*M(t-1,j+1)
   end do
     B(1)=r1*M(t,0)+r1*M(t-1,0)+(2-2*r1)*M(t-1,1)+r1*M(t-1,2)
     B(orden-1)=r1*M(t-1,orden-2)+r1*M(t-1,orden)+(2-2*r1)*M(t-1,orden-1)+r1*M(t,orden)
   vectorB=B
 
 END FUNCTION vectorB    
 
 SUBROUTINE Thomas(A,orden,conjsol,B,vecsol)

 integer(4) orden,i,j,conjsol
 real(8), DIMENSION (orden) :: D
real(8), DIMENSION (orden-1) :: L,U
 real(8), DIMENSION (orden,conjsol) :: B,vecsol
 real(8), DIMENSION (orden,orden+conjsol) :: A
  
 Do i=1,orden
   D(i)=A(i,i)
 end do
 !print *,'los elementos de la diagonal son',D
 Do i=2,orden
   L(i-1)=A(i,i-1)
 end do  
 !print *,'elvector L es ',L
 Do i=1,orden-1
   U(i)=A(i,i+1)
 end do 
 !print *,'el vector  U es ',U
 Do i=1,orden-1
   If (d(i).ne.0) then
     u(i)=u(i)/d(i)
     B(i,:)=B(i,:)/d(i)
     d(i)=1
     d(i+1)=d(i+1)-l(i)*u(i)
     do j=1,conjsol
     B(i+1,j)=B(i+1,j)-l(i)*B(i,j)
     enddo
     l(i)=0
   end if  
 end do
 Do j=1,conjsol
   vecsol(orden,j)=B(orden,j)/D(orden)
   i=orden-1
   Do While (i.ge.1)
     vecsol(i,j)=B(i,j)-U(i)*vecsol(i+1,j)
     i=i-1
   end do
 end do
 end subroutine thomas    

subroutine escrmatriz(filas,columnas,mat,deltat)
integer(4) i, j, filas, columnas
real(8), dimension(filas,columnas) :: mat
real(8) t,deltat

t=0
Do i=1,filas
   write(2, '(f20.10)', advance='no')t
 Do j=1,columnas
  write(2, '(f20.10)', advance='no')mat(i,j)
 end do
  write(2,*)
  t=t+deltat
end do 

end subroutine escrmatriz
END PROGRAM

!PARABOLICAS: dU/dt-cond/(Cp*p)*d²U/dx²=0
!Crank-Nicolson: dU/dt=/U(i,j+1)-U(i,j))deltaT y d²U/dx²=1/2*(U(i+1,j)-2*U(i,j)+U(i-1,j)+U(i+1,j+1)-2*U(i,j+1)+U(i-1,j+1))/deltaX²
!Reemplazo y r/2*(U(i+1,j)-2*U(i,j)+U(i-1,j)+U(i+1,j+1)-2*U(i,j+1)+U(i-1,j+1))=U(i,j+1)-U(i,j)
!Si r=1   -U(i-1,j+1)+4U(i,j+1)-U(i+1,j+1)=U(i-1,j)+U(i+1,j)

PROGRAM CN
IMPLICIT NONE

integer(4) orden,k,c,op,j,i,conjsol
real(8) deltat,r,orden1
real(8),ALLOCATABLE :: M(:,:),A(:,:)
real(8),ALLOCATABLE :: L(:),D(:),U(:),B(:),X(:),vecsol(:)
REAL(8),PARAMETER :: largo=1.0   !LARGO DE LA BARRA
REAL(8),PARAMETER :: deltax=0.125  !DELTA X (CANTIDAD INTERVALOS ENTERO)
REAL(8),PARAMETER :: pi=3.14159265358979   !NUMERO PI
REAL(8),PARAMETER :: Cp=0.25        !CALOR ESPECIFICO kJ/kgK
REAL(8),PARAMETER :: p=0.125       !DENSIDAD kg/m3
REAL(8),PARAMETER :: cond=0.03125    !CONDUCTIVIDAD TERMINA w/mK 
INTEGER,PARAMETER :: tmax=14  !CANTIDAD DE ITERACIONES TEMPORALES

!Difusividad=cond/(Cp*p)

orden1=largo/deltax 
orden1=orden1+0.5
orden=int(orden1)
WRITE(*,*)'La cantidad de divisiones es: ',orden

WRITE(*,*)'INGRESE 1 SI CONOCE EL RADIO, 2 SI CONOCE EL DELTAT'
READ(*,*)op

SELECT CASE(op)
    CASE(1)
        r=1.0                                             !RADIO
        deltat=(r*Cp*p*(deltax**2.))/cond
        WRITE(*,*)'El delta t es ',deltat
    case(2)
        deltat=0.01                                        !DELTA T
        r=(deltat*cond)/(Cp*p*(deltax**2.))
        WRITE(*,*)'El radio es ',r
END SELECT

ALLOCATE(M(0:tmax,0:orden))
ALLOCATE(A(orden-1,orden-1))   
ALLOCATE(L(orden-1),B(orden-1),vecsol(orden-1),U(orden-1),X(orden-1))
ALLOCATE(D(orden))
A(:,:)=0

DO i=1,orden-1
    DO j=1,orden-1
        IF (j==i) THEN
            A(i,j)=2.+2.*r
        ELSE IF ((j==i+1).or.(j==i-1)) THEN
            A(i,j)=-r
        END IF
    END DO
END DO

M=matriz(orden,tmax)

OPEN(2,FILE='Crank_Nicolson.dat',STATUS='REPLACE')

DO k=1,tmax
    B=vectorB(M,orden,tmax,k,r)
    conjsol=1
    CALL thomas(A,orden-1,conjsol,B,vecsol)
    DO c=1,orden-1
        M(k,c)=vecsol(c)
    END DO
END DO
CALL escrmatriz(tmax+1,orden+1,M,deltat)
CLOSE(2,STATUS='KEEP')   
print*,'LA SOLUCION ESTA EN EL ARCHIVO'

CONTAINS

FUNCTION matriz(orden,tmax)

 integer(4) i,orden,tmax
 real(8), DIMENSION(0:tmax,0:orden) :: M, matriz
 real(8) x

 Do i=0, orden          !CONDICIONES INICIALES
  M(0,i)=0.0                 
 end Do
 
 M(0,0)=373.0  !primero esta la variable tiempo, y despues la posicion. 
 M(0,1)=49.27+273.0
 M(0,2)=31.91+273.0
 M(0,3)=41.69+273.0
 M(0,4)=45.13+273.0
 M(0,5)=41.69+273.0
 M(0,6)=31.91+273.0
 M(0,7)=33.27+273.0
 M(0,8)=50+273.0
 
 Do i=0,tmax            !CONDICIONES DE CONTORNO
  M(i,0)=373.0  !!![KELVIN!!!]
  M(i,orden)=323.0
 end do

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

 Do i=2,orden
   L(i-1)=A(i,i-1)
 end do  

 Do i=1,orden-1
   U(i)=A(i,i+1)
 end do 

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
   write(2, '(f20.10)')t
   WRITE(*,*)
   Do j=1,columnas
        write(2, '(f20.10)')mat(i,j)
        WRITE(*,*)
   end do
   write(2,*)
   WRITE(2,*)
   t=t+deltat
end do 

end subroutine escrmatriz
END PROGRAM

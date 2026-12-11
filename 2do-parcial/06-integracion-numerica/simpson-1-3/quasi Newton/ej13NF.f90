PROGRAM ej15
IMPLICIT NONE
INTEGER, PARAMETER :: n=8 !CANTIDAD DE ECUACIONES
REAL(8) Tol
real(8),allocatable :: V(:)
INTEGER it

allocate(v(n))
!CAMBIAR ECUACIONES Y DERIVADAS

tol=0.00005
it=100

!VALORES INICIALES
v(1)=0.5
v(2)=0.022
v(3)=100000
v(4)=20000
v(5)=150000
v(6)=0.022
v(7)=0.3
v(8)=0.6

call newtonmod(v,it,tol)

CONTAINS

SUBROUTINE newtonmod(V,it,tol)
INTEGER i,it
REAL(8) DV(n), tol, e !,V(n)
real(8),allocatable :: v(:)

allocate(v(n))
it=1000
i=0
e=2*tol
DO WHILE ((e>tol).AND.(i<it))
 DV=matmul(VF(V),invdvf(V))
 V=V-DV
 e=normaMv(DV,n)
 i=i+1
 WRITE(*,'(A19,I3)')'nro de iteraciones: ',i
 WRITE(*,'(A15,3f10.5)')'las raices son ',v
 WRITE(*,'(A12,f15.10)')'el error es ',e
END DO 
END SUBROUTINE

FUNCTION dvf(V)
REAL(8) v(n), dvf(n,n)
dvf=0.
!DERIVADA DE F1 RESPECTO DE 
dvf(1,1)=v(1)*(1+306.38*v(2))
dvf(1,2)=(v(1)**2)*153.19
dvf(1,3)=0.001
dvf(1,7)=1
dvf(2,1)=v(1)*v(2)*279.38
dvf(2,2)=(v(1)**2)*139.69
dvf(2,3)=-0.001
dvf(3,4)=-0.001
dvf(3,6)=189.15*v(8)
dvf(3,8)=378.3*v(8)*v(6)
dvf(4,4)=-0.001
dvf(4,5)=0.001
dvf(5,5)=-0.001
dvf(6,1)=(-0.0349/(v(1)**2))*(17.42+19.05/v(1))**(-0.67)
dvf(6,2)=1
dvf(7,6)=1
dvf(7,8)=(-0.0447/(v(8)**2))*(24+24.39/v(8))**(-0.67)
dvf(8,1)=0.00216
dvf(8,8)=0.00132
!DERIVADA DE F2 CON RESPECTO A Y
!ETC

END FUNCTION

FUNCTION VF(V)
REAL(8) V(n),vf(n)

VF(1)=0.5*v(1)*(1+v(2)*306.38-68.6)+(v(3)/1000)-101.325+v(7)
VF(2)=(v(4)/1000)-(v(3)/1000)+81.05+68.6+0.5*(v(1)**2)*v(2)*279.38
VF(3)=101.32-(v(4)/1000)-49+0.5*(v(8)**2)*v(6)*378.3
VF(4)=(v(5)/1000)-(v(4)/1000)+78.4+0.5*0.4134*0.026*278.5
VF(5)=(-v(5)/1000)+141.85-62.72+1.74
VF(6)=v(2)-0.0055*(1+(17.4+(19.05/v(1)))**0.33)
VF(7)=v(6)-0.0055*(1+(24+(24.39/v(1)))**0.33)
VF(8)=v(1)*0.00216-0.643*0.00216-v(8)*0.00132
!VF(1) ETC ETC

END FUNCTION

FUNCTION normaMv(v,n)
INTEGER i,n
REAL(8), DIMENSION(n), INTENT(IN) :: v
REAL(8) normaMv
normaMv=abs(v(1))
DO i=2,n
 IF (abs(v(i))>normaMv) THEN
  normaMv=abs(v(i))
 END IF
END DO
END FUNCTION

FUNCTION invdvf(V)
REAL(8), ALLOCATABLE :: dvf(:,:),C(:,:),R(:,:),iden(:,:),invdvf(:,:),v(:)
INTEGER i,j

ALLOCATE(dvf(n,n),C(n,n),R(n,n),iden(n,n),invdvf(n,n),v(n))
iden=0.0
DO i=1,n !GENERA MATRIZ IDENTIDAD
 iden(i,i)=1.0
END DO 
C=inv(dvf,n)
R=iden-MATMUL(dvf,C)  
DO i=1,n
 DO j=1,n
  WRITE(*,'(F15.10)',ADVANCE='NO')C(i,j)
 END DO
 WRITE(*,*)
END DO
WRITE(*,*)
DO i=1,n
 DO j=1,n
  WRITE(*,'(F15.10)',ADVANCE='NO')R(i,j)
 END DO
 WRITE(*,*)
END DO 
end function invdvf

FUNCTION inv(dvf,n)
REAL(8), DIMENSION(n,n), INTENT(IN) :: dvf
REAL(8), DIMENSION(n,n) :: M, inv,aux
REAL(8) pivot
INTEGER k,i,n
M=dvf
aux=0.0
DO i=1,n
 aux(i,i)=1.0
END DO
DO k=1,n-1
pivot=M(k,k)
M(k,:)=M(k,:)/pivot
aux(k,:)=aux(k,:)/pivot
 DO i=k+1,n
 aux(i,:)=aux(i,:)-(aux(k,:)*M(i,k))
  M(i,:)=M(i,:)-(M(k,:)*M(i,k))  
 END DO
END DO
aux(n,:)=aux(n,:)/M(n,n)  
M(n,:)=M(n,:)/M(n,n)
DO k=1,n-1
 DO i=n-k,1,-1
  aux(i,:)=aux(i,:)-(aux(n-k+1,:)*M(i,n-k+1)) 
  M(i,:)=M(i,:)-(M(n-k+1,:)*M(i,n-k+1))
 END DO
END DO 
inv=aux
END FUNCTION
   



END PROGRAM


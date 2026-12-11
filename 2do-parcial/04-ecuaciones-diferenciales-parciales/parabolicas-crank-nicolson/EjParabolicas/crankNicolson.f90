PROGRAM CN
IMPLICIT NONE

integer(4) orden,k,c,j,i,conjsol
real(8) deltat,r,orden1
real(8),ALLOCATABLE :: M(:,:),A(:,:)
real(8),ALLOCATABLE :: L(:),D(:),U(:),B(:),X(:),vecsol(:)
REAL(8),PARAMETER :: largo=2.                       !Largo
REAL(8),PARAMETER :: deltax=0.2     !Delta X

INTEGER,PARAMETER :: tmax=50                       !Cantidad de iteraciones temporales
orden1=largo/deltax 
orden1=orden1+0.5
orden=int(orden1)
WRITE(*,*)'La cantidad de divisiones es: ',orden
deltat=1.                    !Delta t
r=0.005*deltat/(deltax**2.)
WRITE(*,*)'El radio es ',r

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
CALL escribir_datos_grafico(tmax+1, orden+1, M, deltat, deltax)
CLOSE(2,STATUS='KEEP')   
print*,'LA SOLUCION ESTA EN EL ARCHIVO'

CALL graficar()

CONTAINS
 
FUNCTION matriz(orden,tmax)

 integer(4) i,orden,tmax
 real(8), DIMENSION(0:tmax,0:orden) :: M, matriz
 real(8) x
M(:,:)=0

 x=0            
 
DO j=0,orden
    M(0,j) = 100*(sin(deltax*j)+1) 
END DO

!condiciones de borde
 Do i=0,tmax                            
   M(i,0)=15.
   M(i,orden)=60.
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
     end do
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

SUBROUTINE graficar()
    INTEGER :: ios
    OPEN(3, FILE='plot_script.p', STATUS='REPLACE', IOSTAT=ios)
    IF (ios /= 0) THEN
        PRINT *, 'Error al abrir el archivo para el script de gnuplot'
        STOP
    END IF
    WRITE(3, *) 'set title "Solución de la Ecuación de Calor"'
    WRITE(3, *) 'set xlabel "X"'
    WRITE(3, *) 'set ylabel "Tiempo"'
    WRITE(3, *) 'set zlabel "Temperatura"'
    WRITE(3, *) 'set dgrid3d'
    WRITE(3, *) 'set pm3d map'
    WRITE(3, *) 'splot "Crank_Nicolson.dat"'
    CLOSE(3)
    CALL SYSTEM("gnuplot plot_script.p")
END SUBROUTINE graficar

END PROGRAM


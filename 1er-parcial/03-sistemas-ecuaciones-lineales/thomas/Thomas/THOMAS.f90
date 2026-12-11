!########### MODIFICACION DEL PROGRAMA #################################
!	-Cambiar el orden de la matriz
!	-tolerancia
!	-Ingresar la matriz y los terminos independientes 
!#######################################################################
! Es una optimizacion/adaptacion de la eliminacion gausseana a sistema de
! ecuacuaciones lineales cuya matriz A es tridiagonal.
! La solucion se obtiene transformando la matriz en triangular superior y
! luego realizar una sistitucion regresiva
!#######################################################################
PROGRAM metodos_directos
    IMPLICIT NONE
!----DECLARACION DE VARIABLES----------------------------------------------------
INTEGER, PARAMETER :: orden=4!ORDEN DE LA MATRIZ 
INTEGER, PARAMETER :: maximoiteraciones=100
REAL(8), PARAMETER :: tolerancia=1E-04
REAL(8), DIMENSION(orden,orden) :: a
real(8), DIMENSION (orden)::b

!MATRIZ a
a(1,1)=03.00000 ;   a(1,2)=06.00000 ;  a(1,3)=-7.00000;  a(1,4)=04.00000   
a(2,1)=00.00000 ;   a(2,2)=05.00000 ;  a(2,3)=-1.00000;  a(2,4)=00.00000
a(3,1)=03.00000 ;   a(3,2)=08.00000 ;  a(3,3)=04.00000;  a(3,4)=-6.00000
a(4,1)=07.00000 ;   a(4,2)=08.00000 ;  a(4,3)=04.00000;  a(4,4)=03.00000
!TERMINOS INDEPENDIENTES
b(1)=04.00000  
b(2)=-1.00000  
b(3)=-5.00000  
b(4)=17.00000 


Call Thomas(a,b,orden)

contains
!SUBROUTINE IngresaMatrisAmpliada(a,amp,b)
!REAL(8), DIMENSION(orden,orden+1) :: amp
!REAL(8), DIMENSION(orden,orden) :: a
!REAL(8), DIMENSION(orden) :: b
!INTEGER fila,columna
!MATRIZ a
!a(1,1)=4.;   a(1,2)=1.;   a(1,3)=0.;   a(1,4)=0.;  a(1,5)=0.;   a(1,6)=0.;   a(1,7)=0.;   a(1,8)=0.;   a(1,9)=0.;   a(1,10)=0. 
!a(2,1)=1.;   a(2,2)=4.;   a(2,3)=1.;   a(2,4)=0.;  a(2,5)=0.;   a(2,6)=0.;   a(2,7)=0.;   a(2,8)=0.;   a(2,9)=0.;   a(2,10)=0.  
!a(3,1)=0.;   a(3,2)=1.;   a(3,3)=4.;   a(3,4)=1.;  a(3,5)=0.;   a(3,6)=0.;   a(3,7)=0.;   a(3,8)=0.;   a(3,9)=0.;   a(3,10)=0.
!a(4,1)=0.;   a(4,2)=0.;   a(4,3)=1.;   a(4,4)=4.;  a(4,5)=1.;   a(4,6)=0.;   a(4,7)=0.;   a(4,8)=0.;   a(4,9)=0.;   a(4,10)=0.
!a(5,1)=0.;   a(5,2)=0.;   a(5,3)=0.;   a(5,4)=1.;  a(5,5)=4.;   a(5,6)=1.;   a(5,7)=0.;   a(5,8)=0.;   a(5,9)=0.;   a(5,10)=0.
!a(6,1)=0.;   a(6,2)=0.;   a(6,3)=0.;   a(6,4)=0.;  a(6,5)=1.;   a(6,6)=4.;   a(6,7)=1.;   a(6,8)=0.;   a(6,9)=0.;   a(6,10)=0.
!a(7,1)=0.;   a(7,2)=0.;   a(7,3)=0.;   a(7,4)=0.;  a(7,5)=0.;   a(7,6)=1.;   a(7,7)=4.;   a(7,8)=1.;   a(7,9)=0.;   a(7,10)=0.
!a(8,1)=0.;   a(8,2)=0.;   a(8,3)=0.;   a(8,4)=0.;  a(8,5)=0.;   a(8,6)=0.;   a(8,7)=1.;   a(8,8)=4.;   a(8,9)=1.;   a(8,10)=0.
!a(9,1)=0.;   a(9,2)=0.;   a(9,3)=0.;   a(9,4)=0.;  a(9,5)=0.;   a(9,6)=0.;   a(9,7)=0.;   a(9,8)=1.;   a(9,9)=4.;   a(9,10)=1.
!a(10,1)=0.;  a(10,2)=0.;  a(10,3)=0.;  a(10,4)=0.; a(10,5)=0.;  a(10,6)=0.;  a(10,7)=0.;  a(10,8)=0.;  a(10,9)=1.;  a(10,10)=4.

!TERMINOS INDEPENDIENTES
!b(1)=10.  
!b(2)=20. 
!b(3)=30.  
!b(4)=10.  
!b(5)=5.  
!b(6)=5.
!b(7)=10.  
!b(8)=30.
!b(9)=20.  
!b(10)=10. 

!DO fila=1,orden
!    DO columna=1,orden
!        amp(fila,columna)=a(fila,columna)
!    END DO
!    amp(fila,orden+1)=b(fila)
!END DO
!END SUBROUTINE IngresaMatrisAmpliada


SUBROUTINE Thomas(a,b,orden)
REAL(8),DIMENSION(:,:),INTENT(IN):: a
REAL(8),DIMENSION(:),INTENT(IN):: b
REAL(8),DIMENSION(:),ALLOCATABLE:: d,u,l,bth
INTEGER orden,i
ALLOCATE(u(orden),l(orden),d(orden),bth(orden))
 bth=b
 Do i=1, orden
  d(i)=a(i,i)
 End do 
 Do i=1,orden-1
     u(i)=a(i,i+1)
 End do
 Do i=2, orden
   l(i)=a(i,i-1)
 End do 
 Do i=1, orden-1
   u(i)=u(i)/d(i)
   bth(i)=bth(i)/d(i)
   d(i)=1.0
   d(i+1)=d(i+1)-l(i+1)*u(i)
   bth(i+1)=bth(i+1)-l(i+1)*bth(i)
   l(i+1)=0.0
 End do
 bth(orden)=bth(orden)/d(orden)
 Do i=orden-1,1,-1
   bth(i)=bth(i)-u(i)*bth(i+1)/d(i)
 End do
 CALL ImprimeSolucion(bth) 
 CALL VerificarSolucion(a,bth,b)
 DEALLOCATE(u,d,l,bth)   
END SUBROUTINE Thomas


SUBROUTINE VerificarSolucion(a,x,b)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: b,x,r
INTEGER i
WRITE(*,'(A40/)')'El residuo para la solucion obtenida es:' 
r=(MATMUL(a,x))-b  
DO i=1,orden
    WRITE(*,*)'r',i,'=',r(i)
END DO
END SUBROUTINE VerificarSolucion
!---------------------------------------------------------------------------------
SUBROUTINE ImprimeSolucion(x)
REAL(8), DIMENSION(orden) :: x
INTEGER i
WRITE(*,*)'La solucion es:'
DO i=1,orden
    WRITE(*,'(A1,I2,A1,F10.4)')'X',i,'=',x(i)  
END DO
END SUBROUTINE ImprimeSolucion
!---------------------------------------------------------------------------------
END PROGRAM

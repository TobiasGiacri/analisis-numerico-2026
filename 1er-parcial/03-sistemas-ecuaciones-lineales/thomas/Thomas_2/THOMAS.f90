!########### MODIFICACION DEL PROGRAMA ###########
!	-Cambiar el orden de la matriz
!	-tolerancia
!	-Ingresar la matriz y los terminos independientes 

PROGRAM metodos_directos
    IMPLICIT NONE
!----DECLARACION DE VARIABLES----------------------------------------------------
INTEGER, PARAMETER :: orden=5!ORDEN DE LA MATRIZ 
INTEGER, PARAMETER :: maximoiteraciones=150
REAL(8), PARAMETER :: tolerancia=0.000001
REAL(8), DIMENSION(orden,orden) :: a
real(8), DIMENSION (orden)::b

 a(1,1)=5;     a(1,2)=-2.;      a(1,3)=0.;      a(1,4)=1.;    a(1,5)=2.;
 a(2,1)=0.;    a(2,2)=-5;     a(2,3)=0.;      a(2,4)=-4.;    a(2,5)=3.;
 a(3,1)=3.;     a(3,2)=4.;     a(3,3)=-5.;     a(3,4)=-1.;     a(3,5)=1.;
 a(4,1)=3;    a(4,2)=0;    a(4,3)=0. ;         a(4,4)=-4.;    a(4,5)=-1.;
 a(5,1)=0.;     a(5,2)=0.;      a(5,3)=-5. ;   a(5,4)=-2.;     a(5,5)=6.;
!TERMINOS INDEPENDIENTES
 b(1)=-14.
 b(2)=-12.
 b(3)=-11.
 b(4)=3.
 b(5)=-25.



Call Thomas(a,b,orden)

contains
SUBROUTINE IngresaMatrisAmpliada(a,amp,b)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: b
INTEGER fila,columna
!MATRIZ a
 a(1,1)=5;     a(1,2)=-2.;      a(1,3)=0.;      a(1,4)=1.;    a(1,5)=2.;
 a(2,1)=0.;    a(2,2)=-5;     a(2,3)=0.;      a(2,4)=-4.;    a(2,5)=3.;
 a(3,1)=3.;     a(3,2)=4.;     a(3,3)=-5.;     a(3,4)=-1.;     a(3,5)=1.;
 a(4,1)=3;    a(4,2)=0;    a(4,3)=0. ;         a(4,4)=-4.;    a(4,5)=-1.;
 a(5,1)=0.;     a(5,2)=0.;      a(5,3)=-5. ;   a(5,4)=-2.;     a(5,5)=6.;
!TERMINOS INDEPENDIENTES
 b(1)=-14.
 b(2)=-12.
 b(3)=-11.
 b(4)=3.
 b(5)=-25.


DO fila=1,orden
    DO columna=1,orden
        amp(fila,columna)=a(fila,columna)
    END DO
    amp(fila,orden+1)=b(fila)
END DO
END SUBROUTINE IngresaMatrisAmpliada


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


!Es una adaptacion al metodo de Gauss a sistemas de ecuaciones lineales cuya
!matriz A es tridiagonal.
!La solucion del sistema se obtiene transformando la matriz en triangular
!superior y liego realizar sustitucion regresiva.

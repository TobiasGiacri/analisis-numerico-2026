PROGRAM Parabolicas
IMPLICIT NONE

! ===== Programa que resuelve ED a derivadas parciales Parabolicas ======
! ======= Metodo Explicito y Metodo Implicito de Crank-Nicolson =========
! *Autor: Agustin Pomponio
! *Asignatura: Analisis Numerico - 2019
! =======================================================================

!~ CAMBIAR:    largo y delta x
!~             k,c,p
!~             r o delta t
!~             iteraciones temporales (iter)

INTEGER op1, op2, iter, orden_int, i, j
REAL(8) dt,r, orden
REAL(8), PARAMETER :: largo=200   !Largo de la barra
REAL(8), PARAMETER :: dx=25     !Largo del intervalo delta X
REAL(8), PARAMETER :: c=0.11
REAL(8), PARAMETER :: p=7.8
REAL(8), PARAMETER :: alfa=10
REAL(8), PARAMETER :: h=186
REAL(8), PARAMETER :: k=0.13
REAL(8), PARAMETER :: Tinf=1400

REAL(8), ALLOCATABLE, DIMENSION(:,:) :: u                               !Matriz de posicion(i) vs tiempo(j)

iter = 1000                                                             !Iteraciones temporales (en segundos)
orden = largo/dx
orden_int = INT(orden+0.5)                                              !Numero de nodos internos
WRITE(*,*) 'Numero de nodos internos:', orden_int-1

ALLOCATE(u(0:orden_int,0:iter))

PRINT*, 
WRITE(*,*)'Ingrese dato conocido'
WRITE(*,*)'1:radio'
WRITE(*,*)'2:delta t'
READ(*,*)op1
SELECT CASE(op1)
    CASE(1)
        r = 0.16                                                   ! r=1/6 es particularmente estable    
        dt=(r*(dx**2))/alfa                                             ! valor de r
        !dt=(r*c*p*(dx**2))/k
        WRITE(*,*)'El delta t es', dt
    CASE(2)
        dt=10 
        !r=0.25                                                           ! valor de DELTA t
        !r=(k*dt)/(c*p*((dx)**2))
        WRITE(*,*)'El dx es',dx
END SELECT

u=Condiciones_Iniciales(orden_int,iter)

PRINT*, 
WRITE(*,*)'Ingrese metodo de resolucion de la EDDP Parabolica'
WRITE(*,*)'1: Metodo explicito'
WRITE(*,*)'2: Metodo implicito'
READ(*,*) op2
SELECT CASE(op2)
     CASE(1)            !Explicito
     
     IF (r>0.5) THEN
     WRITE(*,*) 'r es mayor a 1/2 ===> el sistema resulta inestable'
     ELSE IF (r==0.5) THEN
     CALL Simplificado (u,orden_int,iter,dt)
     ELSE 
     CALL Generico (u,orden_int,iter,dt,r)
     END IF
     
     DO j=0, iter
     DO i=0, orden_int
     IF ((i*dx == 40) .and. (u(i,j)<= 0.30005) .and. (u(i,j) >= 0.29995)) THEN
     PRINT*, j*dt
     END IF
     END DO
     END DO  
             
     WRITE(*,*) 'Las soluciones se encuentran en el archivo "Parabolicas.dat"'
     
     CASE(2)            !Implicito

END SELECT

CONTAINS

!#######################################################################

FUNCTION Condiciones_Iniciales (orden,iter)

INTEGER i,j,orden,iter
REAL(8), DIMENSION(0:orden,0:iter) :: u, Condiciones_Iniciales
REAL(8) aux

!=====Condiciones iniciales constantes======
u(0:4,0) = 0
u(5:9,0) = 1                         !t=0

!=====Condiciones iniciales funcionales=====
!~  DO i=0,orden/2
!~  u(i,0) = 100*i*dx
!~  END DO
!~  DO i=(orden/2)+1,orden
!~  u(i,0) = 100*(2-i*dx)
!~  END DO
 
!=====Condiciones de contorno constantes====
!~ DO j=0,iter
!~ u(0,j) = 0.0
!~ u(orden,j) = 0.0
!~ END DO

!~ !=====Condiciones de contorno funcionales===
!~ DO j=1,iter
!~    u(0,j) = (r*(u(1,j-1) + u(1,j-1))) + ((1-2*r)*u(0,j-1))
!~    u(orden,j) = (r*(u(orden-1,j-1) + u(orden-1,j-1))) + ((1-2*r)*u(orden,j-1))
!~ END DO

Condiciones_Iniciales=u
END FUNCTION

!#######################################################################

SUBROUTINE Simplificado (u,orden,iter,dt)

REAL(8) dt, t
INTEGER orden, iter, i, j
REAL(8), DIMENSION(0:orden,0:iter) :: u

PRINT*, 'Algoritmo Simplificado para r=0.5'
PRINT*,

DO j=1,iter

u(0,j) =  (u(1,j-1) + u(1,j-1)) / 2.0
DO i=1,orden-1
   u(i,j) =  (u(i+1,j-1) + u(i-1,j-1)) / 2.0
END DO
u(orden,j) =  (u(orden-1,j-1) + u(orden-1,j-1)) / 2.0
END DO

OPEN(UNIT=2, FILE='Parabolicas.dat', STATUS='REPLACE')
WRITE(2,'(A)',ADVANCE='NO') '      '
DO i=0, orden
WRITE(2,'(F12.5)', ADVANCE='NO') i*dx
END DO
t=0
DO j=0,iter
WRITE(2,'(F10.5)', ADVANCE='NO') t
DO i=0,orden
WRITE(2,'(F10.5)', ADVANCE='NO') u(i,j)
END DO
WRITE(2,*)
t=t+dt
END DO
CLOSE(2, STATUS='KEEP')

END SUBROUTINE

!#######################################################################

SUBROUTINE Generico (u,orden,iter,dt,r)

REAL(8) r, t, dt, aux
INTEGER orden, iter, i, j
REAL(8), DIMENSION(0:orden,0:iter) :: u

PRINT*, 'Algoritmo Generico para r<>0.5'
PRINT*,

DO j=1,iter

!~ !Condiciones de Frontera de Neumann
!~    aux = u(orden-1,j-1) + ((2*dx*h)/k)*(Tinf - u(orden,j-1))
!~    u(0,j) = (r*(u(1,j-1) + u(1,j-1))) + ((1-2*r)*u(0,j-1))
!~    u(orden,j) = (r*(aux + u(orden-1,j-1))) + ((1-2*r)*u(orden,j-1))
   u(0,j) = ((r*(u(1,j-1) + u(1,j-1))) + ((1-2*r)*u(0,j-1)))
DO i=1,orden-1
!Algoritmo de diferencias finitas
   u(i,j) = ((r*(u(i+1,j-1) + u(i-1,j-1))) + ((1-2*r)*u(i,j-1)))
END DO
   u(orden,j) = ((r*(u(orden-1,j-1) + u(orden-1,j-1))) + ((1-2*r)*u(orden,j-1)))
END DO

OPEN(UNIT=2, FILE='Parabolicas.dat', STATUS='REPLACE')
t=0
DO j=0,iter
WRITE(2,'(F18.8)', ADVANCE='NO') t
DO i=0,orden
WRITE(2,'(F18.8)', ADVANCE='NO') u(i,j)
END DO
WRITE(2,*)
t=t+dt
END DO
CLOSE(2, STATUS='KEEP')

END SUBROUTINE

END PROGRAM

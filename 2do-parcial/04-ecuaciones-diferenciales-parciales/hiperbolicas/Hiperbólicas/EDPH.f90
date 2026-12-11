!############### MODIFICACIONES DEL PROGRAMA #################
!	-Cambiar nodos 
!	-Los valores de w,g y T o el numero de k directamente
!	-Modificar si conoces dx o dt
!	-tmax
!	-Ingresar condiciones iniciales y de contorno (pueden ser puntos o funciones)

!#######################################################################
!  d²U/dt² = k * d²U/dx²  para el caso de una cuerda vibrante k=(t*g/w)
!
! r= k * (dt**2) / (dx**2)
!
! r=1 se asegura la estabilidad del metodo, no usar otros valores
!
!-Satisface condiciones iniciales y de frontera
!-Se utiliza diferencias finitas para discretizar t como x
!-No hay mezcla de errores, el error es menor pq esta al cuadrado

!#######################################################################
!RECORDAR ABRIR EL ARCHIVO SALIDA.DAT SI NO SE ABRE SOLO
!ESCRIBE EN EL ARCHIVO PARA CADA TIEMPO LOS VALORES DE U PARA LOS BORDES Y TODOS LOS NODOS INTERNOS
PROGRAM EDPH
IMPLICIT NONE

INTEGER, PARAMETER :: nodos=9             !CANTIDA DE NODOS INTERNOS, NO CUENTA LOS EXTREMOS
REAL(8), ALLOCATABLE :: u(:,:)
REAL(8) dx,dt,t_max,time
!~ REAL(8), PARAMETER :: w=9.81                            !MASA
!~ REAL(8), PARAMETER :: g=9.81                            !GRAVEDAD
!~ REAL(8), PARAMETER :: T=4.                              !TENSION
REAL(8), PARAMETER:: cond=0.0025   !k =(T*G/W)
INTEGER TMAX,I

!#### SI SE CONOCE dx ################################################## SI SE CONOCE dx
dx=0.1
dt=dx/sqrt(cond)

!#### SI SE CONOCE dt ################################################## SI SE CONOCE dt
!~ dt=3.
!~ dx=dx/((w/(T*g))**0.5)

WRITE(*,*)'El intervalo de tiempo es: ',dt
WRITE(*,*)'El intervalo de longitud es: ',dx

t_max=100.                           !TIEMPO MAXIMO, DEPENDE DE EN QUÉ T QUIERO LA SOLUCIÓN 
tmax= floor((t_max/dt) +0.5)
ALLOCATE(u(0:tmax,0:nodos+1))

OPEN(UNIT=1,FILE='salida.dat',STATUS='replace')

time=0

CALL condiciones_iniciales(u)
WRITE(1,*) 'En tiempo ', time, 'las condiciones iniciales son '
DO i=0, nodos+1
    WRITE(1,'(F20.8)',advance='no')  u(0,i)
    Write(1,*)
END DO


CALL primer_paso(u)


CALL paso(u)


CLOSE(UNIT=1,STATUS='keep')
CALL system("write 'salida.dat'")

CONTAINS

!#######################################################################
!#######################################################################

SUBROUTINE condiciones_iniciales(u)
REAL(8) u(0:tmax,0:nodos+1)
INTEGER x
!### COND. CONTORNO PARA TODOS LOS TIEMPOS#####
u(:,0)=0.                             !CONTORNO EXTREMO X=0
u(:,nodos+1)=0.                       !CONTORNO EXTREMO x=L (ES NODOS+1 PORQUE NODOS SON INTERNOS)
!-------------------
!### COND. INICIALES PARA T=0, SOLO NODOS INTERNOS####
!CAMBIAR COND INICIALES DE LA CUERDA
!~ DO  x=1, 2                        
!~    u(0,x)=(1/6.)*x*dx   !X*DX ES LA POSICIÓN ES DECIR X, PORQUE ACÁ USA "X" COMO CONTADOR
!~ END DO
!~ DO X=2, 5
!~    U(0,x)=(-1/6.)*x*dx+4
!~ END DO
!~ DO x=5, 7
!~    U(0,x)=(1/18.)*x*dx-(8/3.)
!~ END DO
!### SI TENGO VALORES PUNTUALES DE LOS NODOS, PUEDE SER QUE SEAN DATOS ADEMÁS DE TENER UNA FUNCIÓN###
U(0,1)=15.
U(0,2)=30.
U(0,3)=45.
U(0,4)=60.
U(0,5)=50.
U(0,6)=40.
U(0,7)=30.
U(0,8)=20.
U(0,9)=10.    

END SUBROUTINE

!#######################################################################
!#######################################################################
!EN ESTA SUBRUTINA SETEAR LA VELOCIDAD INICIAL EN VINI=.....
SUBROUTINE primer_paso(u)
INTEGER i
REAL(8) u(0:tmax,0:nodos+1) 
REAL(8), PARAMETER:: vini=0.               !vini es la velocidad inicial del problema 
WRITE(1,*) 'La funcion en el tiempo ', dt, ' es'
Write(1,*)
DO i=1, nodos
!~     u(1,i) = 0.5 * (u(0,i-1) + u(0,i+1)) + vini  !+ u(1,i) * dt son las dU/dt a t=0
       u(1,i)=0.
    WRITE(1,'(F20.8)')  u(1,i)
END DO
Write(1,*)

END SUBROUTINE

!#######################################################################
!#######################################################################

SUBROUTINE paso(u)
INTEGER i,j
REAL(8) u(0:tmax,0:nodos+1)
 
DO j=2, tmax
   Write(1,*)
   WRITE(1,'(A10)', ADVANCE='no') 'TIEMPO: '
   WRITE(1,'(F20.8)')  j*dt
   Write(1,*)
   DO i=1, nodos
      u(j,i) = (u(j-1,i+1) + u(j-1,i-1)) - u(j-2,i)  
   END DO
   DO i=0, nodos+1
      WRITE(1,'(F20.8)') u(j,i)
   END DO
WRITE(1,*)
END DO
END SUBROUTINE


END PROGRAM


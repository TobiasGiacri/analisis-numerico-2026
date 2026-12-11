


PROGRAM EDPP
IMPLICIT NONE

INTEGER(4) orden,op
REAL(8) deltat,radio,orden1
REAL(8),ALLOCATABLE :: U(:,:)
REAL(8),PARAMETER :: largo=2.                !LARGO DE LA BARRA
REAL(8),PARAMETER :: deltax=0.02              !DELTA X (la cantidad de intervalos debe resultar un nº entero)
INTEGER,PARAMETER :: itert=1000              !CANTIDAD DE ITERACIONES TEMPORALES
REAL(8),PARAMETER :: alfa=1.                 ! DIFUSIVIDAD TÉRMICA (alfa=k/(c*p))

REAL(8),PARAMETER :: pi=3.1416



orden1=largo/deltax !numero de intervalos
orden1=orden1+0.5
orden=int(orden1)
WRITE(*,*)'Cantidad de intervalos: ',orden


WRITE(*,*)'Dato conocido: '
WRITE(*,*)'1 radio'
WRITE(*,*)'2 deltat'
READ(*,*)op
SELECT CASE(op)
    CASE(1)
        radio=0.16                        !RADIO  pongo 1/2 o 1/6 que son más estables
        deltat=(radio*(deltax**2))/alfa
        WRITE(*,*)'El delta t es ',deltat
    CASE(2)
        deltat=0.5                           !DELTA T
        radio=(alfa*deltat)/((deltax)**2)
        WRITE(*,*)'El radio es ',radio
END SELECT

ALLOCATE(U(0:itert,0:orden))
U=condinic(orden,itert)
IF (radio.gt.0.5) THEN
    WRITE(*,*)'El sistema no converge, es inestable wachin'
    CALL algoritmogenerico(U,orden,itert,deltat,radio)
ELSE IF (radio==0.5) THEN
    CALL algoritmosimplificado(U,orden,itert,deltat)
ELSE
    CALL algoritmogenerico(U,orden,itert,deltat,radio) 
END IF 
  
WRITE(*,*) 'SOLUCION EN ARCHIVO'
WRITE(*,*)'tiempo - valores de x'

CONTAINS

!#######################################################################
!#######################################################################

FUNCTION condinic(orden,tmax)   
integer(4) i,j,orden,tmax
!real(8) x
real(8), DIMENSION (0:tmax,0:orden) :: U,condinic
 
!setea U en cero 
Do i=0,tmax                                !! i=tiempo j*deltax=nodo
    Do j=0,orden
        U(i,j)=0
    end do
end do  


!#################CONDICIONES INICIALES FUNCION#######################
DO j=0,orden
      U(0,j)=100+200*j-100*j**2
END DO          


!###################CONDICIONES DE BORDE CONSTANTES####################
U(:,j) =30.
U(:,0)= 50.
condinic=U
   
END FUNCTION

!#######################################################################
!#######################################################################

SUBROUTINE algoritmosimplificado(U,orden,tmax,deltat)

  integer(4) i,j,orden,tmax
  real(8) t,deltat
  real(8), DIMENSION(0:tmax,0:orden) :: U
  Do i=1,tmax
    Do j=1,orden-1
      U(i,j)=0.5*(U(i-1,j+1)+U(i-1,j-1))
    end do
  end do

  OPEN(UNIT=2, FILE='EDPp.dat',STATUS='REPLACE')
  t=0
  Do i=0,tmax
  WRITE(2,'(F20.5)', advance='no') t
   Do j=0,orden
     WRITE(2,'(F20.9)',advance='no') U(i,j)
   end do
   WRITE(2,*)
   t=t+deltat
  end do      
CLOSE(2, STATUS='KEEP')
END SUBROUTINE

!#######################################################################
!#######################################################################

SUBROUTINE algoritmogenerico(U,orden,tmax,deltat,radio)  ! tmax = itert

  integer(4) i,j,orden,tmax
  real(8) t,deltat,radio
  real(8), DIMENSION(0:tmax,0:orden) :: U

  Do i=1,tmax
    Do j=1,orden-1
      U(i,j)=radio*(U(i-1,j+1)+U(i-1,j-1))+(1.-2.*radio)*(U(i-1,j))
    end do
  end do !mas abajo seteo como se hizo en el tp con la condicion variable

  OPEN(UNIT=2, FILE='EDPp.dat',STATUS='REPLACE')
  t=0
  Do i=0,tmax
  WRITE(2,'(F20.5)', advance='no') t
   Do j=0,orden
     WRITE(2,'(F20.5)',advance='no') U(i,j)
   end do
   WRITE(2,*)
   t=t+deltat
  end do      
CLOSE(2, STATUS='KEEP')
END SUBROUTINE

!Do i=1,tmax
!    U(i,0)=(16./6615.)*(1.+0.0183*i*deltat-U(i-1,0))+(1328./22491.)*(U(i-1,1)-U(i-1,0))+U(i-1,0)
!  Do j=1,9
!    U(i,j)=radio*(U(i-1,j+1)+U(i-1,j-1))+(1.-2.*radio)*(U(i-1,j))
!  end do
!    U(i,10)=0.68547*(0.083*(U(i-1,9)-U(i-1,10))+0.022*(U(i-1,11)-U(i-1,10)))+U(i-1,10)
!    U(i,11)=(11./756.)*(U(i-1,10)-2*U(i-1,11)+U(i-1,12))+U(i-1,11)
!    U(i,12)=0.68547*(0.022*(U(i-1,11)-U(i-1,12))+0.083*(U(i-1,13)-U(i-1,12)))+U(i-1,12) 
!  DO j=13,21
!    U(i,j)=radio*(U(i-1,j+1)+U(i-1,j-1))+(1.-2.*radio)*(U(i-1,j))
!  end do
!   U(i,22)=(592./112455.)*(1-U(i-1,22))+(1328./22491.)*(U(i-1,21)-U(i-1,22))+U(i-1,22)
!end do

!#######################################################################
!#######################################################################

END PROGRAM

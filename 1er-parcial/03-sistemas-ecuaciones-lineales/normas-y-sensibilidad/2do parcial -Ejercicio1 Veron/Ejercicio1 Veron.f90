

PROGRAM Ejercicio1
IMPLICIT NONE

INTEGER(4) orden,op
REAL(8) deltax,radio,orden1
REAL(8),ALLOCATABLE :: U(:,:)
REAL(8),PARAMETER :: largo=2.                !LARGO DE LA BARRA
REAL(8),PARAMETER :: deltat=0.5               !DELTA X (CANTIDAD INTERVALOS ENTERO)
REAL(8),PARAMETER :: C=900                     !CALOR ESPECIFICO
REAL(8),PARAMETER :: p=2700.                    !DENSIDAD
REAL(8),PARAMETER :: k=24700                  !CONDUCTIVIDAD TERMINA
INTEGER,PARAMETER :: itert=150             !CANTIDAD DE ITERACIONES TEMPORALES


WRITE(*,*)'Que dato conoce?'
WRITE(*,*)'1 el radio'
WRITE(*,*)'2 el deltat'
READ(*,*)op
SELECT CASE(op)
    CASE(1)
        radio=0.5    !RADIO (PONGO 0.5 O 1/6 QUE ES PARTICULARMENTE ESTABLE)
        deltax = sqrt((k*deltat)/(C*p*radio))
    WRITE(*,*)'El delta x es ',deltax
    CASE(2)
        deltax=0.1                           !DELTA T
        radio=(k*deltat)/(C*p*((deltax)**2))
        WRITE(*,*)'El radio es ',radio
END SELECT

orden1=largo/deltax !numero de intervalos
orden1=orden1+0.5
orden=int(orden1)
WRITE(*,*)'La cantidad de intervalos es: ',orden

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

real(8), DIMENSION (0:tmax,0:orden) :: U,condinic
  


!#################CONDICIONES INICIALES FUNCION#######################
DO j=0,orden
   U(0,j)=100+200*(j*deltax)-100*(j*deltax)**2
END DO    


 Do i=0,tmax 
U(i,0)=30 
U(i,orden)=50
 end do

condinic=U
   
END FUNCTION

!#######################################################################
!#######################################################################

SUBROUTINE algoritmosimplificado(U,orden,tmax,deltat)

  integer(4) i,j,orden,tmax
  real(8) t,deltat
  real(8), DIMENSION(0:tmax,0:orden) :: U

  OPEN (UNIT=11,FILE='Graficos10.dat',STATUS='REPLACE')
  OPEN (UNIT=12,FILE='Graficos40.dat',STATUS='REPLACE')
  OPEN (UNIT=13,FILE='Graficos100.dat',STATUS='REPLACE')
  Do i=1,tmax
    Do j=1,orden-1
      U(i,j)=0.5*(U(i-1,j+1)+U(i-1,j-1))
      IF (i*deltat==10) THEN
      WRITE(11,'(2F12.6)') j*deltax, U(i,j)
      END IF
      IF (i*deltat==40) THEN
      WRITE(12,'(2F12.6)') j*deltax, U(i,j)
      END IF
      IF (i*deltat==100) THEN
      WRITE(13,'(2F12.6)') j*deltax, U(i,j)
      END IF
    end do
  end do
  CLOSE(11);CLOSE(12);CLOSE(13)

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

CALL SYSTEM ("c:\gnuplot\bin\gnuplot.exe -persist script.p")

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
OPEN (UNIT=11,FILE='Graficos10.dat',STATUS='REPLACE')
  OPEN (UNIT=12,FILE='Graficos40.dat',STATUS='REPLACE')
  OPEN (UNIT=13,FILE='Graficos100.dat',STATUS='REPLACE')
  Do i=1,tmax
    Do j=1,orden-1
      U(i,j)=0.5*(U(i-1,j+1)+U(i-1,j-1))
      IF (i*deltat==10) THEN
      WRITE(11,'(2F12.6)') j*deltax, U(i,j)
      END IF
      IF (i*deltat==40) THEN
      WRITE(12,'(2F12.6)') j*deltax, U(i,j)
      END IF
      IF (i*deltat==100) THEN
      WRITE(13,'(2F12.6)') j*deltax, U(i,j)
      END IF
    end do
  end do
  CLOSE(11);CLOSE(12);CLOSE(13)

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
CALL SYSTEM ("c:\gnuplot\bin\gnuplot.exe -persist script.p")
END SUBROUTINE


END PROGRAM

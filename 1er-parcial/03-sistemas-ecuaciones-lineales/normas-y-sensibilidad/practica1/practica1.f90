!#######################################################################
!La ecuacion de difucion es una ecuacion de flujo de calor unidimensional, modela
!la variacion de temperatura a lo largo de la longitud L.

!-Poseen condiciones iniciales y de borde
!-Dependen del tiempo
!-Se aplican para resolver problemas transitorios

!############### MODIFICACIONES DEL PROGRAMA #################
!	-Cambiar los valores de largo, c, p, k y el deltax 
!	-Ingresar condiciones iniciales y de contorno (pueden ser puntos o funciones)

PROGRAM EDPP
IMPLICIT NONE

INTEGER(4) orden,op
REAL(8) deltat,radio,orden1
REAL(8),ALLOCATABLE :: U(:,:)
REAL(8),PARAMETER :: largo=1.5                !LARGO DE LA BARRA
REAL(8),PARAMETER :: deltax=0.1               !DELTA X (CANTIDAD INTERVALOS ENTERO)
REAL(8),PARAMETER :: C=457.                    !CALOR ESPECIFICO
REAL(8),PARAMETER :: p=7848.                   !DENSIDAD
REAL(8),PARAMETER :: k=50.                     !CONDUCTIVIDAD TERMINA
INTEGER,PARAMETER :: itert=1000              !CANTIDAD DE ITERACIONES TEMPORALES
!ITERT LO SETEO SEGUN EN QUÉ TIEMPO QUIERO CONOCER LA DISTRIBUCION DE TEMP.
!ITERT ESTÁ RELACIONADO CON EL DELTAT DATO O CALCULADO POR EL PROGRAMA
orden1=largo/deltax !numero de intervalos
orden1=orden1+0.5
orden=int(orden1)
WRITE(*,*)'La cantidad de intervalos es: ',orden


WRITE(*,*)'Que dato conoce?'
WRITE(*,*)'1 el radio'
WRITE(*,*)'2 el deltat'
READ(*,*)op
SELECT CASE(op)
    CASE(1)
        radio=0.1667    !RADIO (SI NO ME DICE NADA PONGO 0.5 O 1/6 QUE ES PARTICULARMENTE ESTABLE)
        deltat=(radio*C*p*(deltax**2))/k
        WRITE(*,*)'El delta t es ',deltat
    CASE(2)
        deltat=1                           !DELTA T
        radio=(k*deltat)/(C*p*((deltax)**2))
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
Do i=1,tmax        !de tiempo 0 al final
    Do j=1,orden   !se mueve en las secciones
        U(i,j)=0
    end do
end do  

!CONDICIONES INICIALES                               

!###### O SETEO COMO COND.INIC. UNA FUNCIÓN O VALORES ESPECÍFICOS######

DO j=0,orden
    U(0,j)=24   !multiplicar j por el valor de deltax
END DO          

!-----------------
!OJO, SON LOS BORDES. SI SON INVARIABLES EN EL TIEMPO, SETEAR ABAJO
!U(0,0)=0.  
U(0,orden)=800.
!------------------
!U(0,4)=40.
   
Do i=0,tmax         !CONDCIONES DE BORDE (verificar que no incumplan las iniciales)
    U(i,0)=24.        !ES DECIR COND. PARA X=0 Y X=ORDEN   
    U(i,orden)=800.
end do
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
  WRITE(2,'(F30.10)', advance='no') t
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
  WRITE(2,'(F20.10)', advance='no') t
   Do j=0,orden
     WRITE(2,'(F20.10)',advance='no') U(i,j)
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

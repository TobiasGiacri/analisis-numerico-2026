!#######################################################################
!La ecuacion de difucion es una ecuacion de flujo de calor unidimensional, modela
!la variacion de temperatura a lo largo de la longitud L.

!-Poseen condiciones iniciales y de borde
!-Dependen del tiempo
!-Se aplican para resolver problemas transitorios

!############### MODIFICACIONES DEL PROGRAMA #################
!	-Cambiar los valores de largo, c, p, k y el deltax 
!	-Ingresar condiciones iniciales y de contorno (pueden ser puntos o funciones)

PROGRAM EDPP_2018
IMPLICIT NONE

INTEGER(4) orden,op
REAL(8) deltax,radio,orden1
REAL(8),ALLOCATABLE :: U(:,:)
REAL(8),PARAMETER :: largo=1.                !LARGO DE LA BARRA
REAL(8),PARAMETER :: deltat=10.               !DELTA X (CANTIDAD INTERVALOS ENTERO)
REAL(8),PARAMETER :: C=447.                     !CALOR ESPECIFICO
REAL(8),PARAMETER :: p=7870.                     !DENSIDAD
REAL(8),PARAMETER :: k=80.2                  !CONDUCTIVIDAD TERMINA
INTEGER,PARAMETER :: itert=1000              !CANTIDAD DE ITERACIONES TEMPORALES
!ITERT LO SETEO SEGUN EN QUÉ TIEMPO QUIERO CONOCER LA DISTRIBUCION DE TEMP.
!ITERT ESTÁ RELACIONADO CON EL DELTAT DATO O CALCULADO POR EL PROGRAMA

WRITE(*,*)'Que dato conoce?'
WRITE(*,*)'1 el radio'
WRITE(*,*)'2 el deltat'
READ(*,*)op
SELECT CASE(op)
    CASE(1)
        radio=0.5    !RADIO (SI NO ME DICE NADA PONGO 0.5 O 1/6 QUE ES PARTICULARMENTE ESTABLE)
        deltax = sqrt((k*deltat)/(C*p*radio))
    WRITE(*,*)'El delta x es ',deltax
    CASE(2)
        deltax=1                           !DELTA T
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
!real(8) x
real(8), DIMENSION (0:tmax,0:orden) :: U,condinic
 
!setea U en cero 
!~ Do i=0,tmax
!~     Do j=0,orden
!~         U(i,j)=0
!~     end do
!~ end do  


!#################CONDICIONES INICIALES FUNCION#######################
!DO j=0,orden
 !   U(0,j)=95.265-6.7449*j*deltax-0.0797*(deltax*j)**2+0.0291*(deltax*j)**3-0.00083*(deltax*j)**4   !en donde va x poner (j*deltax)
 !    U(0,j)=300-250*cos(8.5*(j*deltax))
!END DO    
      
!#################CONDICIONES INICIALES CONSTANTES#####################

U(0,:)=200
!U(0,0)=0
!U(0,2)=64.
!U(0,3)=38.
!U(0,4)=35.
!U(0,5)=27.
!U(0,6)=7.


!##################CONDICIONES DE BORDE FUNCION########################

Do i=0,tmax         !CONDCIONES DE BORDE (verificar que no incumplan las iniciales)
   U(i,0)=0.  
   U(i,orden)=200      !ES DECIR COND. PARA X=0 Y X=ORDEN   
!~    U(i,orden)= 190 + 0.005*(i*deltat) + 0.00002*(i*deltat)**2   !En donde va t poner (i*deltat)
end do

!###################CONDICIONES DE BORDE CONSTANTES####################
!~ Do i=0,tmax 
!~ U(i,0)=1.  
!~ U(i,orden)=0.
!~  end do

condinic=U
   
END FUNCTION

!#######################################################################
!#######################################################################

SUBROUTINE algoritmosimplificado(U,orden,tmax,deltat)

  integer(4) i,j,orden,tmax
  real(8) t,deltat
  real(8), DIMENSION(0:tmax,0:orden) :: U

  OPEN (UNIT=11,FILE='Graficos200.dat',STATUS='REPLACE')
  OPEN (UNIT=12,FILE='Graficos800.dat',STATUS='REPLACE')
  OPEN (UNIT=13,FILE='Graficos2200.dat',STATUS='REPLACE')
  Do i=1,tmax
    Do j=1,orden-1
      U(i,j)=0.5*(U(i-1,j+1)+U(i-1,j-1))
      IF (i*deltat==200) THEN
      WRITE(11,'(2F12.6)') j*deltax, U(i,j)
      END IF
      IF (i*deltat==800) THEN
      WRITE(12,'(2F12.6)') j*deltax, U(i,j)
      END IF
      IF (i*deltat==2200) THEN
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

CALL SYSTEM ("gnuplot -persist 'script.p'")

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

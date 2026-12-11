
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
REAL(8),PARAMETER :: largo=4               !LARGO DE LA BARRA
REAL(8),PARAMETER :: deltax=0.50    !DELTA X (CANTIDAD INTERVALOS ENTERO)
REAL(8),PARAMETER :: C=907                !CALOR ESPECIFICO
REAL(8),PARAMETER :: p=2700                     !DENSIDAD
REAL(8),PARAMETER :: k=217.                  !CONDUCTIVIDAD TERMINA
REAL(8),PARAMETER :: alfa= 8.86E-5                ! ALFA si me dan el valor y no c p k

 INTEGER,PARAMETER :: itert=50000              !CANTIDAD DE ITERACIONES TEMPORALES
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
        radio=0.167    !RADIO (SI NO ME DICE NADA PONGO 0.5 O 1/6 QUE ES PARTICULARMENTE ESTABLE)
        deltat=(radio*C*p*(deltax**2))/k
        !deltat=(radio*(deltax**2))/alfa
        WRITE(*,*)'El delta t es ',deltat
    CASE(2)
        deltat=1399                        !DELTA T
        !radio=(k*deltat)/(C*p*((deltax)**2))    ! caiar depende el prolema 
        radio=(alfa*deltat)/(((deltax)**2))
        WRITE(*,*)'El radio es ',radio
END SELECT

ALLOCATE(U(0:itert,0:orden))
U=condinic(orden,itert)
IF (radio.gt.0.5) THEN
    WRITE(*,*)'El sistema no converge, es inestable'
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
real(8) aux !x
real(8), DIMENSION (0:tmax,0:orden) :: U,condinic
 
!setea U en cero 
Do i=0,tmax
    Do j=0,orden
        U(i,j)=0
    end do
end do  


!#################CONDICIONES INICIALES FUNCION#######################
DO j=0,orden
!aux=j*deltax

!if (aux>=0.1) then
!U(0,j)=1000
!else
!U(0,j)=25
!end if
 U(0,j)=50*((deltax*j)**2)-200*deltax*j+250
!300-250*cos(8.5*deltax*j)
 !U(0,j)=95.265-6.7449*j*deltax-0.0797*(deltax*j)**2+0.0291*(deltax*j)**3-0.00083*(deltax*j)**4   !en donde va x poner (j*deltax)
    !U(0,j)=300-250*cos(8.5*(j*deltax))
     
END DO          
!#################CONDICIONES INICIALES CONSTANTES#####################

!U(0,1)=95.
!U(0,2)=64.
!U(0,3)=38.
!U(0,4)=35.
!U(0,5)=27.
!U(0,6)=7.

!##################CONDICIONES DE BORDE FUNCION######################## 
   aux=0
 Do i=0,tmax         !CONDCIONES DE BORDE (verificar que no incumplan las iniciales)
    U(i,0)=250.
   aux=orden-deltax
 !         !ES DECIR COND. PARA X=0 Y X=ORDEN   
    !U(i,aux)=
    !32-(i*deltat)/10   !En donde va t poner (i*deltat)
  U(i,orden)=250-(deltat*i)/1000
  end do

!###################CONDICIONES DE BORDE CONSTANTES####################  activar si es necesario 
!Do i=0,tmax 
!U(i,0)=20.
!U(i,orden)=51.053
!250-(deltat*i)/1000
 !end do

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

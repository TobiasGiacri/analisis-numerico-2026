PROGRAM EDPP
IMPLICIT NONE

INTEGER(4) orden,op
REAL(8) deltat,radio,orden1
REAL(8),ALLOCATABLE :: U(:,:)
REAL(8),PARAMETER :: largo=200     !LARGO DE LA BARRA
REAL(8),PARAMETER :: deltax=1   !DELTA X (CANTIDAD INTERVALOS ENTERO)
REAL(8),PARAMETER :: pi=3.14159265358979   !NUMERO PI
REAL(8),PARAMETER :: D=10.0       !DIFUSIVIDAD TERMICA
INTEGER,PARAMETER :: itert=100   !CANTIDAD DE ITERACIONES TEMPORALES, SE RELACIONA CON EL TIEMPO HASTA EL QUE CALCULA

orden1=largo/deltax !numero de intervalos
orden1=orden1+0.5
orden=int(orden1)  !orden es el numero de intervalos

WRITE(*,*)'La cantidad de intervalos es: ',orden

WRITE(*,*)'INGRESE 1 SI CONOCE EL RADIO, 2 SI CONOCE EL DELTAT'
READ(*,*)op

SELECT CASE(op)
    CASE(1)
        radio=0.1666666667                                                       !RADIO
        deltat=((deltax**2)*radio)/D
        WRITE(*,*)'El delta t es ',deltat
    CASE(2)
        deltat=0.05                                                   !DELTA T
        radio=((D*deltat)/(deltax)**2)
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
FUNCTION condinic(orden,tmax)  !orden es la variable en y, y tmax es la variable en x 
integer(4) i,j,orden,tmax
real(8) t
real(8), DIMENSION (0:tmax,0:orden) :: U,condinic
   
Do i=0,tmax  !inicializa la matriz en cero
    Do j=0,orden
        U(i,j)=0.0
    end do
end do 


!DO i=0,orden !CONDICIONES INICIALES
!U(0,i)=96.15873-(9.72116*deltax*i)+0.56015*(deltax*i)**2.0-0.0125*(deltax*i)**3.0  !SI NO TENGO QUE DEFINIR PI
!end Do
i=0
do i=0,orden
 if (i<=100) then
    U(0,i)=0
 else 
     U(0,i)=1
 end if 
end do 
!U(0,4)=27.0
!U(0,5)=7.0
!U(0,6)=60.0
!U(0,7)=70.0
!U(0,8)=80.0
!U(0,9)=90.0
!U(0,10)=100.0  
   i=0
Do i=0,tmax       !CONDICIONES DE BORDE (verificar que no incumplan las iniciales)
    U(i,0)=0
    U(i,orden)=1.0
end do

condinic=U
   
END FUNCTION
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
  WRITE(2,'(F15.5)', advance='no') t
   Do j=0,orden
     WRITE(2,'(F15.9)',advance='no') U(i,j)
   end do
   WRITE(2,*)
   t=t+deltat
  end do      
CLOSE(2, STATUS='KEEP')
END SUBROUTINE
!#######################################################################
SUBROUTINE algoritmogenerico(U,orden,tmax,deltat,radio)  ! tmax = itert

  integer(4) i,j,orden,tmax
  real(8) t,deltat,radio
  real(8), DIMENSION(0:tmax,0:orden) :: U

  Do i=1,tmax
    Do j=1,orden-1
      U(i,j)=radio*(U(i-1,j+1)+U(i-1,j-1))+(1.-2.*radio)*(U(i-1,j))
    end do
  end do

  OPEN(UNIT=2, FILE='EDPp.dat',STATUS='REPLACE')
  t=0
  Do i=0,tmax
  WRITE(2,'(F15.5)', advance='no') t
  WRITE(2,*)
   Do j=0,orden
     WRITE(2,'(F15.5)',advance='no') U(i,j)
     WRITE(2,*)
   end do
   WRITE(2,*)
   WRITE(2,*)
   t=t+deltat
  end do      
CLOSE(2, STATUS='KEEP')
END SUBROUTINE
!#######################################################################

END PROGRAM

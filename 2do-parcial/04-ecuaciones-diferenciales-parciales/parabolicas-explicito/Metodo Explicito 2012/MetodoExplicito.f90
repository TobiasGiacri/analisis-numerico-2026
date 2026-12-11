PROGRAM EDPP !Flujo de calor en una dimension

IMPLICIT NONE

!!!!!!!!INGRESAR CONDICIONES DE FRONTERA Y FUNCIONES (INICIALES)!!!!!!!	

 integer(4) orden,itert,op
 real(8) deltax,largo,deltat,C,p,k,radio,orden1
 real(8), ALLOCATABLE :: U(:,:)

print *,'Ingrese el largo del objeto'
read *, largo
print *,'Ingrese el valor de delta x' !elegir delax tal que el numero de subdivisiones sea un numero entero
read *,deltax
orden1=largo/deltax !numero de intervalos
orden1=orden1+0.5
orden=int(orden1)
print*,'La cantidad de intervalos es: ',orden
print *,'Ingrese el valor de C (que afecta a la derivada temporal)'
read *,C
print *,'Ingrese el valor de p (que afecta a la derivada temporal)'
read *,p
print *,'Ingrese el valor de k (que afecta a la derivada espacial)'
read *,k
print*,'Ingrese 1 si conoce el radio, 2 si conoce deltat'
read*,op
select case(op)

 case(1)
   print *,'Ingrese el valor del radio'
   read *,radio
   deltat=(radio*C*p*(deltax**2))/k
   print *,'El delta t es '
   print*,deltat
 case(2)
   print*,'Ingrese el valor de deltat' 
   read*,deltat
   radio=(k*deltat)/(C*p*((deltax)**2))
   print*,'El radio es ',radio
   
end select

print *,'Ingrese el numero de iteraciones temporales'
read *,itert    !iteraciones
ALLOCATE(U(0:itert,0:orden))
U=condinic(orden,itert,deltax)
if (radio.gt.0.5) then
 print*,'El sistema no converge, es inestable'
   call algoritmogenerico(U,orden,itert,deltat,radio)
 else if (radio==0.5) then
   CALL algoritmosimplificado(U,orden,itert,deltat)
  else
   call algoritmogenerico(U,orden,itert,deltat,radio) 
end if   
print *, 'SOLUCION EN ARCHIVO'
print *, 'tiempo - valores de x'
! SECCION EJECUTABLE

CONTAINS

! SUBRUTINAS Y FUNCIONES INTERNAS
FUNCTION condinic(orden,tmax,deltax)   !tmax = itert
   
   integer(4) i,j,orden,tmax
   real(8) deltax,x
   real(8), DIMENSION (0:tmax,0:orden) :: U,condinic
   !real(8), PARAMETER :: pi=3.14159265359
   
   Do i=0,tmax
     Do j=0,orden
       U(i,j)=0
     end do
   end do  
   x=0
   Do j=0,orden    !CONDICIONES DE INICIALES 
    If ((x.ge.0).and.(x.le.1)) then
      U(0,j)=100*X
     else
      U(0,j)=100*(2-x)
    endif   
    !U(0,j)=25+600*x**2 
    x=x+deltax
   end do
   
   Do i=0,tmax    !CONDCIONES DE BORDE (verificar que no incumplan las iniciales)
     U(i,orden)=10
     U(i,0)=0
   end do
   condinic=U
   
END FUNCTION condinic  

SUBROUTINE algoritmosimplificado(U,orden,tmax,deltat)  ! tmax = itert

  integer(4) i,j,orden,tmax
  real(8) t,deltat!,tie
  real(8), DIMENSION(0:tmax,0:orden) :: U
  !Do i=1,tmax           ya esta definido en las condiciones iniciales
  !U(i,0)=0
  !U(i,orden)=0
  !tie=tie+deltat
  !end do
  Do i=1,tmax
    Do j=1,orden-1
      U(i,j)=0.5*(U(i-1,j+1)+U(i-1,j-1))
    end do
  end do
  !tie=deltat  !¿que es esto?

  OPEN(UNIT=2, FILE='EDPp.dat',STATUS='REPLACE')
  t=0
  Do i=0,tmax
  write(2,'(F15.5)', advance='no') t
   Do j=0,orden
     write (2,'(F15.9)',advance='no') U(i,j)
   end do
   write(2,*)
   t=t+deltat  !tambien se puede escribir t=tmax*deltat
  end do      
CLOSE(2, STATUS='KEEP')
END SUBROUTINE algoritmosimplificado

SUBROUTINE algoritmogenerico(U,orden,tmax,deltat,radio)  ! tmax = itert

  integer(4) i,j,orden,tmax
  real(8) t,deltat,radio!,tie
  real(8), DIMENSION(0:tmax,0:orden) :: U
  !Do i=1,tmax           ya esta definido en las condiciones iniciales
  !U(i,0)=0
  !U(i,orden)=0
  !tie=tie+deltat
  !end do
  Do i=1,tmax
    Do j=1,orden-1
      U(i,j)=radio*(U(i-1,j+1)+U(i-1,j-1))+(1.-2.*radio)*(U(i-1,j))
    end do
  end do
  !tie=deltat  !¿que es esto?

  OPEN(UNIT=2, FILE='EDPp.dat',STATUS='REPLACE')
  t=0
  Do i=0,tmax
  write(2,'(F15.5)', advance='no') t
   Do j=0,orden
     write (2,'(F15.5)',advance='no') U(i,j)
   end do
   write(2,*)
   t=t+deltat  !tambien se puede escribir t=tmax*deltat
  end do      
CLOSE(2, STATUS='KEEP')
END SUBROUTINE algoritmogenerico


END PROGRAM

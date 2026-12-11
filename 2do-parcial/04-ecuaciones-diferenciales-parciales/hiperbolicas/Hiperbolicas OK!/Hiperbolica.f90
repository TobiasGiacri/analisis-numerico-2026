PROGRAM Hiperbolica

!  d2u/dt2= (Tg/w) d2u/dx2

! Ingresar las magnitudes en unidades del SI

  IMPLICIT NONE

! DECLARACION DE VARIABLES
real, parameter :: g=9.81
integer(4) i,tmax,interv,op, j
real(8) deltax,deltat,largo,T,w, radio,interv1
real(8), ALLOCATABLE :: U(:,:)

! SECCION EJECUTABLE

print *,'Ingrese el largo del elemento'
read *,largo
print *,'Ingrese delta x'
read *,deltax
interv1=largo/deltax
interv1=interv1+0.5
interv=int(interv1)
print*,'La cantidad de intervalos es: ', interv
print*,'Ingrese la tension'
read*,T
print*,'Ingrese el peso'
read*,w
print*,'Ingrese la opcion segun los datos que conozca'
print*,'1- Delta t'
print*,'2-Radio'
read*,op
select case(op)
   case (1)
    print*,'Ingrese el delta t'
    read*,deltat
    radio=(T*g*largo*deltat**2)/(w*deltax**2)
   case(2)
    print*,'Ingrese el radio'
    read*,radio
    deltat=deltax*(w/(largo*T*g))**0.5
end select
print*,'El radio es', radio
print*,'el delta t es', deltat
print *,'Ingrese cantidad de intervalos temporales'
read *,tmax
ALLOCATE(U(0:tmax,0:interv))

U=matriz(interv,tmax,deltax,largo)
Do i=1,interv-1
  U(1,i)=0.5*(U(0,i+1)+U(0,i-1))
end do

Do j=1, tmax-1
Do i=1,interv-1
  U(j+1,i)=U(j,i+1)+U(j,i-1)-U(j-1,i)
end do
end do

print *,'SOLUCION EN ARCHIVO '
call escrmatriz(tmax,interv,U,deltat)
 

CONTAINS
! SUBRUTINAS Y FUNCIONES INTERNAS
FUNCTION matriz(orden,tmax,deltax,largo) !Armo la matriz con  las condiciones iniciales y condiciones de contorno

 integer(4) i,orden,tmax,j
 real(8), DIMENSION(0:tmax,0:orden) :: M, matriz
 real(8) x,deltax,largo
 
M(:,:)=0
 Do j=0,orden      !CONDICIONES INICIALES
 If ((x.ge.0).and.(x.le.0.2)) then
  M(0,j)=(x-0.2)*(-0.03)
                                else
  M(0,j)=(0.8-x)/100                   
  end if
  IF (x==0.2) then
  M(0,j)=0.006
 end if
 M(0,2)=0.006
  x=x+deltax
 enddo
  Do i=0,tmax !CONDICIONES DE CONTORNO
   M(i,0)=0.
   M(i,orden)=0.
 end do
 x=0
 matriz=M
 
 END FUNCTION matriz

SUBROUTINE escrmatriz(filas,columnas,mat,deltat)

integer(4) i, j, filas, columnas
real(8) deltat,t
real(8), dimension(0:filas,0:columnas) :: mat

OPEN(UNIT=2,FILE='Desplaz.dat',STATUS='REPLACE')
t=0
Do i=0,filas
  write(2,'(f10.5)', advance='no') t 
 Do j=0,columnas
  write(2, '(f10.5)', advance='no')mat(i,j)
 end do
  write(2,*)
  t=t+deltat
end do 
CLOSE(2,STATUS='KEEP')
end subroutine escrmatriz 

END PROGRAM


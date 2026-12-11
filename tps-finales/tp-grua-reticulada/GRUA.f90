PROGRAM GRUA
 USE MATRICES
 IMPLICIT NONE

!Declaro constantes
real(8),parameter:: Ftol= 9053170.7488 !Fuerza maxima que puede soportar la barra en Newton
real(8), parameter:: PI = 3.14159265358979323846, contrapeso = 2900*3, contrapluma = 8900

!Declaro variables y estructuras
real(8):: M(N,N), TI(N), F(N)
integer::  metodo, i

!Ingreso los datos en la matriz y terminos independientes
CALL RellenaMat(M,TI)

!Ingresa datos el usuario
CALL IngresaDatos(TI)

!Seleccion de metodos
write(*,*) "Seleccione metodo de resolucion del sistema"
write(*,*)
write(*,*) " Metodos directos "
write(*,*) "1- Gauss"
write(*,*) "2- Gauss-Jordan"
write(*,*)
write(*,*) " Metodos de factorizacion"
write(*,*) "3- Crout"
write(*,*) "4- Doolittle"
write(*,*)
write(*,*) " Metodos indirectos "
write(*,*) "5- Jacobi"
write(*,*) "6- Gauss-Seidel"
read(*,*) metodo

!si el metodo es indirecto pivoteo para lograr una matriz estrictamente diagonalmente dominante
if(metodo>=3)then
 do i=1,N
  CALL Pivoteo(M,TI,i,1)
 enddo
 
 if(DiagonalDominante(M) == 1)then
  write(*,*) "Se asegura convergencia, es diagonal dominante"
  write(*,*)
 else
  write(*,*) "NO se asegura convergencia, no es diagonal dominante"
  write(*,*)
 endif
endif

!Resuelvo el sistema por el metodo seleccionado
SELECT CASE(metodo)
   CASE(1)
    CALL Gauss(M,F,TI)
   CASE(2)
    CALL JordanGauss(M,F,TI)
   CASE(3)
    CALL Crout(M,F,TI)
   CASE(4)
    CALL Doolittle(M,F,TI)
   CASE(5)
    CALL Jacobi(M,F,TI)
   CASE(6)
    CALL GaussSeidel(M,F,TI)
END SELECT

!Muestro vector solucion
write(*,*) "Vector solucion de fuerzas en Newton"
CALL ImprimeF(F)

!Ubico la fuerza maxima
CALL FuerzaMaxima(F)

!Calculo la fuerza en la union grua-torre
CALL FuerzaUnionPlumaTorre(F)

!Ubico los nodos debiles que estan por encima de FTol
CALL NodosDebiles(F)

CONTAINS

SUBROUTINE IngresaDatos(TI)
real(8),intent(inout):: TI(:)
real(8):: carga, tension, alfa,beta, Dt, Dc !Las variables D son los brazos de momento de cada fuerza
integer:: nodoC, nodoT


!Agrego la carga al nodo correspondiente

write(*,*) "Ingrese la carga a ser trasladada en KGs"
read(*,*) carga

write(*,*) "Ingrese nodo al que se aplica la carga"
read(*,*) nodoC

Dc = 2.2727*nodoC/2 !2.27m es la distancia entre nodo y nodo 

TI(nodoC*2) = TI(nodoC*2) + carga*9.8

!Calculo la tension en funcion de la carga

write(*,*) "Ingrese nodo al que se aplica la tension"
read(*,*) nodoT

Dt = 2.2727*nodoT/2

write(*,*) "Angulo del tirante con la horizontal"

alfa = atan(7.7/Dt)
write(*,*) alfa*180/PI
beta = atan(8./20.)

tension = abs((15130*9.8*25 + Carga*9.8*Dc - contrapeso*9.8*20 -contrapluma*9.8*10) / (Dt*sin(alfa) - 10*sin(beta)))
write(*,*) "tension:" , tension, "N"

TI(nodoT*2) = TI(nodoT*2) - tension*sin(alfa)
TI(nodoT*2-1) = TI(nodoT*2-1) + tension*cos(alfa)

END SUBROUTINE IngresaDatos

SUBROUTINE FuerzaMaxima(F)
real(8):: F(:), fmax=0
integer:: i, barramax  

do i=1,size(F)
 if(abs(F(i)) > fmax) then
 fmax = abs(F(i))
 barramax = i
 endif
enddo

write(*,*)
write(*,*) "Fuerza Maxima"
write(*,'(A,I2,A,F20.10,A,A,A)') " Barra ", barramax, " con ", F(barramax),"N"

END SUBROUTINE FuerzaMaxima

SUBROUTINE NodosDebiles(F)
real(8):: F(:)
integer:: i

write(*,*)
write(*,*) "Puntos debiles de la estructura aquellos asociados a las barras: "
do i=1,size(F)
 if(abs(F(i)) > FTol)then
   write(*,'(I2,A1)',advance="no") i,"-"
 endif
enddo

END SUBROUTINE NodosDebiles
	
SUBROUTINE FuerzaUnionPlumaTorre(F)
real(8):: F(:)

write(*,*) "Fuerza en la union pluma-torre o nodo 0"
write(*,*) " Eje x: ", F(1)*cos(60.*PI/180.) + F(2) + F(10)*cos(25*PI/180.),"N" 
write(*,*) " Eje y: ", F(1)*sin(60*PI/180.) + F(10)*sin(25*PI/180.),"N"

END SUBROUTINE FuerzaUnionPlumaTorre
	
END PROGRAM GRUA

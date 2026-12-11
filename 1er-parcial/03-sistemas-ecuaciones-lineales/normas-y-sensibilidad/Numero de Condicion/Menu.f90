!########### MODIFICACION DEL PROGRAMA ############
!	-Cargar la matriz en matriz.dat
!	-Cargar los terminos independientes en termind.dat
!	-Elegir la opcion 'numero de condicion'

PROGRAM Menu
USE MetodosDirectos
USE Norma
USE MetodosIndirectos

  IMPLICIT NONE

real(8) matriz(6,6),termind(6,1),matamp(10,10),x(6),tol,matrizinversa(10,10)
integer n,k,resp,maxiter
n=5
k=1

call escribe(resp)
do while (resp/=0)
   call InicializaVariables(x,matriz,n,termind,k,maxiter,tol)
   select case (resp)
      case(1)
        call Gauss(matriz,termind,n,k)
      case(2)
        call GaussJordan(matriz,termind,matamp,n,k)
        call SolucionesGaussJordan(matamp,n,k)
      case(3)
        call MetodoThomas(matriz,n,termind,k)
      case(4)
        call Inversa(matriz,n,matrizinversa)
        call Verifica(matriz,matrizinversa,n)
      case(5)
        call NroCondicion(matriz,n)
      case(6)
       ! call EDD(matriz,n,n)
        call Jacobi(matriz,termind,x,tol,maxiter,k,n)
      case(7)
        !call EDD(matriz,n,n)
        call GaussSeidel(matriz,termind,x,tol,maxiter,k,n)
   end select
 call escribe(resp)
end do


CONTAINS

subroutine InicializaVariables(x,matriz,n,termind,k,maxiter,tol)
  real(8) x(n),matriz(n,n),termind(n,k),tol
  integer n,k,maxiter
  
  x(1)=0
  x(2)=0
  x(3)=0
  x(4)=0
  x(5)=0
  x(6)=0
  tol=0.001
  maxiter=1000
  
  
  open(unit=2,file='matriz.dat')
  call ingresarmatriz(matriz,n,n)
  close(2,status='keep')
  open(unit=2,file='termind.dat')
  call ingresarmatriz(termind,n,k)
  close(2,status='keep')
end subroutine

subroutine escribe(resp)
  integer resp
  write(*,*)
  write(*,*) 'MENU'
  write(*,*) '1-Calcular el valor de la solucion mediante Gauss'
  write(*,*) '2-Calcular el valor de la solucion mediante GaussJordan'
  write(*,*) '3-Calcular el valor de la solucion mediante Thomas'
  write(*,*) '4-Calcula la inversa de una matriz'
  write(*,*) '5-Calcula el numero de condicion de una matriz'
  write(*,*) '6-Calcular el valor de la solucion mediante Jacobi'
  write(*,*) '7-Calcular el valor de la solucion mediante GaussSeidel'
  write(*,*) '0-Finalizar'
  read(*,*) resp
end subroutine escribe

! SUBRUTINAS Y FUNCIONES INTERNAS

END PROGRAM

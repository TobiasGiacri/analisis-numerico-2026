!############### MODIFICACIONES DEL PROGRAMA #################
!	-Cantidad de puntos
!	-Distancia entre puntos equiespaciados
!	-X0 punto inicial
!	-Xn punto a obtener
!	-Los Y de los puntos


PROGRAM DiferenciasAscendentes

  IMPLICIT NONE

!explicación:  s=(x-x0)/h siendo x el valor que quiero aproximar, x0 el valor de arriba más cercano
!y h la diferencia entre los nodos. luego voy reemplazando los y... en la matriz no me aparece 
!f(xi), directamente está el primer delta (primer orden), luego segundo, etc.
!para elegir tengo que ir respetando, por ej siempre el primero del triángulo



! DECLARACION DE VARIABLES
integer(4)i,j
integer(4),parameter :: m=6 !cantidad de puntos
integer(4),parameter :: n = m-1  !ORDEN DEL POLINOMIO
real(8), parameter :: h=0.1 !distancia entre puntos equiespaciados
real(8), parameter :: x0=5.1 !punto del que parto
real(8), parameter :: xn=5.5 ! valor que deseo obtener
real(8) :: s,rta
real(8), ALLOCATABLE :: y(:)
real(8), ALLOCATABLE :: Dif(:,:)

OPEN(UNIT=2,FILE='Diferencias,dat',STATUS='Replace')

ALLOCATE(Y(m))
!acá se ponen los y que le corresponden a los x definidos arriba
!IMPORTANTE: FUNCIONA SÓLO PARA PUNTOS EQUIESPACIADOS
 
y(1)=0.37798
y(2)=0.46852
y(3)=0.55437
y(4)=0.63469
y(5)=0.70867
y(6)=0.77557
 
 ALLOCATE(DIF(N,N)) !LA DIFERENCIA DE ORDEN N ES UNA CTTE Y LA DE ORDEN N+1 SE ANULA
 
 Do i=1,n
    Do j=1,n
       dif(i,j)=0
    end do
 end do
    Do i=1,n
       Dif(i,1)=y(i+1)-y(i)
    end do
 
 Do j=2,n
   Do i=1,n-j+1
      Dif(i,j)=dif(i+1,j-1)-dif(i,j-1)
   end do
 end do  
 
 
  call escrmatriz(n,n,Dif)

  
 s=(xn-x0)/h
 
 rta= y(1) +s*dif(1,1) + (((s*(s-1))/2)*Dif(2,2)) + ((((s*(s-1))*(s-2))/6)*Dif(3,3))   
    
 print*, 'el valor de y para x igual a' , xn , 'es'
 print*, rta
 
CLOSE(2,STATUS='Keep')  


CONTAINS

 subroutine escrmatriz(filas,columnas,mat)
integer(4) i, j, filas, columnas
real(8), dimension(filas,columnas) :: mat

Do i=1,filas
 Do j=1,columnas
  write(2, '(f20.10)', advance='no')mat(i,j)
 end do
  write(2,*)
end do 

end subroutine escrmatriz
END PROGRAM

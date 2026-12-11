PROGRAM Cuadradosmin

  IMPLICIT NONE

! DECLARACION DE VARIABLES
! INGRESE NRO DE PUNTOS (m) COMO CONSTANTE!!!!!!!!!!!!!!!!!!!!!!!!!!!!
integer(4), parameter :: m = 7
integer(4) n,i,j, puntos,k, denominador
real(8), ALLOCATABLE :: X(:),Y(:),poli(:),xo(:),difer(:)
real(8), ALLOCATABLE :: A(:,:),Ampliada(:,:)
real(8), ALLOCATABLE ::B(:),Solucion(:)
real(8) paso,sumatoria,sigmaprima,rms

print *, 'Ingrese el grado del polinomio aproximante'
read *, n


ALLOCATE(X(m))
ALLOCATE(Y(m))
ALLOCATE(difer(m))  !se usa para calcular la varianza
ALLOCATE(A(n+1,n+1))
ALLOCATE(B(n+1))
ALLOCATE(Solucion(n+1))
ALLOCATE(Ampliada(n+1,n+2))



!print *,'Ingrese los valores de los puntos (Xi,Yi)'
OPEN(UNIT=2,FILE='Puntoscuadmin.dat',STATUS='REPLACE')
OPEN(UNIT=3,FILE='Poliaprox.dat',STATUS='REPLACE')
!!!!!!!INGRESO DE PUNTOS DATO!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
  X(1)=0
  Y(1)=0.000
  X(2)=30
  Y(2)=0.931
  X(3)=60
  Y(3)=1.130
  X(4)=90
  Y(4)=1.028
  X(5)=120
  Y(5)=0.831
  X(6)=150
  Y(6)=0.630
  X(7)=180
  Y(7)=0.459
  X(8)=210
  Y(8)=0.325 
  X(9)=240
  Y(9)=0.225
  X(10)=270
  Y(10)=0.154

  do i=1,m
    write(2,'(2F15.5)',advance='no') X(i),Y(i)
    write(2,*)
  enddo

call matriz(m,n,x,A)
call termindep(x,y,n,m,B)

Do i=1,n+1
 do j=1,n+1
 Ampliada(i,j)=A(i,j)
 enddo
 Ampliada(i,n+2)=B(i)
enddo

!do i=1,n+1
 !do j=1,n+2
  !print*, Ampliada(i,j),' '
 !enddo
!enddo
call gauss(Ampliada,n+1)
call sustreg(Ampliada,n+1,Solucion)

write (*, *) "Los coeficientes del polinomio de grado ", n, " son (de mayor a menor grado): "
Do i=1,n+1
  write (*, '(A1,I2, A3, F15.5)'), 'A',i-1,'=',Solucion(i)
end do
print*, 'Ingrese la cantidad de puntos que desea graficar del polinomio aproximante'
read*,puntos

ALLOCATE(poli(puntos+1))
ALLOCATE(xo(puntos+1)) 

paso=(x(m)-x(1))/puntos
xo(1)=x(1)
poli=0
do k=1,puntos+1
  do i=n+1,2,-1
    poli(k)=xo(k)*(solucion(i)+poli(k))
  enddo
  poli(k)=poli(k)+solucion(1)
  write(3,'(2F10.5)',advance='no') xo(k),poli(k)
  write(3,*)
  xo(k+1)=xo(k)+paso
enddo

CLOSE(2,STATUS='KEEP')
CLOSE(3,STATUS='KEEP')

!Calculo de la varianza
print*,'Presione enter para calcular la varianza'
read*,
poli=0
do k=1,m
  do i=n+1,2,-1
    poli(k)=x(k)*(solucion(i)+poli(k))
  enddo
  poli(k)=poli(k)+solucion(1)
  difer(k)=(Y(k)-poli(k))**2     !(P(xi)-yi)²
enddo

sumatoria=0
do k=1,m
  sumatoria=sumatoria+difer(k)
enddo


denominador=m-n-1
sigmaprima=sumatoria*1./denominador
rms=sqrt(sumatoria*1./m)
print*,'La varianza prima (dividiendo por m-n-1) es', sigmaprima
print*,'El RMS es',rms
print*,'Presione enter para ver el grafico'
read*,
call system("gnuplot -persist 'Graficos.p'")
DEALLOCATE (xo, poli, A, B, Solucion, X, Y, difer, Ampliada)


CONTAINS
! SUBRUTINAS Y FUNCIONES INTERNAS 

SUBROUTINE pivoteo(A,orden,k) !k es la fila a la cual vamos a pivotear

 integer(4) orden,k,f,j,elem
 real(8), dimension (orden,orden+1) :: A
 real(8), dimension (orden+1) :: aux
 real(8) maxi
  
   j=k !le pasa la posicion del elemento de la diagonal a analizar
   maxi=abs(A(k,k)) 
   elem=j
   Do f=j+1,orden !analiza a partir de la fila hacia abajo
     If ((abs(A(f,j))).gt.maxi) then
        maxi=abs(A(f,j))
        elem=f   !guarda el numero de fila
     end if
   end do
   aux=A(j,:)
   A(j,:)=A(elem,:)
   A(elem,:)=aux
END SUBROUTINE pivoteo   


SUBROUTINE gauss(A,orden)

 integer(4) orden,i,fila
 real(8), DIMENSION (orden,orden+1) :: A
 

 Do i=1,(orden-1)
   call pivoteo(A,orden,i)
   If (A(i,i).ne.0) then !triangulacion superior
     A(i,i+1:)=A(i,i+1:)/A(i,i)
     A(i,i)=1
   end if
   Do fila=i+1,orden
     A(fila,i+1:)=A(fila,i+1:)-A(i,i+1:)*A(fila,i)
     A(fila,i)=0
   end do
 end do
END SUBROUTINE gauss     

SUBROUTINE sustreg(A,orden,vecsol)
 
 integer(4) orden,i,j
 real(8), DIMENSION (orden,orden+1) :: A
 real(8), DIMENSION (orden) :: vecsol
 real(8) suma

 !Do iter=1,conjsol !repite el ciclo tantas veces como vectores solucion haya
   vecsol(orden)=A(orden,orden+1)/A(orden,orden)
   i=orden-1
   Do WHILE (i.GE.1)
     suma=0
     Do j=i+1,orden
       suma=suma+A(i,j)*vecsol(j)
     end do
     If (A(i,i).ne.0) then    
       vecsol(i)=(A(i,orden+1)-suma)/A(i,i) !como A(i,i) es 1 no hace falta dividir
       !print*, vecsol(i)
       else
       print *,'Pivote nulo,el sistema no es LI'      !como hago para q frene el programa
     end if  
    i=i-1
   end do
 !end do         
end subroutine sustreg


SUBROUTINE matriz(m,n,X,CM)

  integer(4) i,j,n,m,k
  real(8), DIMENSION(m) :: X
  real(8), DIMENSION(0:N,0:N) :: CM !!!, INTENT(OUT)
  
  Do i=0,n
    Do j=0,n
      CM(i,j)=0
    end do
  end do    
  Do i=0,n
    Do j=i,n
      Do k=1,m
        CM(i,j)=CM(i,j)+x(k)**(i+j)
      end do
    end do
  end do   
  Do i= 0, n
    Do j=0, n
     CM( j, i) = CM (i, j)
    End Do
  End Do
  print*,'Los coeficientes de la matriz son:'
  Do i=0,n
    Do j=0,n
      write(*,'(F15.5)',advance='no') CM(i,j)
    end do
    write(*,*)
  end do    
      
END SUBROUTINE matriz

SUBROUTINE termindep(X,Y,n,m,B)

  integer(4) n,m,k,i
  real(8), dimension(m) :: x,y
  real(8), dimension(0:n) :: B !!! INTENT(OUT),
  
  Do i=0,n
    B(i)=0
  end do  
  Do i=0,n
    Do k=1,m
      B(i)=B(i)+Y(k)*(X(k))**i
    end do
  end do       
  print*,'Los terminos independientes son:'
  Do i=0,n
    print *,B(i)
  end do
    
END SUBROUTINE termindep
      
END PROGRAM

!ELIPTICAS: d²U/dX²+d²U/dY²=0

!Ecuacion discreta que resuelve el sistema: -4*U(i,j)+U(i-1,j)+U(i+1,j)+U(i,j-1)+U(i,j+1)=0 SI h=k
                                            !U(i-1,j)-2*U(i,j)+U(i+1,j)+U(i,j-1)-2*U(i,j)+U(i,j+1)=0 SI h<>k
                                            !-------------------------- --------------------------
                                            !           h²                        k²   
!U es la funcion (puede ser T)
!SI NO LO CAMBIO SE HACE CON SOBRERELAJACION, CUIDADO!

Program Elipticas

 IMPLICIT NONE

 real(8), allocatable:: a(:,:), superior(:),inferior(:), derecha(:),izquierda(:), solucion(:),B(:), sol(:,:)
 real(8), parameter:: tol=0.001, xmax=10.0, ymax=20.0
 !real::puntas(4)
 integer:: n,p,q,i,j
 
 OPEN(2, FILE='elipticas.dat', STATUS='replace')

 p=5   !Cantidad de nodos horizontales, NO CUENTO LOS BORDES INICIALES (LOS CONOZCO)
 q=6      !Cantidad de nodos verticales, NO CUENTO LOS BORDES INICIALES (LOS CONOZCO)
 n=p*q    !Cantidad de nodos

allocate(a(n,n+1),superior(p),inferior(p),izquierda(q),derecha(q), solucion(n),B(n),sol(p+2,q+2))

!izquierda y derecha tienen q componentes componentes
!write(*,*) 'Ingrese las condiciones de contorno:'
!write(*,*) 'Puntas(arriba izquierda,arriba derecha,abajo izquierda,abajo derecha)'

!do i=1,4 !fijarse la forma
 !read(*,*) puntas(i)
!enddo

!Condiciones de contorno

izquierda=20.0
derecha=20.0
superior=100.0
inferior=20.0
 
 !Do i=1, p+2
   !superior(i)=5.0**(i)
 !end Do

!Armo matriz de relaciones entre nodos
a=0
a= armadomatriz(a,n,p,q,superior,inferior,derecha,izquierda)  !ARMA LA MATRIZ AMPLIADA
 
!Resuelvo la matriz con sobrerelajación. Cambiar w
 
!Resuelvo la matriz con método indirecto: Gauss Seidel
 
solucion= 0     

B=0 !inicializo el valor de B

!PASO LA FILA DE TERMINOS INDEPENDIENTES A UN VECTOR QUE LO LLAMO B
DO i=1,n
    B(i)=a(i,n+1)
END DO 

WRITE(*,*)' el VECTOR DE TERMINOS INDEPENDIENTES ES:' 
DO i=1,n      
   WRITE(*,*)B(i)
END DO 
  
IF (convergencia(a,n)) then

  CALL gaussseidel(a,B,solucion,n)
  
  WRITE(*,*) 'La solución es:'
  WRITE(*,*)
  
!La solucion deberia ser una matriz  
    
  DO i=1, n 
   WRITE(*,*) solucion(i)
  END DO 
  
     ELSE
     
     WRITE(*,*) 'Ahora la pivotearemos'
     WRITE(2,*) 'Ahora la pivotearemos'
     CALL pivoteoparcial (a,n)  
     write(*,*) 'La matriz a quedó'
     write(*,*)
     write(2,*) 'La matriz a quedó'
     write(2,*)
   
     do i=1,n 
         write(*,'(10F8.2)') a(i,:)  !TIENE FORMATO 10F8.2
     end do
     
     DO i=1,n+1  !escribe LA MATRIZ PIVOTEADA en la pantalla
         DO j=1,n+1
            Write(*,'(F10.5)',advance='NO') a(i,j)
            Write(2,'(F10.5)',advance='NO') a(i,j)
        END DO
     Write(*,*)
     Write(2,*)
     WRITE(2,*)
     END DO
   
     WRITE(*,*)
     CALL gaussseidel(a,B,solucion,n)
     WRITE(*,*) 'La solución es:'
     WRITE(*,*)

sol=0     
DO i=2,p
    sol(1,i)=superior(i-1)
END DO
DO i=2,p
    sol(q,1)=inferior(i)
END DO
DO i=1,q
    sol(i,p)=derecha(i)
END DO 
DO i=1,q
    sol(i,1)=izquierda(i)
END DO
     
DO i=1, p+2
   DO j=1, q+2        
  WRITE(*,'(F10.5)', ADVANCE='NO')sol(i,j)
   END DO
  WRITE(*,*)
END DO

WRITE(*,*)'LA SOLUCION ES:'
  DO i=1, n
     WRITE(*,*)solucion(i)
  END DO
 
END IF
 
 !CALL Graficador2D(n,p,q,superior,inferior,derecha,izquierda,solucion)

 DEALLOCATE(a,superior,inferior,izquierda,derecha, solucion)
 
!WRITE(*,*)'ESCRIBE SOLUCION COMO MATRIZ'

CLOSE(2)

CONTAINS

FUNCTION armadomatriz(a,n,p,q,superior,inferior,derecha,izquierda)
  
  real(8):: a(n,n+1),superior(p),inferior(p),derecha(q),izquierda(q),armadomatriz(n,n+1)
  integer::n,i,p,q,k,j

 !diagonal principal
  do i=1,n
   a(i,i) = -2  !HAY LA MISMA CANTIDAD DE ELEMENTOS QUE DE ECUACIONES (P*Q)
  end do

 !diagonal superior completa
  do i=1,n-p  
   a(i,i+p) = 1  !N-P ES LA CANTIDAD DE ELEMENTOS DE ESTA DIAGONAL
  end do

 !diagonal inferior completa
  do  i=n,p,-1
   a(i,i-p) = 1  !
  end do

 !diagonal superior incompleta
  do i=1, n-1
   if (mod(i,p)/=0) then
    a(i,i+1) = 0   
   end if
  end do

 !diagonal inferior incompleta
  do i=n,2,-1
   if (mod(i-1,p)/=0) then
    a(i,i-1) = 0   
   end if
  end do
  
 !terminos independientes
 
 a(:,n+1)=0.0  
  
  do i=1, p
  a(i,n+1) = a(i,n+1) - superior(i)
  end do

  do i=n, n-p, -1
   a(i,n+1) = a(i,n+1) - inferior(p-(n-i))
  end do

  do k=0, q-1
   a(1+k*p,n+1) = a(1+k*p,n+1) - izquierda(1+k)
  end do

  do k=1, q
   a(k*p,n+1) = a(k*p,n+1) - derecha(k)
  end do

  armadomatriz=a
  
WRITE(*,*)'lA MATRIZ AMPLIADA PARA RESOLVER EL SISTEMA ES:' 
WRITE(2,*)'lA MATRIZ AMPLIADA PARA RESOLVER EL SISTEMA ES:'
DO i=1,n+1  !escribe la matriz ampliada inicial en la pantalla
   DO j=1,n+1
      Write(*,'(F10.5)',advance='NO') a(i,j)
      Write(2,'(F10.5)',advance='NO') a(i,j)
   END DO
   Write(*,*)
   Write(2,*)
   WRITE(2,*)
END DO

!LA MATRIZ AMPLIADA QUEDA BIEN
  
END FUNCTION

FUNCTION convergencia(b, n)

  real (8) :: b(n,n), sumafila
  logical :: convergencia
  integer:: i,j,n

  convergencia=.true.

  i=1

  do while ((convergencia) .and. (i<=n))
   sumafila=0
   do j=1, n 
    sumafila=sumafila+abs(b(i,j))
   end do
   sumafila=sumafila-abs(b(i,i))
   if (sumafila >= abs(b(i,i)) ) then
    convergencia=.false.
    write(*,*) 'La matriz a no es convergente'
    write(*,*)
   end if
   i=i+1
  end do

 end function

!======================================================================

 subroutine pivoteoparcial (a,n)          !COMPLETA, sirve para Jacobi y Gauss Seidel
  real(8):: a(n,n+1), maxi, aux(n+1)
  integer:: i,j,n, fil

  do j=1,n-1    !n-1 porque el último no tiene con quien compararse
   maxi=0
   fil=0
   do i=j,n
    if (abs(a(i,j)) > maxi) then
     maxi=abs(a(i,j))
     fil=i
    end if
   end do
   if (fil /= j) then
    aux(:)= a(j,:)
    a(j,:)=a(fil,:) 
    a(fil,:)=aux(:)
    write (*,*) 'Se ha cambiado la fila',j,'por la fila',fil
   end if
  end do
  write(*,*)

 end subroutine

!======================================================================

SUBROUTINE GAUSSSEIDEL(a,B,X,n)

!subroutine gaussseidel (a,xs,n)
  
REAL(8) :: a(n,n), B(n), error1, x(n), resta(n), w, Xa(n), tol  !ahora a la uso como una matriz de nxn
INTEGER :: i,j,n, iter, maxiter

  x=0.0 !estimacion de la primera solucion
  w=1
  error1=1000
  iter=0
  maxiter=10000
  tol=0.0003
  
  DO WHILE ((error1>tol).AND.(iter<maxiter)) !!!!!! CAMBIAR ERROR QUE QUIERO
    
    Xa=x   !XA ES EL X DE LA ITERACION ANTERIOR Y X ES EL X DE LA ITERACION ACTUAL
    iter=iter+1
 
    DO i=1,n
        x(i)=b(i)
        DO j=1,i-1
             x(i)=x(i)-(a(i,j)*X(j)) !aca calcula las aproximaciones a la solucion final USANDO LAS INCOGNITAS YA CALCULADAS
        END DO 
        DO j=i+1,n
            x(i)=x(i)-(a(i,j)*X(j))
        END DO  
        X(i)=x(i)/a(i,i)
    END DO
 
error1=normavector(abs(Xa-X),n) !calcula el error como la medida 1do while (tol<error)   !((iter<itermax) .and. (tol<error)) !VER CONDICIONES DEL PROBLEMA
   
   !x=xs
   !do i=1, n
   ! xs(i)= a(i,n+1)   !Hace que el xs sea el vector de términos indep
   ! do j=1, i-1
   !  xs(i)= xs(i) - a(i,j)*x(j) 
   ! end do
   ! do j=i+1, n
   !  xs(i)=xs(i) -a(i,j)*x(j) 
   ! end do
   ! xs(i)= xs(i)/a(i,i)
   !end do
  
  !Sobrerelajación
  
  resta=x - xa
 
  x = xa + w*resta


! error= normavector(xs-x,n)/normavector(xs,n)
 
! iter= iter+1
  
  end do

  write(*,*) 'El numero de iteraciones fue de:', iter
  write(*,*)
  WRITE(*,*) 'El error es:' , error1 !el error es la division de dos normas

 end subroutine

!======================================================================

 function normavector (v, n)
  real (8) :: v(n), maxiv, normavector 
  integer :: i,n

  maxiv=-1

  do i=1, n 
   if (abs(v(i)) > maxiv) then
    maxiv= abs(v(i)) 
   end if
  end do

  normavector= maxiv

 end function
 
!======================================================================

 subroutine Graficador2D(n,p,q,superior,inferior,derecha,izquierda,solucion)
  integer n, p, q, i, j, k
  real(8) superior(p),inferior(p),derecha(q),izquierda(q),solucion(n),esq(4)
  real(8) x, y, h
  
  open (unit=3,file='temp.dat',status='replace')
  
  h = xmax/(p+1)
 !Esquina superior izquierda
  x = 0.0
  y = ymax
  esq(1) = (superior(1) + izquierda(1))/2.
  write(3,*) x,y,esq(1)  !TENIA FORMATO 3F15.5
  x = x + h
 !Borde superior
  do i=1, p
   write(3,*) x,y,superior(i)
   x = x + h
  end do
 !Esquina superior derecha
  esq(2) = (superior(1) + derecha(1))/2.
  write(3,*) x,y,esq(2)
  write(3,*)
  k = 1
 !Centro
  do i=1, q
   x = 0.0
   y = y - h
   write(3,*) x,y,izquierda(i)
   do j=1, p
    x = x + h
    write(3,*) x,y,solucion(k)
    k = k + 1
   end do
   x  = x + h
   write(3,*) x,y,derecha(i)
   write(3,*)
  end do
 !Esquina inferior izquierda
  y = y - h
  x = 0.
  esq(3) = (inferior(1) + izquierda(q))/2.
  write(3,*) x,y,esq(3)
 !Borde inferior
  do i=1, p
   x = x + h
   write(3,*) x,y,inferior(i)
  end do
 !Esquina inferior derecha
  x = x + h
  esq(4) = (inferior(p) + derecha(q))/2.
  write(3,*) x,y,esq(4)
  
  close(3, status='keep')
  call system ("gnuplot -persist 'Script2D.p'")
  
 end subroutine
 
end program Elipticas

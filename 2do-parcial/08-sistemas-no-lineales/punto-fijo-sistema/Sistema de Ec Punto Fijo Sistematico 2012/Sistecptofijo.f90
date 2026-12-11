PROGRAM Sistecpuntofijo

!Completar:
!           . Cantidad de ecuaciones 
!           . Funciones escritas como y= .... Para graficar y estimar la solución inicial. (Hasta dos ecuaciones)
!           . Ecuaciones igualadas a cero (calculoF)
!           . Jacobiano (Derivadas Parciales) (J)


  IMPLICIT NONE

! DECLARACION DE VARIABLES
INTEGER (4), parameter :: cantec =2

integer(4) maxiter, i, opc
real(8) cota
real(8), ALLOCATABLE :: Vant(:)


!if (cantec.le.2) then
! call graficar(cantec)
!endif

ALLOCATE(Vant(cantec))
print *,'Ingrese aproximaciones a las raices de cada una en orden'
Do i=1,cantec
 read *,Vant(i)
end do
print *,'Ingrese cota máxima de error'
read *,cota
print *,'Ingrese numero maximo de iteraciones'
read *,maxiter
 print *,'Indique como desea controlar las iteraciones'
 print *,'-1- Ingresando cota para //f(x1, x2, ..xn)//M'
 print *,'-2- Ingresando cota para //vi - vi-1//M'
 read *, opc
call PFsist(Vant,cantec,cota,maxiter)
  
CONTAINS

! SUBRUTINAS Y FUNCIONES INTERNAS


SUBROUTINE graficar(cantec)!SOLO SIRVE PARA 1 O 2 VARIABLES
real(8) a,b,h,x
real(8),dimension(cantec) :: F
integer cantec

OPEN(23,FILE='Grafptofijo.dat',STATUS='replace')
print *,'Ingrese los límites superior e inferior del intervalo para graficar'
read *,a,b
print *,'Ingrese el paso para graficar'
read *,h
x=a
F=y(x,cantec)
Do while ((x.ge.a).and.(x.le.b))
 write(23,'(3F10.5)',advance='no') x,F(1),F(2)
 write(23,*)
 x=x+h
 F=y(x,cantec)
end do
CLOSE (23,STATUS='KEEP')
print *,'EL grafico de la funcion es '
CALL SYSTEM ("gnuplot -persist 'grafico.p'")

end subroutine graficar
 
FUNCTION y(x,cantec)
real(8) x
integer cantec
real(8),DIMENSION(cantec)::y

y(1)=sqrt(4-x*x)
y(2)=1.-exp(x)

end function y

FUNCTION normavec(V,cantec)
 
 integer(4) cantec,i
 real(8) maxi,normavec
 real(8), DIMENSION(cantec) :: V
 
 maxi=-1
 Do i=1,cantec 
   If (abs(V(i)).gt.maxi) then
     maxi=abs(V(i))
   end if
 end do
 normavec=maxi
 
END FUNCTION normavec


SUBROUTINE escrmatriz(filas,columnas,mat)
integer(4) i, j, filas, columnas
real(8), dimension(filas,columnas) :: mat

Do i=1,filas
 Do j=1,columnas
  write(*, '(f20.10)', advance='no')mat(i,j)
 end do
  write(*,*)
end do 

end subroutine escrmatriz

subroutine escrvec(V,n)
integer(4)i,n
real(8), dimension(n) :: v

Do i=1,n
  write(2, '(f20.10)', advance='no')v(i)
end do
write(2,*)

end subroutine escrvec

FUNCTION calculoF(V,cantec)

integer cantec
real(8), DIMENSION(cantec) :: calculoF,V  

calculoF(1)=4-V(1)**2-V(2)**2
calculoF(2)=1-exp(V(1))-V(2)
!calculoF(3)=exp(-V(1)*V(2))+20.*V(3)+(10.*3.14159-3.)/3.
!calculoF(4)= 
!calculoF(4)= 

END FUNCTION calculoF

FUNCTION J(V,cantec)

integer(4) cantec
real(8),dimension(cantec,cantec) :: J
real(8),dimension(cantec) :: V
 
J(1,1)=-2*V(1)
J(1,2)=-2*V(2)
!J(1,3)=V(2)*sin(V(2)*V(3))
J(2,1)=-exp(V(1))
J(2,2)=-1
!J(2,3)=cos(V(3))
!J(3,1)=-V(2)*exp(-V(1)*V(2))
!J(3,2)=-V(1)*exp(-V(1)*V(2))
!J(3,3)=20.

END FUNCTION J

FUNCTION normaM(A,orden)

  integer(4) orden,i,j
  real(8), DIMENSION(orden,orden) :: A
  real(8) suma,maxi,normaM
  
  maxi=0
  Do i=1,orden
    suma=0
    Do j=1,orden
      suma=suma+abs(A(i,j))
    end do
    If (suma.gt.maxi) then
      maxi=suma
    end if
  end do      
  normaM=suma
  
END FUNCTION normaM

SUBROUTINE inversion(A1,A,orden,vecsol)

integer orden,i,j
real(8), DIMENSION (orden,orden) :: vecsol,A1 !A1=J matriz no ampliada
real(8), DIMENSION (orden,orden+orden), INTENT (OUT) :: A !A=Jampliada matriz ampliada (con los conjuntos solucion)

do i=1,orden
  do j=1,orden
   A(i,j)=A1(i,j)
  enddo
enddo

 
 Do j=1,orden
   Do i=1,orden
     if (j==i) then
      A(i,orden+j)=1
     else
      A(i,orden+j)=0
     endif
   end do
 end do

call gaussjordan(A,orden,orden)
call solgaussjordan(A,orden,orden,vecsol)
 
 END SUBROUTINE inversion
 
SUBROUTINE gaussjordan(A,orden,conjsol)

 integer(4) orden,i,fila,conjsol
 real(8), DIMENSION (orden,orden+conjsol) :: A
 
 print*,' '!sino no anda
 Do i=1,orden
   call pivoteo(A,orden,i,conjsol)
   If (A(i,i).ne.0) then !triangulacion superior
     A(i,i+1:)=A(i,i+1:)/A(i,i)
     A(i,i)=1
   end if
   Do fila=i+1,orden
     A(fila,i+1:)=A(fila,i+1:)-A(i,i+1:)*A(fila,i)
     A(fila,i)=0
   end do
   Do fila=1,i-1
     A(fila,i+1:)=A(fila,i+1:)-A(i,i+1:)*A(fila,i)
     A(fila,i)=0
   end do
 end do
 END SUBROUTINE gaussjordan
 
 SUBROUTINE solgaussjordan(A,orden,conjsol,vecsol)
 
 integer(4) orden,i,iter,conjsol
 real(8), DIMENSION (orden,orden+conjsol) :: A
 real(8), DIMENSION(orden,conjsol) :: vecsol
 
 print*,' '!sino no anda
 Do iter=1,conjsol
   Do i=1,orden
     vecsol(i,iter)=A(i,orden+iter)!/A(i,i) no hace falta todos valen 1
   end do
 end do    
 
 END SUBROUTINE solgaussjordan

SUBROUTINE pivoteo(A,orden,k,conjsol) !k es la fila a la cual vamos a pivotear
 integer(4) orden,k,f,j,elem,final,conjsol,i
 real(8), dimension (orden,orden+conjsol) :: A
 real(8), dimension (orden+conjsol) :: aux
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
   final=orden+conjsol
   do i=1,final
   aux(i)=A(j,i)
   A(j,i)=A(elem,i)
   A(elem,i)=aux(i) 
   enddo
   if(maxi==0) then
   print*,'pivote nulo'
   end if
END SUBROUTINE pivoteo

SUBROUTINE PFsist(Vant,cantec,cota,maxiter)

integer(4) cantec,i,iter,maxiter
real(8),DIMENSION(cantec,cantec) :: Jac,inversa
real(8),DIMENSION(cantec,cantec+cantec) :: Jampliada
real(8), DIMENSION(cantec) :: V,Vant,F,S
real(8) cota, c

OPEN(2,FILE='PFsist.dat',STATUS='REPLACE')
 
  Jac=J(Vant,cantec)       
  call escrvec(Vant,cantec)
  call inversion(Jac,Jampliada,cantec,inversa)
  F=calculoF(Vant,cantec)
  V=Vant-matmul(inversa,F)
  call escrvec(V,cantec)
  F=calculoF(V,cantec)
  iter=1
  
  SELECT CASE (opc)
  CASE (1)
     c = normavec(F,cantec)
     Do while ((c.gt.cota) .and. (iter.lt.maxiter)) 
        Vant=V
 
       V=Vant-matmul(inversa,F)
       call escrvec(V,cantec)
       F=calculoF(V,cantec)
       
       c = normavec(F,cantec)
       iter=iter+1
     end do 
     
  CASE (2)
        c= normavec (V - Vant, cantec)
     Do while ((c.gt.cota) .and. (iter.lt.maxiter)) 
        Vant=V
 
        V=Vant-matmul(inversa,F)
        call escrvec(V,cantec)
        F=calculoF(V,cantec)
        
        c= normavec (V- Vant, cantec)
        iter=iter+1
     end do 
     
 END SELECT

 
  print *,'Los valores mas aproximados son'
  Do i=1,cantec
    print *,V(i)
  end do
  print *,'EL error de las funciones es ' ! Es la espcializacion de las raices obtenidas en F(X)
  SELECT CASE (opc)
    CASE (1)
       S=calculoF(V,cantec)
       Do i=1,cantec
         print *,S(i)
       end do
       write (*,*) "La norma M del conj obtenido es ", normavec (S, cantec)
       
    CASE (2)
       S=calculoF(V,cantec)
       Do i=1,cantec
         print *,S(i)
       end do
       write (*,*) "La norma M para conj obtenido es ", c     
  End Select
   
       print*,'La cantidad de iteraciones es ', iter
       
       !write (*,*) "La matriz LAMBDA es "
       !escrmatriz (cantec, cantec, inversa)
CLOSE(2,STATUS='KEEP')

END SUBROUTINE PFsist

END PROGRAM Sistecpuntofijo

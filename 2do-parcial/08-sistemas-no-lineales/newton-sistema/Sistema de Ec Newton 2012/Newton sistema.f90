PROGRAM Newtonsistema

  IMPLICIT NONE
  
!PARA USAR CAMBIAR cantidad ec,FUNCION Y JACOBIANO AL QUE CORRESPONDA!!!
!!!!!!!!!!!!!!!!!EL ERROR SE CONTROLA CON //F(X)// M!!!!!!!!!!!!!!!!!!!! 

! DECLARACION DE VARIABLES
integer(4), parameter :: cantec = 2
integer(4) maxiter, i
real(8) cota
real(8), ALLOCATABLE :: Vant(:),V(:)
! SECCION EJECUTABLE
!call SYSTEM ("gnuplot -persist")

allocate (Vant(cantec))
allocate (V(cantec))
print *,'Ingrese aproximaciones a las raices de cada una en orden x,y,z..'
Do i=1,cantec
 read *,Vant(i)
end do
print *,'Ingrese cota máxima de error'
read *,cota
print *,'Ingrese numero maximo de iteraciones'
read *,maxiter
print*, '____________________________________'
call Newtonsist(Vant,cantec,cota,maxiter)
  
CONTAINS

! SUBRUTINAS Y FUNCIONES INTERNAS
FUNCTION calculoF(V,cantec)

integer(4) cantec
real(8), DIMENSION(cantec) :: calculoF,V

calculoF(1)=4-V(1)**2-V(2)**2
calculoF(2)=1-exp(V(1))-V(2)
!calculoF(3)=
END FUNCTION calculoF

FUNCTION Jacobiano(V,cantec)
integer(4) cantec
real(8),dimension(cantec,cantec) :: Jacobiano
real(8),dimension(cantec) :: V
Jacobiano(1,1)=-2*V(1)
Jacobiano(1,2)=-2*V(2)
!Jacobiano(1,3)=2*V(3)
Jacobiano(2,1)=-exp(V(1))
Jacobiano(2,2)=-1.
!Jacobiano(2,3)=V(1)*V(2)
!Jacobiano(3,1)=1.
!Jacobiano(3,1)=1.
!Jacobiano(3,3)=-2*V(3)
END FUNCTION Jacobiano
 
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

FUNCTION normaM(A,cantec)
  integer(4) cantec,i,j
  real(8), DIMENSION(cantec,cantec) :: A
  real(8) suma,maxi,normaM
  maxi=0
  Do i=1,cantec
    suma=0
    Do j=1,cantec
      suma=suma+abs(A(i,j))
    end do
    If (suma.gt.maxi) then
      maxi=suma
    end if
  end do      
  normaM=suma
END FUNCTION normaM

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

SUBROUTINE pivoteo(amp,cantec,k)
integer(4) cantec,k,f,j,elem
 real(8), dimension (cantec,cantec+1) :: amp
 real(8), dimension (cantec+1) :: aux
 real(8) maxi
 real(8), dimension(cantec,cantec) :: A
   j=k !le pasa la posicion del elemento de la diagonal a analizar
   maxi=A(k,k)
   elem=j
   Do f=j+1,cantec !analiza a partir de la fila hacia abajo
     If ((abs(amp(f,j))).gt.maxi) then
        maxi=abs(amp(f,j))
        elem=f           !guarda el numero de fila
     end if
   end do
   aux=amp(j,:)
   amp(j,:)=amp(elem,:)
   amp(elem,:)=aux
END SUBROUTINE pivoteo 

SUBROUTINE gaussjordan(amp,cantec)
 integer(4) cantec,i,fila
 real(8), DIMENSION (cantec,cantec+1) :: amp
 Do i=1,cantec
   call pivoteo(amp,cantec,i)
   If (amp(i,i).ne.0) then !triangulacion superior
     amp(i,i+1:)=amp(i,i+1:)/amp(i,i)
     amp(i,i)=1
   end if
   Do fila=i+1,cantec
     amp(fila,i+1:)=amp(fila,i+1:)-amp(i,i+1:)*amp(fila,i)
     amp(fila,i)=0
   end do
   Do fila=1,i-1
     amp(fila,i+1:)=amp(fila,i+1:)-amp(i,i+1:)*amp(fila,i)
     amp(fila,i)=0
   end do
 end do
 END SUBROUTINE gaussjordan

SUBROUTINE solgaussjordan(amp,cantec,x)
integer(4) cantec,i
 real(8), DIMENSION (cantec,cantec+1) :: amp
 real(8), DIMENSION (cantec) :: x
! print*, ' '                                    !sino no anda
   Do i=1,cantec
     x(i)=amp(i,cantec+1)
   end do   
END SUBROUTINE solgaussjordan

SUBROUTINE Newtonsist(Vant,cantec,cota,maxiter)
 integer(4) cantec,i,iter,maxiter,p
 logical otro
 real(8),DIMENSION(cantec,cantec) :: J
 real(8),DIMENSION(cantec,cantec+1) :: amp
 real(8), DIMENSION(cantec) :: V,Vant,S,F
 real(8) cota
 OPEN(2,FILE='Newtonsist.dat',STATUS='REPLACE')
 otro=.true.
 Do while (otro)
  J=Jacobiano(Vant,cantec)
  If (normaM(J,cantec).ne.0) then
    print*, 
    print *,'La matriz es inversible'
    otro=.false.
  ELSE
    print *,'Elija un nuevo conjunto de aproximaciones a la raiz, la matriz es no inversible'
    Do i=1,cantec
      read *,Vant(i)
    end do
  end if
 end do        
 call escrvec(Vant,cantec)
 amp=0
 do i=1,cantec
  do p=1,cantec
  amp(i,p)=J(i,p)
  end do
 end do  
 F=calculoF(Vant,cantec)
 do i=1,cantec
   amp(i,cantec+1)=-1.*F(i)
 end do
 print*,
 print*,'_______________________________'
 print*, 'El Jacobiano es'
 print*,
 do i=1,cantec
  do p=1,cantec
    write(*,'(2f20.10)', advance='no') J(i,p)
  end do
  write(*,*) 
 end do  
write(*,*)
print*, 'Los términos independientes son'      !!!!!Los terminos independientes son -calculoF en el punto 
do i=1,cantec
     write(*,'(f20.10)') -1.*F(i)
end do
print*,
write(*,*)
print*, 'El Jacobiano ampliado con los términos independientes es' 
do i=1,cantec
  do p=1,cantec+1
    write(*,'(3f20.10)', advance='no') amp(i,p)
  end do
  write(*,*) 
end do  
write(*,*)
print*,'_______________________________'
print*,   
V=Vant
iter=0
F=calculoF(Vant,cantec)
Do while ((normavec(F,cantec).gt.cota) .and. (iter.lt.maxiter)) 
 call gaussjordan(amp,cantec)
 call solgaussjordan(amp,cantec,S)
 print*, "Vector S"
 call escrvec(S,cantec)
 V=S+Vant
 iter=iter+1
 J=Jacobiano(V,cantec)
 call escrvec(V,cantec)
 F=calculoF(V,cantec)
 do i=1,cantec
  do p=1,cantec
   amp(i,p)=J(i,p)
  end do
 end do  
 do i=1,cantec
   amp(i,cantec+1)=-1.*F(i)
 end do

 print*,'_______________________________'
 print*, 'El Jacobiano es'
 print*,
 do i=1,cantec
  do p=1,cantec
    write(*,'(2f20.10)', advance='no') J(i,p)
  end do
  write(*,*) 
 end do  
 write(*,*)
 print*, 'Los términos independientes son'      !!!!!Los terminos independientes son -calculoF en el punto 
 do i=1,cantec
     write(*,'(f20.10)') -1.*F(i)
 end do
 print*,
 write(*,*)
 print*, 'El Jacobiano ampliado con los términos independientes es' 
 do i=1,cantec
  do p=1,cantec+1
    write(*,'(3f20.10)', advance='no') amp(i,p)
  end do
  write(*,*) 
 end do  
 write(*,*)
 print*,'_______________________________'
 print*,   
 
 Vant =V


end do 
print *,
print *,'Los valores mas aproximados son'
Do i=1,cantec
  print *,V(i)
end do
F=calculoF(V,cantec)
print*,
print *,'El error de las funciones es '

Do i = 1, cantec
 print*, 'f', i ,' (x,y,z)',F(i)      
 print*,
End Do

print *,
print *,'El número de iteraciones es',iter
CLOSE(2,STATUS='KEEP')
END SUBROUTINE Newtonsist

END PROGRAM


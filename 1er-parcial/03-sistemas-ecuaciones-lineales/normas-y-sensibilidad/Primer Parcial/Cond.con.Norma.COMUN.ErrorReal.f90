PROGRAM propiedades

  IMPLICIT NONE

integer,parameter :: dim=5
real(8) A(dim,dim*2),ap(dim,dim*2),b(dim),bp(dim),x(dim),xp(dim), nc, ai(dim,dim),e, cota, vm

!Matriz A original

 A(1,1)=98.;     A(1,2)=9.;      A(1,3)=2.;      A(1,4)=1.;    A(1,5)=0.5;
 A(2,1)=11. ;    A(2,2)=118. ;     A(2,3)=9. ;  A(2,4)=4. ;   A(2,5)=0.88 ;
 A(3,1)=27.;     A(3,2)=27.;     A(3,3)=85.;     A(3,4)=8.;     A(3,5)=2.;
 A(4,1)=1.;      A(4,2)=3.;    A(4,3)=17. ;    A(4,4)=142.;    A(4,5)=25.;
 A(5,1)=2.;     A(5,2)=4.;      A(5,3)=7. ;     A(5,4)=17.;     A(5,5)=118.

!Matriz A perturbada
Ap(1,1)=6.
Ap(1,2)=6.
Ap(1,3)=3.00001
Ap(2,1)=10.
Ap(2,2)=8.
Ap(2,3)=4.00003
Ap(3,1)=6.
Ap(3,2)=4.
Ap(3,3)=2.00002

!Vector x Original
x(1)=1.
x(2)=3.
x(3)=2.

!Vector x Perturbado
xp(1)=1.
xp(2)=4.
xp(3)=0.

!Vector b Original
b(1)=30.00002
b(2)=42.00006
b(3)=22.00004

!Vector b Perturbado
bp(1)=30.
bp(2)=42.
bp(3)=22.

call ncond(a,ai,nc)
call errorrel(e,x,xp)
call cotaerrorrel(a,ap,nc,cota,b,bp)
call posiblepertua(ai,vm)

CONTAINS

Subroutine ncond(A,Ai,nc)
real(8) A(dim,dim*2),Ai(dim,dim),aux(dim,dim*2),NC
integer i,j

aux=a
Do i=1,dim
  Do j=dim+1,dim*2
     If (i==j-dim) then
        aux(i,j)=1
     else
        aux(i,j)=0
     end if
  end do
end do
Do i=1,dim-1
   Aux(i,:)=aux(i,:)/aux(i,i)
   Do j=i+1,dim
      Aux(j,:)=Aux(j,:)-Aux(i,:)*Aux(j,i)
   end do
end do
Aux(dim,:)=Aux(dim,:)/Aux(dim,dim)
Do j=dim,2,-1
   Do i=j-1,1,-1
      Aux(i,:)=Aux(i,:)-Aux(j,:)*Aux(i,j)
   end do
end do

Do i=1,dim
   Do j=dim+1,dim*2
      Ai(i,j-dim)=Aux(i,j)
   end do
end do

do i=1,dim
   do j=1, dim
   write(*,'(F20.9)',advance='no')ai(i,j)
   end do
   write(*,*)' '
end do
WRITE(*,*)'La norma M de A'
WRITE(*,'(F20.9)') norma(a)
WRITE(*,*)'La norma M de AI' 
WRITE(*,'(F20.9)') norma(Ai)
nc=(norma(a)*norma(Ai))

write(*,*)'El número de condición es' 
write(*,'(F20.9)')nc

end subroutine ncond

Real Function norma(a)
real(8) a(dim,dim*2)

norma=(maxval(abs(a)))
end function norma

subroutine errorrel(e,x,xp)
real(8) xp(dim),x(dim),e

xp=xp-x

e=normavec(xp)/normavec(x)

write(*,*)'Error relativo:'
write(*,'(F20.8)')e

end SUBROUTINE errorrel

real function normavec(v)
real(8) v(dim)
integer i

normavec=0
Do i=1,dim
   If (abs(v(i))>normavec) then
      normavec=abs(v(i))
   end if
end do

end function normavec

subroutine cotaerrorrel(a,ap,nc,cota,b,bp)
real(8) b(dim),bp(dim),cota,a(dim,dim*2),ap(dim,dim*2),nc

cota=(nc/(1-nc*(norma(ap-a)/norma(a))))*((normavec(bp-b)/normavec(b))+(norma(ap-a)/norma(a)))

write(*,*)'Cota error relativo'
write(*,'(F20.9)')cota

end subroutine cotaerrorrel

subroutine posiblepertua(ai,vm)
real(8) ai(dim,dim),vm

vm=1/norma(ai)

write(*,*)'Valor máximo de perturbación'
write(*,'(F20.9)')vm

end subroutine posiblepertua

END PROGRAM propiedades

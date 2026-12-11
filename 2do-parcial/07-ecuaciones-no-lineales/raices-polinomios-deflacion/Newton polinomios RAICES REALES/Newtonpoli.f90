PROGRAM Newtonpolinomio

  IMPLICIT NONE

! DECLARACION DE VARIABLES
real(8), ALLOCATABLE :: coef(:)
real(8) cota,raiz1
integer(4) grado,maxiter,i

print *,'Ingrese el grado del polinomio'
read *,grado

ALLOCATE(coef(0:grado))
!print *,'Ingrese los coeficientes del polinomio comenzando por el coef. principal.'
!Do i=0,grado
 ! read *,coef(i)
!end do
coef(0)=1.
coef(1)=-28.002
coef(2)=322.
coef(3)=-1960.
coef(4)=6769.
coef(5)=-13132.
coef(6)=13068.
coef(7)=-5040
call grafico
print *,'Ingrese cota máxima de error'
read *,cota
do i=1,grado
print*,'Para la raiz',i

print *,'En base al grafico escriba una estimacion de la raiz'
read *,raiz1

print *,'Ingrese numero maximo de iteraciones'
read *,maxiter

  call newtonpoli(coef,grado,raiz1,cota,maxiter)

Print *,
enddo  
! SECCION EJECUTABLE

CONTAINS

! SUBRUTINAS Y FUNCIONES INTERNAS
FUNCTION poli(x,grado,coef)

 real (8) x,poli
 integer(4) grado,k
 real(8), DIMENSION(0:grado) :: coef
 
 poli=0
 Do k=0,grado
   poli=poli+coef(k)*(x**(grado-k))
 end do
 
END FUNCTION poli
 
SUBROUTINE grafico
 
 real(8) xi,xf,h,i

OPEN(2,FILE='GrafNewtonpoli.dat',STATUS='replace')
print *,'Ingrese x inicial y final para graficar'
read *, xi,xf
print *,'Indique a que paso desea graficar'
read *,h
i=xi
Do while ((i.ge.xi).and.(i.le.xf))
   write(2,'(2F10.5)',advance='no') i,poli(i,grado,coef)
   write(2,*)
   i=i+h
end do
CLOSE (2,STATUS='KEEP')
print *,'EL grafico de la funcion es '

CALL SYSTEM ("gnuplot -persist 'myScript.p'")

END SUBROUTINE grafico

SUBROUTINE newtonpoli(coef,grado,raiz1,cota,maxiter)

 integer(4) iter,maxiter,i,grado
 real(8), DIMENSION(0:grado) :: coef,coef2
 real(8) xant,x,raiz1,cota,resto1,resto2
 
 OPEN (2,FILE='Newtonpoli.dat',STATUS='REPLACE')
 xant=raiz1
 write(2,'(F15.5)') xant
 iter=1
 x=1000
 coef2(0)=coef(0)
 Do while ((iter.lt.maxiter).and. ((abs(poli(x,grado,coef)).gt.cota)))
   Do i=1,grado
     coef2(i)=coef2(i-1)*xant+coef(i)
   end do
   resto1=coef2(grado)
   Do i=1,grado-1  
     coef2(i)=coef2(i-1)*xant+coef2(i)
   end do
   resto2=coef2(grado-1)
   x=xant-resto1/resto2
   write(2,'(F15.5)') x
   xant=x
   iter=iter+1
 end do  
 CLOSE(2,STATUS='KEEP')
 print *,'LA raiz mas aproximada es ',x
 print *,'El error es ',poli(x,grado,coef)
 
END SUBROUTINE newtonpoli 

END PROGRAM


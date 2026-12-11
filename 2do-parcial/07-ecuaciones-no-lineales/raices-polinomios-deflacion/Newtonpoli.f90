PROGRAM Newtonpolinomio

IMPLICIT NONE

!DECLARACION DE VARIABLES
REAL(8), ALLOCATABLE :: coef(:)
REAL(8) cota,raiz1,a,b
INTEGER(4) grado,maxiter,i

grado=2

ALLOCATE(coef(0:grado))

coef(0)=3.0                       !Ingrese los coeficientes del polinomio comenzando por el coef. principal
coef(1)=0.0                       !coef(0) es el q mult x**n (el x mas gde)
coef(2)=-1.0
!coef(3)=0.0
!coef(4)=0.0
!coef(5)=-1.0
!coef(6)=-1.0

call grafico

cota=0.00005

do i=1,grado

print*,'Para la componente',i
print *,'Ingrese los limites del intervalo a,b'
read *,a,b
print *,'En base al grafico escriba una estimacion de la raiz'
read *,raiz1
print *,'Ingrese numero maximo de iteraciones'
read *,maxiter

If (poli(a,grado,coef)*poli(b,grado,coef).lt.0) then
  call newtonpoli(coef,grado,raiz1,cota,maxiter)
end if

end do  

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
 END DO  
 
 CLOSE(2,STATUS='KEEP')
 
 WRITE(*,*) 'La raiz mas aproximada es ',x
 WRITE(*,*) 'El error es ',poli(x,grado,coef)
 
END SUBROUTINE newtonpoli 

END PROGRAM


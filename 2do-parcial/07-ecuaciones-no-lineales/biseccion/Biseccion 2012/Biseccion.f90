PROGRAM BISECCION

  IMPLICIT NONE

! DECLARACION DE VARIABLES
real(8) a,b,cota
integer(4) i,maxiter,raices
! SECCION EJECUTABLE
call grafico
print *, 'Ingrese cantidad de ra�ces observadas'
read *, raices
do i=1,raices
print *, '__________________________________________'
print *
print *, 'Ra�z ' ,i
print *, 'Ingrese l�mite inferior y superior del intervalo'
read *, a,b
print *,'Ingrese cota m�xima de error'
read *,cota
print *,'Ingrese numero maximo de iteraciones'
read *,maxiter
If (func(a)*func(b).lt.0) then 
   call algoritmobisec(a,b,cota,maxiter)
  else
   print *,'Hay un nro. par de raices o no existe raiz'
end if
end do  

CONTAINS

! SUBRUTINAS Y FUNCIONES INTERNAS
FUNCTION func(x)
 
 real(8) x,func

 func=8 - 4.5*(x - sin(x)) !================COMPLETAR VOS================
 
END FUNCTION func 

SUBROUTINE intervalo(a,b)

  real(8) a,b,xmedio,valora,valorx
  
  xmedio=(a+b)/2.0
  valora=func(a)
  valorx=func(xmedio)
  If ((valora*valorx).lt.0) then
     b=xmedio
   else
     a=xmedio
  end if
  
END SUBROUTINE intervalo

SUBROUTINE algoritmobisec(a,b,cota,maxiter)

 real(8) a,b,cota,valor,m
 integer(4) iter,maxiter
   
 OPEN (UNIT=2,FILE='Biseccion.dat', STATUS='REPLACE')
 write(2,'(3F10.5)',advance='no') a,b,(a+b)/2
 write(2,*)
  iter=1
 m=(a+b)/2.         
 Do while ((abs(a-m).gt.cota).and.(iter.le.maxiter)) !seria lo mismo hacer abs(b-m)
   write(2,'(2F10.5)',advance='no') a,b
   write(2,*)
   call intervalo(a,b)
   m=(a+b)/2.
   iter=iter+1
 end do
 write(2,'(2F30.15)',advance='no') a,b
 print *
 print *,'La ra�z m�s aproximada es ',m
 valor=abs(func(m))
 print * 
 print *,'El error en y es'
 print *, valor
print *,'El error en x es'
print *, abs(a - m)
 print *
 print *,'El n�mero de iteraciones es '
 print*,iter
 CLOSE(2,STATUS='KEEP')

END SUBROUTINE algoritmobisec 

SUBROUTINE grafico
 
 real(8) xi,xf,h,i

OPEN(2,FILE='Grafbisec.dat',STATUS='replace')
print *,'Ingrese el intervalo [xinicial,xfinal] para graficar'
read *, xi,xf
print *,'Indique a que paso desea graficar'
read *,h
i=xi
Do while ((i.ge.xi).and.(i.le.xf))
   write(2,'(2F10.5)',advance='no') i,func(i)
   write(2,*)
   i=i+h
end do
CLOSE (2,STATUS='KEEP')
print *,'El gr�fico de la funci�n es '
CALL SYSTEM ("gnuplot -persist 'myScript.p'")

END SUBROUTINE grafico
          
END PROGRAM


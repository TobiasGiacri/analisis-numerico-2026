PROGRAM BISECCION !modificar valores semilla, cota,maxiter,funcion,pasoe intervalos del grafico

  IMPLICIT NONE

! DECLARACION DE VARIABLES
real(8) a,b,cota
integer(4) maxiter
! SECCION EJECUTABLE
call grafico
a=1. !límite inferior y superior del intervalo(valores semilla)'
b=10.
cota=0.001!cota de error
maxiter=1000  !'Ingrese numero maximo de iteraciones'

If (func(a)*func(b).lt.0) then 
   call algoritmobisec(a,b,cota,maxiter)
  else
   print *,'Hay un nro. par de raices o no existe raiz'
end if    

CONTAINS

! SUBRUTINAS Y FUNCIONES INTERNAS
FUNCTION func(x)
 
 real(8) x,func
 real(8) e
 e = 2.7182818284
 func= log(x)*cos(x)
 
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
  write(2,'(5A10)',advance='no') 'iter','a','b','(a+b)/2','error y'
  iter=1
  write(2,*) 
  m=(a+b)/2.         
 Do while ((abs(a-m).gt.cota).and.(iter.le.maxiter)) !seria lo mismo hacer abs(b-m)
  
   call intervalo(a,b)
   m=(a+b)/2.
   iter=iter+1
   valor=abs(func(m))
   write(2,'(1I10)',advance='no') iter
   write(2,'(4F10.5)',advance='no')a,b,m,valor
   write(2,*)
 end do
 
 print *,'La raiz mas aproximada es ',m
 valor=abs(func(m))
 print *,'El error en y es'
 print *, valor
 print*,iter
 CLOSE(2,STATUS='KEEP')

END SUBROUTINE algoritmobisec 

SUBROUTINE grafico
 
 real(8) xi,xf,h,i

OPEN(2,FILE='Grafbisec.dat',STATUS='replace')
xi=0.1!'Ingrese x inicial y final para graficar'
xf=10.
h=0.1!'Indique a que paso desea graficar'
i=xi
Do while ((i.ge.xi).and.(i.le.xf))
   write(2,'(2F10.5)',advance='no') i,func(i)
   write(2,*)
   i=i+h
end do
CLOSE (2,STATUS='KEEP')
print *,'EL grafico de la funcion es '
CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script.p")

END SUBROUTINE grafico
          
END PROGRAM


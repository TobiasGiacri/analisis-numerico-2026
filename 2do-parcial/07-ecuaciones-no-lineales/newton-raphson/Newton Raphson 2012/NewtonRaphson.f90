PROGRAM G4E4a
  IMPLICIT NONE
real(8) cota,raizaprox,a,b
integer(4) grado, opc

!!!!!!!!!!!!!!!!!!!!!!!!!!Cambiar funcion y derivada!!!!!!!!!!!!!!!!!!!
!!!!!!!!!Devuelve informacion de cada iteracion en Newtonpoli.dat!!!!!!

grado=1
call grafico
print *,'Indique como desea controlar las iteraciones'
print *,'-1- Ingresando cota para /f(x i)/'
print *,'-2- Ingresando cota para /x i+1 - xi/'
read *, opc

print *,'Ingrese cota máxima de error'
read *,cota
print *, '________________________________________________________'
print *,
print *,'Ingrese los limites del intervalo a,b'
read *,a,b
print *,'En base al grafico escriba una estimacion de la raiz'
read *,raizaprox
If (poli(a)*poli(b) < 0) then
 call newtonraphson
end if
print *, '________________________________________________________'

CONTAINS

FUNCTION poli(x)
real (8) x,poli
 poli= x* exp (x) -1
END FUNCTION poli

FUNCTION derivada(x)
real (8) x,derivada
 derivada= exp(x)+ x*exp(x)
END FUNCTION derivada
 
SUBROUTINE grafico
real(8) xi,xf,h,i
OPEN(2,FILE='GrafNewtonpoli.dat',STATUS='replace')
print *,'Ingrese x inicial y final para graficar'
read *, xi,xf
print *,'Indique a que paso desea graficar'
read *,h
i=xi
Do while ((i.ge.xi).and.(i.le.xf))
 write(2,'(3F15.5)',advance='no') i,poli(i),derivada(i)
 write(2,*)
 i=i+h
end do
CLOSE (2,STATUS='KEEP')
CALL SYSTEM ("gnuplot -persist 'graf2.p'")
END SUBROUTINE grafico

Subroutine newtonraphson
  real (8) x,xant, t, e
  integer maxiter,iter
  
  print *,'Ingrese número máximo de iteraciones'
  read *,maxiter
  OPEN (2,FILE='Newtonpoli.dat',STATUS='REPLACE')
  
  iter=0
  xant=raizaprox
  write(2,'(F15.5)') xant
  print*,
  
  If (derivada(a) < derivada (b))  then
     t = a
  else
     t = b
  end if
  if (((abs(poli(t)))/(abs(derivada(t)))) <= (b-a)) then
     print*, 'La tangente intersecta en el intervalo'
  else
     print*, 'TANGENTE FUERA DEL INTERVALO!!!!!!!!!!!!!!!!!!'
  end if
  
  e = 2.*cota
 do while ((iter < maxiter) .and. (e > cota))
   x=xant-(poli(xant)/derivada(xant))
   SELECT CASE (opc)
   CASE (1)
       e = abs(poli(x))
   CASE (2)
       e = abs(x- xant)
   END SELECT
   write(2,'(2F15.5)') x, e
   xant=x
  iter=iter+1
 end do
 
 
CLOSE(2,STATUS='KEEP')

print *,
print *,'La raíz más aproximada es ',x
print *,
   SELECT CASE (opc)
   CASE (1)
     print *,'La función en el punto es ',poli(x)
   CASE (2)
      print *,'La función en el punto es ',poli(x)
      print *,
      print *,'El valor de /x i+1 -xi/ es ',e
   END SELECT

print *,
print *, 'El número de iteraciones es ', iter
END SUBROUTINE newtonraphson 

END PROGRAM G4E4a

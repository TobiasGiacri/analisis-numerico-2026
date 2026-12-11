PROGRAM newtonsens
real(8) cota,raizaprox,grado,a,b,prod

!!!!!!!!!!!!!!!CAMBIAR GRADO, FUNCION Y DERIVADA!!!!!!!!!!!!!!!!!!!!!!!
grado=5
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
call grafico
print *,'Ingrese cota máxima de error'
read *,cota
print *, '________________________________________________________'
print *,
print *,'Ingrese los limites del intervalo a,b'
read *,a,b
print *,'En base al grafico escriba una estimacion de la raiz'
read *,raizaprox
!prod =poli(a)*poli(b)
print*, prod
If (poli(a)*poli(b) < 0) then
 call newtonraphson
end if
print *, '________________________________________________________'

CONTAINS

FUNCTION poli(x)
real (8) x,poli
 poli= x**3 - x - 1
END FUNCTION poli

FUNCTION derivada(x)
real (8) x,derivada
 derivada= 3*x**2 - 1.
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
real(8) x,xant,pert,sens
integer maxiter,iter
iter=0
print *,'Ingrese número máximo de iteraciones'
read *,maxiter
OPEN (2,FILE='Newtonpoli.dat',STATUS='REPLACE')
xant=raizaprox
write(2,'(F15.5)') xant
print*,
if (((abs(poli(a)))/(abs(derivada(a)))) <= (b-a)) then
 print*, 'La tangente intersecta en el intervalo'
else
 print*, 'TANGENTE FUERA DEL INTERVALO!!!!!!!!!!!!!!!!!!!!!!!!'
end if
x=10
do while ((iter < maxiter) .and. (abs(poli(x)) > cota))
 x=xant-(poli(xant)/derivada(xant))
 write(2,'(F15.5)') x, e
 xant=x
 iter=iter+1
end do
print *, poli(x)
CLOSE(2,STATUS='KEEP')
print *,
print *,'La raíz más aproximada es ',x
print *,
print *,'La función en el punto es ',poli(x)
print *,
print *,'La función en el punto es ',derivada(x)
print *,
print *, 'El número de iteraciones es ', iter
print*,
print*,'Ingrese la perturbación máxima'
read *, pert
sens = sensibilidad (x,pert)
print*, 'La sensiblidad de dicha raíz es ',sens
END SUBROUTINE newtonraphson

function sensibilidad (x,pert)
real(8) x,pert,sensibilidad
sensibilidad=pert*((((abs(x))**grado)-1)/((abs(x)-1)*abs(derivada(x))))
end function sensibilidad

END PROGRAM newtonsens


PROGRAM newtoncomplejos
real(8) cota,grado
complex(8) raizaprox

!!!!!!!!!!!!!CAMBIAR GRADO, FUNCION Y DERIVADA!!!!!!!!!!!!!!!!!!!!!!!!!
grado=5
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
call grafico
print *,'Ingrese cota máxima de error'
read *,cota
print *, '________________________________________________________'
print *,
print *,'En base al grafico escriba una estimacion de la raiz'
read *,raizaprox

call newtonraphson
print *, '________________________________________________________'

CONTAINS

FUNCTION poli(x)
complex (8) x,poli
  !poli = x**2 + 1.
  poli= 7*x**5 + 62.87146160*x**4 - 1011.750061*x**3 + 2315.245342*x**2 + 1356.13632*x + 827.6954310
END FUNCTION poli

FUNCTION derivada(x)
complex (8) x,derivada
 !derivada = 2.*x
 derivada= 35*x**4 + 251.4858464*x**3 - 3035.250183*x**2 + 4630.490684*x + 1356.13632
END FUNCTION derivada
 
Function modu (x) 
 complex (8) x
 real(8) modu
 modu = (x-aimag(x))**2 + (aimag(x))**2 
End function modu

SUBROUTINE grafico
real(8) xi,xf,h
complex (8) i
OPEN(2,FILE='GrafNewtonpoli.dat',STATUS='replace')
print *,'Ingrese x inicial y final para graficar'
read *, xi,xf
print *,'Indique a que paso desea graficar'
read *,h
i=xi
Do while ((modu(i).ge.xi).and.(modu(i).le.xf))
 write(2,'(6F15.5)',advance='no') i, poli(i), derivada(i)
 write(2,*)
 i=i+h
end do
CLOSE (2,STATUS='KEEP')
CALL SYSTEM ("gnuplot -persist 'graf2.p'")
END SUBROUTINE grafico

Subroutine newtonraphson
real(8) pert,sens
complex (8) x, xant
integer maxiter,iter
iter=0
print *,'Ingrese número máximo de iteraciones'
read *,maxiter
OPEN (2,FILE='Newtonpoli.dat',STATUS='REPLACE')
xant=raizaprox
write(2,'(2F15.5)') xant
print*,

 e= 2.*cota
 
do while ((iter < maxiter) .and. (e > cota))
 x=xant-(poli(xant)*1./derivada(xant))
 e =modu(poli(x)) 
 write(2,'(3F15.5)') x, e
 xant=x
 iter=iter+1
end do

CLOSE(2,STATUS='KEEP')
print *,
print *,'La raíz más aproximada es ',x
print *,
print *,'La función en el punto es ',poli(x)
print *,
print *,'La derivada en el punto es ',derivada(x)
print *,
print *,'El /f(x)/ es ', e
print *,
print *, 'El número de iteraciones es ', iter
print*,
print*,'Ingrese la perturbación máxima'
read *, pert
sens = sensibilidad (x,pert)
print*, 'La sensiblidad de dicha raíz es ',sens
END SUBROUTINE newtonraphson

function sensibilidad (x,pert)
real(8) pert,sensibilidad
complex(8) x
sensibilidad=pert*((((modu(x))**grado)-1)/((modu(x)-1)*modu(derivada(x))))
end function sensibilidad

END PROGRAM newtoncomplejos


PROGRAM G4E3
IMPLICIT NONE
Real(8) lambda

call grafico
call buscarlambda(lambda)
call puntofijosistematico(lambda)


CONTAINS

SUBROUTINE grafico
real(8) xi,xf,h,i
OPEN(2,FILE='Grafpuntofijo.dat',STATUS='replace')
print *,'Ingrese x inicial y final para graficar'
read *, xi,xf
print *,'Indique a que paso desea graficar'
read *,h
i=xi
Do while ((i.ge.xi).and.(i.le.xf))
 write(2,'(4F10.5)',advance='no') i,func(i),equis(i),derivada(i)
 write(2,*)
 i=i+h
end do
CLOSE (2,STATUS='KEEP')
CALL SYSTEM ("gnuplot -persist 'graf2.p'")
END SUBROUTINE grafico


Subroutine buscarlambda (lambda)
 Real(8) xo, xt, maxder, lambda, hp, ip
 
   write (*,*) "Ingrese un intervalo que contenga la raiz a estudiar"
   read(*,*) xo, xt
   hp= (xt-xo)/50.
   ip=xo
   maxder = abs(derivada(xo))
   Do while ((ip.ge.xo).and.(ip.le.xt))
     IF (abs(derivada (ip)) > maxder) THEN
        maxder = abs(derivada (ip))
     END IF
     ip=ip+hp
   end do
   lambda = 1./ maxder
   write (*,*) "El valor de derivada maxima es ", maxder
   write (*,*) "El valor de Lambda es ", lambda
End Subroutine


FUNCTION func(x)
real (8) x,func
 func= log(x**2 + 1.d0) - exp(x/2.d0) * cos(acos(-1.d0) * x) !================COMPLETAR VOS================
END FUNCTION func

FUNCTION equis(x)
real (8) x,equis
 equis= x
END FUNCTION equis

FUNCTION derivada(x)
real (8) x,derivada
real(8), parameter :: pi = 3.141592653589793d0

 derivada=(2.d0 * x)/(x**2 + 1.d0) - (0.5d0 * exp(x/2.d0) * cos(pi * x) + pi * exp(x/2.d0) * sin(pi * x)) ! ES LA DERIVADA ================COMPLETAR VOS================
END FUNCTION derivada

subroutine puntofijosistematico(lambda)
real(8) x,xant,error,cota, lambda
integer iter
 OPEN (2,FILE='puntofijo.dat',STATUS='REPLACE')
 print *,'Ingrese el valor aproximado de la ra�z'
 read *, xant
 print *,'Ingrese la tolerancia del error'
 read *, cota
 
 error=2*cota
 iter=0
 do while (error > cota) 
  iter=iter +1
  x=xant-lambda*func(xant)
  error= abs(x - xant)
  xant=x
  write(2,'(F15.5)') x
 end do
 CLOSE(2,STATUS='KEEP')
 print *
 print *, 'La ra�z es ', x
 print *
 print *, 'La funci�n en el punto es ',func(x)
 print *
  print *, 'El error es ',error
 print *
 print *, 'El n�mero de iteraciones es ',iter
end subroutine 
 
END PROGRAM


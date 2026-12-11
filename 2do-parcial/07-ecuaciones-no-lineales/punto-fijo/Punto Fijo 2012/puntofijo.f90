PROGRAM G4E3
IMPLICIT NONE
!real(8) raizaprox,x
integer(4) j, iter

call grafico
call puntofijo


CONTAINS

SUBROUTINE grafico
real(8) xi,xf,h,i
OPEN(3,FILE='graficoptofijo.dat',STATUS='replace')
print *,'Ingrese x inicial y final para graficar'
read *, xi,xf
print *,'Indique a que paso desea graficar'
read *,h
i=xi
Do while ((i.ge.xi).and.(i.le.xf))
 write(3,'(5F15.5)',advance='no') i,func(i),equis(i),funciong(i),funciongprima(i)
 write(3,*)
 i=i+h
end do
CLOSE (3,STATUS='KEEP')
CALL SYSTEM ("gnuplot -persist 'graf2.p'")
END SUBROUTINE grafico

FUNCTION func(x)
real (8) x,func
 func= exp(-x)-x
END FUNCTION func

FUNCTION equis(x)
real (8) x,equis
 equis= x
END FUNCTION equis

FUNCTION funciong(x)
real (8) x,funciong
 funciong= -1.24734*(x)**2 + 5.72858 *x -3.60375
END FUNCTION funciong

FUNCTION funciongprima(x)
real (8) x,funciongprima
 funciongprima=-1.24734*2*x + 5.72858
END FUNCTION funciongprima

subroutine puntofijo
 real(8) xini,x,xant, cota, e
 integer opc
 OPEN (2,FILE='puntofijo.dat',STATUS='REPLACE')
 print *,'Ingrese el valor aproximado de la raíz'
 read *, xini
 print *,'Indique como desea controlar las iteraciones'
 print *,'-1- Ingresando nro de iteraciones'
 print *,'-2- Ingresando cota para /f(x i+1)/'
 print *,'-3- Ingresando cota para /x i+1 - xi/'
 read *, opc
 SELECT CASE (opc)
  CASE (1)
    print *,'Ingrese el numero de iteraciones'
    read *, iter
    
    write (2, '(2A15)'), "x    ", "/f(x i+1)/"
    write (*, '(2A15)'), "x    ", "/f(x i+1)/"
    
    xant=xini
    j= 0
    
    do while (j < iter)
     x=funciong(xant)
     xant=x
     j= j+1
     write(2,'(2F15.5)') xant, abs(func(xant))
     write (*,'(2F15.5)') xant, abs(func(xant))
    end do
 
 CASE (2)
     print *,'Ingrese el valor de cota'
     read (*,*) cota
     
     write (2, '(2A15)'), "x    ", "/f(x i+1)/"
     write (*, '(2A15)'), "x    ", "/f(x i+1)/"
     xant=xini
     j=0
     
     do while (abs(func(xant)) >= cota)
      x=funciong(xant)
      xant = x
      j=j+1
      write(2,'(2F15.5)') xant, abs(func(xant))
      write (*,'(2F15.5)') xant, abs(func(xant))
     end do
     
      
 CASE (3)
     print *,'Ingrese el valor de cota'
     read (*,*) cota
     
     write (2, '(2A15)'), "x    ", "/x i+1 - x i/"
     write (*, '(2A15)'), "x    ", "/x i+1 - x i/"
     xant=xini
     j=0
     e = 2. * cota
     
     do while (e >= cota)
      x=funciong(xant)
      e = abs(x -xant)
      xant = x
      j=j+1
      write(2,'(2F15.5)') xant, e
      write (*,'(2F15.5)') xant, e
     end do
  END SELECT
  
  
 CLOSE(2,STATUS='KEEP')
 print*,
 print *, 'La raíz es ', x
 print*,
 print *, 'Nro de iteraciones ', j
end subroutine 
 

END PROGRAM


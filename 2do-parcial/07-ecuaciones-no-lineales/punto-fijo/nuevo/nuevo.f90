!########### MODIFICACION DEL PROGRAMA ###########
!	-Xinicial y Xfinal
!	-Paso
!	-Funcion "func" poner la funcion completa
!	-Funcion "funciong" poner la funcion g(x)
!	-Funcion "funciongprima" poner la derivada de g(x)
!	-Subrutina "puntofijo" poner cantidad de iteraciones 
!	CUIDADO QUE A VECES EL GRAFICO NO ANDA BIEN, USAR PARA GRAFICAR EL
!	OTRO PROGRAMA CON LOS OTROS METODOS

PROGRAM PUNTOFIJO
IMPLICIT NONE
integer(4) j, iter

call grafico
call puntofijoo

CONTAINS
!#######################################################################
SUBROUTINE grafico
real(8) xi,xf,h,i

OPEN(3,FILE='graficoptofijo.dat',STATUS='replace')
              
xi=0.                                !x inicial y final para graficar
xf=2.
h=0.01                                 !PASO

i=xi
Do while ((i.ge.xi).and.(i.le.xf))
  write(3,'(5F15.5)',advance='no') i,func(i),equis(i),funciong(i),funciongprima(i)
  write(3,*)
  i=i+h
end do
CLOSE (3,STATUS='KEEP')
 Call system(" C:\gnuplot\bin\gnuplot.exe -persist graf2.p ")
END SUBROUTINE
!#######################################################################

FUNCTION func(x)
real (8) x,func
 func= sin(x)-0.5*sqrt(x)               !Aca va la f(x) completa
END FUNCTION
!#######################################################################

FUNCTION equis(x)
real (8) x,equis
 equis= x
END FUNCTION
!#######################################################################

FUNCTION funciong(x)
real (8) x,funciong
 funciong=(sin(x)2)*2			         
END FUNCTION
!#######################################################################

FUNCTION funciongprima(x)
real (8) x,funciongprima
 funciongprima=-8*sin(x)*cos(x)                         
END FUNCTION
!#######################################################################

SUBROUTINE puntofijoo
 real(8) xini,x,xant, cota, e
 integer opc
 OPEN (2,FILE='puntofijo.dat',STATUS='REPLACE')
 print *,'Ingrese el valor aproximado de la raíz'
 read *, xini
 print *,'Indique como desea controlar las iteraciones'
 print *,'-1- Ingresando nro de iteraciones'
 print *,'-2- Ingresando cota para /f( x(i+1) )/'
 print *,'-3- Ingresando cota para /x(i+1) - x(i)/'
 read *, opc
 SELECT CASE (opc)
  CASE (1)
    iter=200                                                            !ITERACIONES
    
    write (2, '(2A15)'), "x    ", "/f(x i+1)/"
    write (*, '(2A15)'), "x    ", "/f(x i+1)/"
    
    xant=xini
    j=0
    
    do while (j < iter)
     x=funciong(xant)
     xant=x
     j=j+1
     write(2,'(2F15.5)') xant, abs(func(xant))
     write (*,'(2F15.5)') xant, abs(func(xant))
    end do
 
 CASE (2)
     print *,'Ingrese el valor de cota'
     read (,) cota
     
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
     read (,) cota
     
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
!#######################################################################
END PROGRAM

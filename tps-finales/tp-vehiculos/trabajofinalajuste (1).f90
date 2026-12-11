program TRABAJOFINALAJUSTE

 !Cantidad de ecuaciones del sistema
 INTEGER, PARAMETER:: cant_ec=4
 REAL(8), PARAMETER:: tol=0.00005
 REAL(8), DIMENSION(0:cant_ec) :: variables, derivadas
 REAL(8) h, tf, y0

 
 OPEN (2, FILE= 'resultados.dat', STATUS='REPLACE')
 
 variables(0)=0. !tiempo
 variables(1)=0. !posicion masa 1,  masa no suspendidida, asociada a cada rueda en kilogramos
 variables(2)=0. !velocidad masa 1, masa no suspendidida, asociada a cada rueda en kilogramos 
 variables(3)=0. !posicion masa 2,  masa de 1/4 de automovil en kilogramos
 variables(4)=0. !velocidad masa 2, masa de masa de 1/4 de automovil en kilogramos
 
 derivadas= v_prima(variables)
 
 !Paso y tiempo final del analisis
 tf=20
 h=0.1
 y0=0.15 !posicion inicial del piso
 
 !CALL EulerSimple(variables, cant_ec, tf, h)
 !CALL EulerModificado(variables, cant_ec, tf, h)
 !CALL RungeKutta(variables, cant_ec, tf, h)
 CALL RungeKuttaFehlberg(variables, cant_ec, tf, h)
 
 CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script.p")
 CLOSE(2, STATUS='KEEP')

CONTAINS
 
FUNCTION v_prima(v)
 !Definicion del Sistema de Ecuaciones Diferenciales
 REAL(8), PARAMETER:: m1=20. , m2=500. , k1=1207000. , k2=39478. , c=3141.59 
 !m1: masa no suspendidida, asociada a cada rueda en kilogramos
 !m2: masa de masa de 1/4 de automovil en kilogramos
 !k1: cte de rigidez del neumático en N/m
 !k2: cte del resorte del sistema de suspension en N/m
 !c: cte de amortiguamiento del sistema de suspension en N.s/m
 REAL(8), DIMENSION(0:cant_ec) :: v, v_prima
 v_prima(0)=1 !Siempre
 v_prima(1)=v(2)
 v_prima(2)=(-k1*v(1) + k1*(y0) - k2*v(1) + k2*v(3) -c*(v(2)-v(4)) ) /m1 
 !multiplicando a k1 está la altura del piso en metros, funcion del tiempo, v(0) es tiempo
 v_prima(3)=v(4)
 v_prima(4)=(-k2*v(3) + k2*v(1) - c*(v(4)- v(2)))/m2
END FUNCTION v_prima
 
FUNCTION eulersimpleUP(v, h) 
 REAL(8), INTENT(IN) :: v(0:cant_ec), h 
 REAL(8) eulersimpleUP(0:cant_ec)
 eulersimpleUP = v + h * v_prima(v)
END FUNCTION
 
FUNCTION eulermodificadoUP (v,h) 
 REAL(8), INTENT(IN) :: v(0:cant_ec), h 
 REAL(8) eulermodificadoUP(0:cant_ec), vp(0:cant_ec)
 vp = v + h * v_prima(v) 
 eulermodificadoUP = v + (h*(v_prima(v+h*vp)))/2.0 
END FUNCTION
 
FUNCTION rungekuttaUP(v,h)
 REAL(8), INTENT(IN) :: v(0:cant_ec), h 
 REAL(8) rungekuttaUP(0:cant_ec), k1(0:cant_ec), k2(0:cant_ec), k3(0:cant_ec), k4(0:cant_ec)
 k1= h * v_prima(v)
 k2= h * v_prima(v + k1/2.0)
 k3= h * v_prima(v + k2/2.0) 
 k4= h * v_prima(v + k3)
 rungekuttaUP= v + (k1 + 2.0*k2 + 2.0*k3 + k4)/6.0
END FUNCTION
  
SUBROUTINE EulerSimple(vi, cant_ec, tf, h)
 !Metodo Euler Simple
 INTEGER, INTENT(IN)::cant_ec
 REAL(8), INTENT(IN) :: tf
 REAL(8), INTENT(IN), DIMENSION(0:cant_ec)::vi
 REAL(8) h, e
 INTEGER iter
 REAL(8), DIMENSION(0:cant_ec)::v, v1, v2
  
 WRITE(*,*) 0, vi
 WRITE(2,*) 0, vi
 iter=0
 v=vi
 e=2*tol
 DO WHILE (v(0)<tf)
  DO WHILE (e>tol)
   v1= eulersimpleUP(v,h)         !Evaluo de v(n+1) con Paso 'h'
   v2= eulersimpleUP(v,h/2.0)     !Evaluo de v(n+1/2) con Paso 'h/2'
   v2= eulersimpleUP(v2,h/2.0)    !Evaluo de v*(n+1) en dos Pasos de 'h/2'
   e = ABS(v1(2)-v2(2))           !Estimo error como |v(n+1)-v*(n+1)|
    
   IF (e>tol) THEN                !Si el error es mayor que tolerancia achico el paso y vuelvo a probar
    h=h/2.0
   END IF
   IF (e<(tol/2))THEN
    h=2*h
   END IF
  END DO                         
 
  iter=iter+1
  v=eulersimpleUP(v, h)
  WRITE(*,*) iter, v
  WRITE(2,*) iter, v, h
 END DO
  
END SUBROUTINE EulerSimple

SUBROUTINE EulerModificado(vi,cant_ec,tf,h)
 !Metodo de EUler Modificado
 INTEGER, INTENT(IN):: cant_ec
 REAL(8),INTENT(IN),DIMENSION(0:cant_ec)::vi
 REAL(8), INTENT(IN):: tf
 INTEGER iter
 REAL(8), DIMENSION (0:cant_ec)::v, vp, v1, v2
 REAL(8) h
 
 WRITE (*,*) 0,vi
 WRITE (2,*) 0,vi
  
 iter=0  
 v=vi
 e=2*tol
 DO WHILE (v(0)<tf)
  DO WHILE (e>tol)
   v1= eulermodificadoUP(v,h)         !Evaluo de v(n+1) con Paso 'h'
   v2= eulermodificadoUP(v,h/2.0)     !Evaluo de v(n+1/2) con Paso 'h/2'
   v2= eulermodificadoUP(v2,h/2.0)    !Evaluo de v*(n+1) en dos Pasos de 'h/2'
   e = ABS(v1(2)-v2(2))               !Estimo error como |v(n+1)-v*(n+1)|
    
   IF (e>tol) THEN                    !Si el error es mayor que tolerancia achico el paso y vuelvo a probar
    h=h/2.0
   END IF
   IF (e<(tol/2))THEN
    h=2*h
   END IF
  END DO                         
 
  iter=iter+1
  v=eulermodificadoUP(v, h)
  WRITE(*,*) iter, v
  WRITE(2,*) iter, v, h
 END DO
END SUBROUTINE EulerModificado
 
 SUBROUTINE RungeKutta(vi, cant_ec, tf, h)
  !Metodo Runge Kutta de 4to orden
  INTEGER, INTENT(IN)::cant_ec
  REAL(8), INTENT(IN), DIMENSION(0:cant_ec)::vi
  REAL(8), INTENT(IN):: tf
  INTEGER iter
  REAL(8), DIMENSION(0:cant_ec):: v, k1, k2, k3, k4, v1, v2
  REAL(8) h, e
 
  WRITE(*,*)0,vi
  WRITE(2,*)0,vi
  iter=0
  v=vi
  
  DO WHILE (v(0)<tf) 
   e=2*tol
   DO WHILE (e<tol)
   v1= rungekuttaUP(v,h)                !Evaluo de v(n+1) con Paso 'h'
   v2= rungekuttaUP(v,h/2.0)            !Evaluo de v(n+1/2) con Paso 'h/2'
   v2= rungekuttaUP(v2,h/2.0)           !Evaluo de v*(n+1) en dos Pasos de 'h/2'
   e = ABS(v1(2)-v2(2))                 !Estimo error como |v(n+1)-v*(n+1)|
    
   IF (e>tol) THEN                
    h=h/2.0
   END IF
   IF (e<(tol/2))THEN
    h=2*h
   END IF
   END DO   
   
   iter=iter+1
   v=rungekuttaUP(v,h)
   WRITE(*,*) iter,v
   WRITE(2,*) iter,v, h
  END DO
 END SUBROUTINE RungeKutta
 
 SUBROUTINE RungeKuttaFehlberg(vi,cant_ec,tf,h)
  !Metodo de Runge Kutta Fehlberg de 6to orden
  INTEGER, INTENT(IN)::cant_ec
  REAL(8), INTENT(IN),DIMENSION(0:cant_ec)::vi
  REAL(8), INTENT(IN):: tf
  REAL(8) h, alfa
  INTEGER iter
  REAL(8), DIMENSION(0:cant_ec):: v, k1, k2, k3, k4, k5, k6, e
  
  
  WRITE (*,*) 0, vi, 0
  WRITE (2,*) 0, vi, 0
  iter=0
  v=vi
    
  DO WHILE (v(0)<tf) 
   
   iter=iter+1
   k1= h * v_prima( v ) 
   k2= h * v_prima( v + k1/4.0 )
   k3= h * v_prima( v +((3/32.0)*k1)+((9/32.0)*k2) ) 
   k4= h * v_prima( v +((1932/2197.0)*k1)-((7200/2197.0)*k2)+((7296/2197.0)*k3) )
   k5= h * v_prima( v +((439/216.0)*k1)-8*k2+((3680/513.0)*k3)-((845/4104.0)*k4)) 
   k6= h * v_prima( v -((8/27.0)*k1)+2*k2-((3544/2565.0)*k3)+((1859/4104.0)*k4)-((11/40.0)*k5))
   v= v +(((25/216.0)*k1) + ((1408/2565.0)*k3) + ((2197/4104.0)*k4) - ((1/5.0)*k5)) 
   e= k1/360.0 - ((128/4275.0)*k3) - ((2197/75240.0)*k4) + k5/50.0 + ((2/55.0)*k6) 
   
   IF (tol >= (ABS(e(2)))) THEN
     alfa = 0.1
   ELSE
     alfa = 0.11
   END IF  
    h = h * ((ABS(tol/e(2)))**(alfa))
   
   
   WRITE(*,*) iter, v
   WRITE(2,*) iter, v,  h
   
  END DO
  END SUBROUTINE RungeKuttaFehlberg
 
  
END program
   

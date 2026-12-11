program TRABAJOFINAL

 !Cantidad de ecuaciones del sistema
 INTEGER, PARAMETER:: cant_ec=4
 REAL(8), DIMENSION(0:cant_ec) :: variables, derivadas
 REAL(8) h, tf
 
 OPEN (2, FILE= 'resultados.dat', STATUS='REPLACE')
 
 variables(0)=0. !tiempo
 variables(1)=0. !posicion masa 1,  masa no suspendidida, asociada a cada rueda en kilogramos
 variables(2)=0. !velocidad masa 1, masa no suspendidida, asociada a cada rueda en kilogramos 
 variables(3)=0. !posicion masa 2,  masa de 1/4 de automovil en kilogramos
 variables(4)=0. !velocidad masa 2, masa de masa de 1/4 de automovil en kilogramos
 
 derivadas= v_prima(variables)
 
 !Paso y tiempo final del analisis
 tf=5.0
 h=0.0001
 
 
 !CALL EulerSimple(variables, cant_ec, tf, h)
 !CALL EulerModificado(variables, cant_ec, tf, h)
 !CALL RungeKutta(variables, cant_ec, tf, h)
 CALL RungeKuttaFehlberg(variables, cant_ec, tf, h)
 
 CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script.p")
 CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script2.p")
 CLOSE(2, STATUS='KEEP')

CONTAINS
 FUNCTION v_prima(v)
  !Definicion del Sistema de Ecuaciones Diferenciales
 
 REAL(8), PARAMETER:: m1=20. , m2=500. , k1=1207000. , k2=39478., c=3141.59
  !m1: masa no suspendidida, asociada a cada rueda en kilogramos
  !m2: masa de masa de 1/4 de automovil en kilogramos
  !k1: cte de rigidez del neumático en N/m
  !k2: cte del resorte del sistema de suspension en N/m
  !c: cte de amortiguamiento del sistema de suspension en kg.s/m
 REAL(8), DIMENSION(0:cant_ec) :: v, v_prima
 REAL (8) y0
 
 
  if ((v(0) > 0.1) .and. (v(0)< 0.2)) then
  y0=0.05
  else
  y0=0.
  end if
  
  v_prima(0)=1 !Siempre
  v_prima(1)=v(2)
  v_prima(2)=(-k1*v(1) + k1*(y0) - k2*v(1) + k2*v(3) -c*(v(2)-v(4)) ) /m1 
  !multiplicando a k1 está la altura del piso en metros, funcion del tiempo, v(0) es tiempo
  v_prima(3)=v(4)
  v_prima(4)=(-k2*v(3) + k2*v(1) - c*(v(4)- v(2)))/m2
  
 END FUNCTION v_prima

 SUBROUTINE EulerSimple(vi, cant_ec, tf, h)
  !Metodo Euler Simple
  INTEGER, INTENT(IN)::cant_ec
  REAL(8), INTENT(IN) :: tf
  REAL(8), INTENT(IN), DIMENSION(0:cant_ec)::vi
  REAL(8), INTENT(IN)::h
  INTEGER iter
  REAL(8), DIMENSION(0:cant_ec)::v
 
  WRITE(*,*) 0, vi
  WRITE(2,*) 0, vi
  
  iter=0
  v=vi

  DO WHILE (v(0)<tf)
   iter=iter+1
   v=v+h*v_prima(v)
   
   WRITE(*,*) iter, v
   WRITE(2,*) iter, v
  END DO
  
 END SUBROUTINE EulerSimple

 SUBROUTINE EulerModificado(vi,cant_ec,tf,h)
  !Metodo de EUler Modificado
  INTEGER, INTENT(IN):: cant_ec
  REAL(8),INTENT(IN),DIMENSION(0:cant_ec)::vi
  REAL(8), INTENT(IN)::h, tf
  INTEGER iter
  REAL(8), DIMENSION (0:cant_ec)::v, vp
 
  WRITE (*,*) 0,vi
  WRITE (2,*) 0,vi
  
  iter=0  
  v=vi
  DO WHILE (v(0)<tf)
    iter=iter+1
    vp=v_prima(v)
    v= v+h*(vp+v_prima(v+h*vp))/2.
   WRITE(*,*) iter,v
   WRITE(2,*) iter,v
   
  END DO
 END SUBROUTINE EulerModificado
 
 SUBROUTINE RungeKutta(vi, cant_ec, tf, h)
  !Metodo Runge Kutta de 4to orden
  INTEGER, INTENT(IN)::cant_ec
  REAL(8), INTENT(IN), DIMENSION(0:cant_ec)::vi
  REAL(8), INTENT(IN)::h, tf
  INTEGER iter
  REAL(8), DIMENSION(0:cant_ec):: v, k1, k2, k3, k4
 
  WRITE(*,*)0,vi
  WRITE(2,*)0,vi
  iter=0
  v=vi
  
  DO WHILE (v(0)<tf) 
   iter=iter+1
   k1= h*v_prima(v)
   k2= h*v_prima(v+k1/2.0)
   k3= h*v_prima(v+k2/2.0)
   k4= h*v_prima(v+k3)
   v= v+(k1 + 2.0*k2 + 2.0*k3 + k4)/6.0
   WRITE(*,*) iter,v
   WRITE(2,*) iter,v
  END DO
 END SUBROUTINE RungeKutta
 
 SUBROUTINE RungeKuttaFehlberg(vi,cant_ec,tf,h)
  !Metodo de Runge Kutta Fehlberg de 6to orden
  INTEGER, INTENT(IN)::cant_ec
  REAL(8), INTENT(IN),DIMENSION(0:cant_ec)::vi
  REAL(8), INTENT(IN)::h, tf
  INTEGER iter
  REAL(8), DIMENSION(0:cant_ec):: v, k1, k2, k3, k4, k5, k6, e
  
  WRITE (*,*) 0, vi, 0
  WRITE (2,*) 0, vi, 0
  iter=0
  v=vi
  
  DO WHILE (v(0)<tf) 
   iter=iter+1
   k1= h*v_prima(v)
   k2= h*v_prima(v+k1/4.0)
   k3= h*v_prima(v+(3.0*k1 +9.0*k2)/32)
   k4= h*v_prima(v+(1932.0*k1 -7200.0*k2 +7296.0*k3)/2197.0)
   k5= h*v_prima(v+ 439*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 -845.0*k4/4104.0)
   k6= h*v_prima(v-8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/41040 - 11.0*k5/40.0)
   v= v+ (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
   e=k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
   WRITE(*,*) iter, v, e
   WRITE(2,*) iter, v, e
   
  END DO
  END SUBROUTINE RungeKuttaFehlberg
   
  
END program
   

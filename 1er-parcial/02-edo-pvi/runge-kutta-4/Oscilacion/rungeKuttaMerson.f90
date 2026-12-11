PROGRAM rungeKuttaMerson

INTEGER, PARAMETER :: cant_ec = 2
REAL(8), DIMENSION(0:cant_ec) :: vi
REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4
REAL(8) h,t_final

!Valores iniciales
 h = 0.01
 t_final = 10

vi(0)= 0.
vi(1) = -4.
vi(2) = 0.

!Abro el archivo para guardar los resultados
OPEN(2, FILE='rungeKutta4.txt')

WRITE (*,'(3F10.4)') vi
WRITE (2,'(3F10.4)') vi

v = vi

DO WHILE(v(0) <= t_final)
	
!Metodo de Runge Kutta 4to orden
k1 =  h*v_prima(v)
k2 = h*v_prima(v + k1/2.0)
k3 = h*v_prima(v + k2/2.0)
k4 = h*v_prima(v + k3)
v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0

WRITE (*,'(3F10.4)') v
WRITE (2,'(3F10.4)') v

END DO

!Cierro el archivo
CLOSE(2)

!Grafico los resultados
CALL SYSTEM("gnuplot -persist script_RKM")
	
CONTAINS
	
FUNCTION v_prima( v )

REAL(8), DIMENSION(0:cant_ec) :: v, v_prima
!Otras variables segun el problema
REAL(8) :: g = 0.2, w = 3.

    v_prima(0) = 1.0
    v_prima(1) = v(2)
    v_prima(2) = -(w**2)*v(1)-g*v(2)
 
END FUNCTION

END PROGRAM

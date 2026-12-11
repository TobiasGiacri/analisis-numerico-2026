PROGRAM elipticas
IMPLICIT NONE

REAL(8), PARAMETER:: longX=10., longY=18.
INTEGER, PARAMETER:: h=5., k=8.       !cantidad de nodos internos que de desean (Tomados de a 2cm en ambas direcciones)
INTEGER i, j, iter, max_iter
REAL(8) u(0:k+1, 0:h+1), w, r, tol, dX,dY, error 
CHARACTER*15 filename

! Condiciones de frontera
u = 0.
dX = longX / (h + 1)
dY = longY / (k + 1)

DO i = 0, k + 1
    u(i, 0) = 512.0 - (511.0 / 18.0) * (i * dY)     ! Borde izquierdo
    u(i, h + 1) = 512.0 * 2.0 * ((i * dY) / 18.0)   ! Borde derecho
END DO

u(0, :) = 512.0     ! Borde inferior
u(k + 1, :) = 1.0   ! Borde superior
filename = 'elipticas.dat'
dX = longX/(h+1.)
dY = longY/(k+1.)
max_iter = 1000
iter = 0
tol = 1e-3      
error = 2*tol   
w=1.5

CALL calcular_sobrerelajacion()
CALL grafica()

CONTAINS
SUBROUTINE calcular_sobrerelajacion()
DO WHILE (error > tol)
 error = 0
 DO i=1, k
  DO j=1, h
   r = (u(i-1, j) + u(i+1, j) + u(i, j-1) + u(i, j+1) - 4*u(i, j))/4.0
   u(i, j) = u(i, j) + w*r
   error =abs(r)
  END DO
 END DO
 iter = iter + 1
 Write(*,*) 'iter=', iter, '  w=', w,'  r=', r
END DO
END SUBROUTINE 

SUBROUTINE grafica()
OPEN (2, FILE =filename, ACCESS = 'SEQUENTIAL', STATUS = 'REPLACE')
DO i=0, k+1
 DO j=0, h+1
  WRITE (2, '(3F10.5)') dX*j, dY*i, u(i, j)
 END DO
 WRITE(2,*)
END DO
CLOSE (2, STATUS='KEEP')
  CALL SYSTEM("gnuplot -persist elipticas.p")
END SUBROUTINE grafica
 
END PROGRAM


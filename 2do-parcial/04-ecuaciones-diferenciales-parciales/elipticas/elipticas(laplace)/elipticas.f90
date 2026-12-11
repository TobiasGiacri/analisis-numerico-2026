PROGRAM elipticas

IMPLICIT NONE
!Imprime resultados en un archivo, primer columna valores de x, segunda comluna valores de y, ultima temperatura
REAL(8), PARAMETER:: pi=3.141592654
REAL(8), PARAMETER:: longX=20, longY=10 !dimensiones grilla
INTEGER, PARAMETER:: h=5, k=2 !cantidad de nodos en =h longitud/dx -1 y en k= longitud/dy -1
INTEGER i, j, iter, max_iter
REAL(8) u(0:k+1, 0:h+1), w, r, tol, dX,dY, error 
CHARACTER*15 filename

!Modificar Condiciones de borde
u = 0
u(:, h+1) = 100 !:,h+1 es la ultima columna, k+1,: es la ultima fila, :,0 es la primer columna, 0,: es la primer fila
filename = 'elipticas.dat'
dX = longX/(h+1)
dY = longY/(k+1)
max_iter = 1000
iter = 0
tol = 1e-3
error = 2*tol
w = 4.0/(2.0 + SQRT(4.0 - (cos(pi/(h-1)) + cos(pi/(k-1)))**2))

DO WHILE ((error > tol) .AND. (iter < max_iter))
 error = 0
 DO i=1, k
  DO j=1, h
   r = (u(i-1, j) + u(i+1, j) + u(i, j-1) + u(i, j+1) - 4*u(i, j))/4.0
   u(i, j) = u(i, j) + w*r
   error = MAX(error, abs(r))
  END DO
 END DO
 iter = iter + 1
 !PRINT *, iter, w, r
 !DO i=1, k
  !DO j=1, h
   !WRITE(*,'(F10.5)', ADVANCE='NO'), u(i, j)
  !END DO
  !WRITE(*,*)
 !END DO 
 !READ(*,*)
 !CALL SYSTEM('clear')
END DO
PRINT *, ' la ultima iteracion fue ', iter
Print*, 'EL error es de ', error

OPEN (2, FILE =filename, ACCESS = 'SEQUENTIAL', STATUS = 'REPLACE')
DO i=0, k+1
 DO j=0, h+1
  WRITE (2, '(3F10.5)') dX*j, dY*i, u(i, j)
 END DO
 WRITE(2,*)
END DO
CLOSE (2, STATUS='KEEP')
CALL SYSTEM("'gnuplot' -persist 'elipticas.p'")
  
END PROGRAM


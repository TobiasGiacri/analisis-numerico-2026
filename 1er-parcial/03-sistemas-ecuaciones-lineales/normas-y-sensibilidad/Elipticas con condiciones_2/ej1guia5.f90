PROGRAM elipticas

IMPLICIT NONE

REAL(8), PARAMETER:: pi=3.141592654
REAL(8), PARAMETER:: longX=10., longY=18.
INTEGER, PARAMETER:: h=2, k=2
INTEGER i, j, iter, max_iter,z
REAL(8) u(0:k+1, 0:h+1), w, r, tol, dX,dY, error,x, deltx,x
!condiciones de borde
dX = longX/(h+1)
dY = longY/(k+1)
max_iter = 1000
iter = 0
tol = 1e-3
error = 2*tol

u(:,0) = 1.2 !primer columna, primera fila arriba
a(:,nx)=75.
x:=0
DO z=0,ny    !CONDICIONES DE INICIALES 
     U(0,z)=5**(x/10)
     x=x+dx
end do
a(0,:)=20.
a(ny,:)=50.

dX = longX/(h+1)
dY = longY/(k+1)
max_iter = 1000
iter = 0
tol = 1e-3
error = 2*tol
w = 4.0/(2.0 + SQRT(4.0 - (cos(pi/(h-1)) + cos(pi/(k-1)))**2))
!WRITE(*,*) 'ingrese w'
!read*,w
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
 !END DO 
 !READ(*,*)
 !CALL SYSTEM('clear')
END DO
PRINT *, iter, error

OPEN (2, FILE ='elipticas.dat', ACCESS = 'SEQUENTIAL', STATUS = 'REPLACE')
DO i=0, k+1
 DO j=0, h+1
  WRITE (2, '(3F10.5)') dX*j, dY*i, u(i, j)
 END DO
 WRITE(2,*)
END DO
CLOSE (2, STATUS='KEEP')
CALL SYSTEM("'gnuplot' -persist 'elipticas.p'")
  
END PROGRAM


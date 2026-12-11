!############### MODIFICACIONES DEL PROGRAMA #################
!	-En la definicion de parametros longX, longY, h, k
!	-Condiciones de borde
!	-maxiter
!	-w
!	-condiciones iniciales (obvio)

PROGRAM elipticas
!te escribe en la pantalla la iteración, el w y el residuo
!luego te escribe por cada iter ui,j, ir apretando enter
!finalmente, te da la iteración con su residuo
IMPLICIT NONE

REAL(8), PARAMETER:: pi=3.141592654
REAL(8), PARAMETER:: longX=1., longY=1.
INTEGER, PARAMETER:: h=3, k=6      !cantidad de nodos internos que de desean
INTEGER i, j, iter, max_iter
REAL(8) u(0:k+1, 0:h+1), w, r, tol, dX,dY, error 
CHARACTER*15 filename

!CONDICIONES DE BORDE u(y,x) y recordar que y=0 está en el borde superior
u = 0.
!u(:, h+1) = 0
!u(k+1,:)=75
u(:,0)=100.
u(0,:)=0.
u(5,:)=0.
u(:,2)=0.
!u(0,1)=2.3
!u(0,2)=4.4
!u(0,3)=7.5
!u(3,1)=2.3
!u(3,2)=3.4
!u(1,3)=6.5
!u(2,3)=5.5
!u(3,3)=4.5
filename = 'elipticas.dat'
dX = longX/(h+1.)
dY = longY/(k+1.)
max_iter = 1000
iter = 0
tol = 1e-3      !acá setear la tolerancia
error = 2*tol   ! no tocar
!#### O LE DOY W O LO DEJO QUE LO CALCULE###
!w=1.3
w = 4.0/(2.0 + SQRT(4.0 - (cos(pi/(h-1)) + cos(pi/(k-1)))**2))
!---------
DO WHILE (error > tol) !.OR. (iter < max_iter)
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
 DO i=1, k
  DO j=1, h
   Write(*,*)
   Write(*,*) 'EL VALOR DE U( y=',i,',x=',j,') es:'
   WRITE(*,'(F10.5)', ADVANCE='NO') u(i, j)
  END DO
  WRITE(*,*)
 END DO 
 READ(*,*)
 !CALL SYSTEM('clear')
END DO
PRINT *, iter, error

OPEN (2, FILE =filename, ACCESS = 'SEQUENTIAL', STATUS = 'REPLACE')
DO i=0, k+1
 DO j=0, h+1
  WRITE (2, '(3F10.5)') dX*j, dY*i, u(i, j)
 END DO
 WRITE(2,*)
END DO
CLOSE (2, STATUS='KEEP')
CALL SYSTEM("gnuplot -persist elipticas.p")
  
END PROGRAM


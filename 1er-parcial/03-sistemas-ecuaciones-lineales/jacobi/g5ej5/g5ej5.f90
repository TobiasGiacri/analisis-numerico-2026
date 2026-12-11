PROGRAM PUNTO5
IMPLICIT NONE
INTEGER,PARAMETER::nx=5,ny=6
REAL(8),PARAMETER::lx=12.0,ly=15.0,iter=10000,tol=0.00001,h=3
REAL(8) u(nx,ny)

!LEE CONDICIONES DE BORDE (CAMBIAN)!!
OPEN (UNIT=2, FILE='condfront.dat')
CALL LeeMatriz(u,nx,ny)
CLOSE (2, STATUS='KEEP')

!RESUELVE SISTEMA
CALL ELIPTICA(u,tol)
CALL TEMPArch(u,nx,ny)

call system(" C:\gnuplot\bin\gnuplot.exe -persist script.p ")
CONTAINS

!LEE MATRIZ
SUBROUTINE LeeMatriz(A,nx,ny)
 REAL(8) A(nx,ny)
 INTEGER nx,ny,i,j
 do i=1,nx
  do j=1,ny 
   READ(2,'(F7.2)',advance='NO')A(i,j) !VER FORMATO AL CAMBIAR ARCHIVO
  end do
  READ(2,'(X)')
 end do
END SUBROUTINE

!ESCRIBE TEMP ARCHIVO
SUBROUTINE TEMPArch(A,nx,ny)
 REAL(8) A(nx,ny),alto,largo
 INTEGER nx,ny,i,j
 open(unit=3,file='sol.dat',status='replace')
 ALTO=lx
 DO i=1, nx
  LARGO=0
  DO j=1, ny
  WRITE(3,'(3F7.2)')LARGO, ALTO, A(i,j)
  LARGO=LARGO+H
  END DO
  ALTO=ALTO-h
  WRITE(3,'(X)')
 END DO
 close (3, status='keep')
END SUBROUTINE

!ELIPTICA
SUBROUTINE ELIPTICA(T,tol)
 REAL(8) T(nx,ny),Tant(nx,ny),tol,error
 INTEGER i,j,k
 k=0
 error=2*tol
 do while ((error.gt.tol).and.(k.lt.iter)) !Comienza el ciclo de jacobi
  Tant=T !Guardo u en iteracion anterior
  do j=2,ny-1
   do i=2,nx-1
    T(i,j) = (T(i-1,j) + T(i+1,j) + T(i,j-1) + T(i,j+1))/4. !ojo solo trasnmision lateral/    T(i,j) = (T(i-1,j) + T(i+1,j) + T(i,j-1) + T(i,j+1))/4.
    if(j==2)then
     T(2,2)=50.; T(2,4)=100. ;T(2,5)=100. !Corrijo nodos interiores conocidos
    end if
    if((j==4).and.(i==5))then
     u(4,5)=100. !Corrijo nodos interiores conocidos
    end if
   enddo
  enddo
 error = MAXVAL(ABS(Tant - T)) !Recalculo el error
 k=k+1
 enddo
end subroutine

END PROGRAM


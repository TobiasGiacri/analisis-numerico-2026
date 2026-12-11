program Ejemplo
implicit none
integer,parameter:: n=4  !Numero puntos 
real(8) x(n),y(n)
integer i

!datos
    x(1)=0. ;x(2)=1.;x(3)=2.;x(4)=3.
    y(1)=1. ;y(2)=2.;y(3)=4.;y(4)=8.
!Escribo en arch
    OPEN (2, FILE = 'datos.dat') 
    DO i=1,n
        WRITE(2,'(2F10.6)') x(i), y(i)
    END DO
    CLOSE (2, STATUS='KEEP')

    CALL SYSTEM(" C:\gnuplot\bin\gnuplot.exe -persist script.p ")
    read(*,*)

contains

end program

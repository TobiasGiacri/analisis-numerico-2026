PROGRAM Splines
IMPLICIT NONE

    REAL(8) k, t, S!, F
    REAL(8), ALLOCATABLE :: x(:), a(:), b(:), c(:), d(:), h(:), DI(:), DS(:), DP(:), TI(:)
    INTEGER i, n, p,opcion
!######################################################################
write(*,*)'Elegir una opción'
write(*,*)'1 ---- Ingresar puntos manualmente'
write(*,*)'2 ---- Usar puntos cargados en Puntos.txt'
read(*,*) opcion

select case (opcion)
  case(1)
    write(*,*)'ingrese cantidad de puntos'
        READ(*,*) n
            n=n-1
    ALLOCATE(x(0:n))
    ALLOCATE(a(0:n))
    ALLOCATE(b(0:n))
    ALLOCATE(c(0:n))
    ALLOCATE(d(0:n))
    ALLOCATE(h(0:n-1))
    ALLOCATE(DI(0:n))
    ALLOCATE(DS(0:n))
    ALLOCATE(DP(0:n))
    ALLOCATE(TI(0:n))
    do i=0,n
       write(*,*)'ingrese x',i,'e y',i,':'
        READ(*,*) x(i), a(i)
    end do   
    
    open(UNIT=1, FILE='Puntos.txt', STATUS='replace')
    open(UNIT=2, FILE='Puntos2.txt', STATUS='replace')
    write(1,'(I3)') n+1
    DO i=0, n
        write(1,'(2F10.5)') x(i), a(i)
        write(2,'(2F10.5)') x(i), a(i)
    END DO
      close(1)
      close(2)
       
  case(2)
     OPEN(UNIT=1, FILE='Puntos.txt', ACCESS='sequential', ACTION='read')
    READ(1,'(I3)') n
    n=n-1
    ALLOCATE(x(0:n))
    ALLOCATE(a(0:n))
    ALLOCATE(b(0:n))
    ALLOCATE(c(0:n))
    ALLOCATE(d(0:n))
    ALLOCATE(h(0:n-1))
    ALLOCATE(DI(0:n))
    ALLOCATE(DS(0:n))
    ALLOCATE(DP(0:n))
    ALLOCATE(TI(0:n))
    DO i=0, n
        READ(1,'(2F10.3)') x(i), a(i)
    END DO
    CLOSE(1)       
end select

!######################################################################

!    OPEN(UNIT=1, FILE='Puntos.txt', ACCESS='sequential', ACTION='read') !Acá tengo que poner la cantidad de puntos y los puntos dato
!    READ(1,'(I3)') n
!    n=n-1
!    ALLOCATE(x(0:n))
!    ALLOCATE(a(0:n))
!    ALLOCATE(b(0:n))
!    ALLOCATE(c(0:n))
!    ALLOCATE(d(0:n))
!    ALLOCATE(h(0:n-1))
!    ALLOCATE(DI(0:n))
!    ALLOCATE(DS(0:n))
!    ALLOCATE(DP(0:n))
!    ALLOCATE(TI(0:n))
!    DO i=0, n
!        READ(1,'(2F10.3)') x(i), a(i)
!    END DO
!    CLOSE(1)
    DO i=0, n-1
        h(i)=x(i+1)-x(i)
    END DO
    DI=0.0
    DS=0.0
    DP=1.0
    TI=0.0
    DO i=1, n-1
        DI(i)=h(i-1)
        DP(i)=2*(h(i-1)+h(i))
        DS(i)=h(i)
        TI(i)=3*(a(i+1)-a(i))/h(i)-3*(a(i)-a(i-1))/h(i-1)
    END DO
    DS(0)=DS(0)/DP(0)
    TI(0)=TI(0)/DP(0)
    DO i=1, n-1
        DS(i)=DS(i)/(DP(i)-DS(i-1)*DI(i))
        TI(i)=(TI(i)-TI(i-1)*DI(i))/(DP(i)-DS(i-1)*DI(i))
    END DO
    c(n)=TI(n)
    DO i=n-1, 0, -1
        c(i)=TI(i)-DS(i)*c(i+1)
    END DO
    DO i=0, n
        b(i)=(a(i+1)-a(i))/h(i)-(2*c(i)+c(i+1))*h(i)/3.0
        d(i)=(c(i+1)-c(i))/(3*h(i))
    END DO
    OPEN(UNIT=1, FILE='Splines.dat', STATUS='replace')                  !En este archivo guardo los puntos del polinomio que el gnuplot agarra para graficar
    PRINT*, '¿Cuántos puntos querés usar para graficar el spline?'
    READ*, p
    k=(x(n)-x(0))/p                                                     !k viene a ser una especie de delta x
    t=x(0)                                                              !t es la variable x que no la puedo llamar x porque ya hay otra cosa que se llama así
    S=a(0)+b(0)*(t-x(0))+c(0)*(t-x(0))**2.0+d(0)*(t-x(0))**3            !Esta es la fórmula general del spline especializada en t=x(0) por lo tanto es a(0)
    DO i=0, n-1                                                         !Uso un spline para cada tramo entre nodos, como si fuera (de hecho es) una funcion definida por tramos
        DO WHILE ((t>=x(i)) .AND. (t<x(i+1)))                           !Cuando llega al siguiente punto sale del DO WHILE y el DO se incrementa en 1 y empiezo a usar los coeficientes del spline del siguiente tramo
!            F=1.2857*t+8.1429                                           !Esto es la traza de la grúa para buscar la intersección con la montaña rusa
            WRITE(1,'(2F10.3)') t, S!, F                                 !Escribo el par de coordenadas en un archivo para que despues lo levante el GNUplot
            t=t+k                                                       !El t va aumentando de a pasos k
            S=a(i)+b(i)*(t-x(i))+c(i)*(t-x(i))**2.0+d(i)*(t-x(i))**3    !Y voy especializando el spline en el t que corresponde
        END DO
    END DO
    CLOSE(1, STATUS='keep')
    CALL SYSTEM(" C:\gnuplot\bin\gnuplot.exe -persist Spline_script.p ")

    OPEN(UNIT=1, FILE='Splines_Coeficientes.dat', STATUS='replace')     !Grabo en un archivo los coeficientes de los splines por si hicieran falta
    DO i=0, n-1
        WRITE(1, '(4F10.5)') a(i), b(i), c(i), d(i)
    END DO
    CLOSE(1, STATUS='keep')

END PROGRAM

PROGRAM Lagrange
IMPLICIT NONE

    REAL(8), ALLOCATABLE :: x(:),y(:),l(:)
    REAL(8) t,h,p
    INTEGER i,j,k,n,m,opcion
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
            ALLOCATE(y(0:n))
            ALLOCATE(l(0:n))
    do i=0,n
       write(*,*)'ingrese x',i,'e y',i,':'
        READ(*,*) x(i), y(i)
    end do   
    
    open(UNIT=1, FILE='Puntos.txt', STATUS='replace')
    open(UNIT=2, FILE='Puntos2.txt', STATUS='replace')
    write(1,'(I3)') n+1
    DO i=0, n
        write(1,'(2F10.5)') x(i), y(i)
        write(2,'(2F10.5)') x(i), y(i)
    END DO
      close(1)
      close(2)
       
  case(2)
     OPEN(UNIT=1, FILE='Puntos.txt', ACCESS='sequential', ACTION='read')
    READ(1,'(I3)') n
    n=n-1
    ALLOCATE(x(0:n))
    ALLOCATE(y(0:n))
    ALLOCATE(l(0:n))
    DO i=0, n
        READ(1,'(2F10.5)') x(i), y(i)
    END DO
      close(1)        
end select

!######################################################################

!    OPEN(UNIT=1, FILE='Puntos.txt', ACCESS='sequential', ACTION='read')
!    READ(1,'(I3)') n
!    n=n-1
!    ALLOCATE(x(0:n))
!    ALLOCATE(y(0:n))
!    ALLOCATE(l(0:n))
!    DO i=0, n
!        READ(1,'(2F10.5)') x(i), y(i)
!    END DO
!    CLOSE(1)
 !//////////////////////////////////////////////////////////////////////   
    OPEN(UNIT=1, FILE='Datos.dat', STATUS='replace')
    OPEN(UNIT=2, FILE='Coeficientes.dat', STATUS='replace')
    PRINT*, '¿Cuántos puntos querés usar para graficar el polinomio?'
    READ*, m
    h=(x(n)-x(0))/m
    t=x(0)
    DO j=0, m
        l=1.0
        p=0.0
        DO k=0, n
            DO i=0, n
                IF (k/=i) THEN
                    l(k)=l(k)*(t-x(i))/(x(k)-x(i))
                END IF
            END DO
            WRITE(2,'(F10.3)', ADVANCE='no') l(k)
            p=p+l(k)*y(k)
        END DO
        WRITE(2,*)
        WRITE(1,'(2F10.3)') t,p
        t=t+h
    END DO
    DEALLOCATE(x,y,l)
    CLOSE(1, STATUS='keep')
    CLOSE(2, STATUS='keep')
    CALL SYSTEM("gnuplot -persist 'Lagrange_script.p'")
END PROGRAM

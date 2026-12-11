Program raices
implicit none
integer op
!///////////////////////////////////////////////////////////////////////

write(*,*) '¿te acordaste de cambiar f(x),df(x) y/o g(x), no?'
write(*,*)
write(*,*)'Cual metodo desea usar?'
write(*,*)'1-Biseccion'
write(*,*)'2-Newton-Raphson'
write(*,*)'3-Punto Fijo'
write(*,*)'4-Punto Fijo Sistemático'
read(*,*) op

select case (op)
    case(1)
           call biseccion
    case(2)
           call newton
    case(3)
           call puntoFijo
    case(4)
           call puntoFijoSistematico
end select


!///////////////////////////////////////////////////////////////////////
CONTAINS
!----------------------------------------------------------------------

! Función no lineal
FUNCTION f( x )
REAL(8) f, x
                                !<<<<<<<<<<<<IMPORTANTE
f = cosh(x)*cos(x)+1
! f=cos(x)-2.**(-x)
                                !<<<<<<<<<<<<IMPORTANTE
end function

!-----------------------------------------------------------------------

! Función Derivada de f(x)
FUNCTION df( x )
REAL(8) df, x
                                !<<<<<<<<<<<<IMPORTANTE
df = (exp(x)*(cos(x)-sin(x)) - exp(-x)*(cos(x)+sin(x)))/2.0
!df= (log(2.)/2.**(x))- sin(x)
                                !<<<<<<<<<<<<IMPORTANTE
END FUNCTION

!-----------------------------------------------------------------------!

!g(x) (Para punto fijo)
FUNCTION g( x )
REAL(8) g, x
                                !<<<<<<<<<<<<IMPORTANTE
g = acos(-1.0 / cosh(x))
                                !<<<<<<<<<<<<IMPORTANTE
END FUNCTION

!-----------------------------------------------------------------------
!Derivada máxima
function maxDeriv(a,b)
!     integer iter,maxiter
     real(8) a,i,b,paso,maxDeriv,aux
       paso=(abs(a-b))/20
       i=a
       aux=0
!       iter=0
!       maxiter=5
       do while (i<b)
              if(abs(df(i)) > abs(aux)) then! .and. (iter <= maxiter)) then
              aux=df(i)
              i=i+paso
            !  iter=iter+1
              end if      
      end do
       maxDeriv=aux 
end function        

!-----------------------------------------------------------------------

subroutine puntoFijoSistematico
! Método de Punto Fijo Sistematico
     INTEGER max_iter, iter
     REAL(8) x, error, tol, lambda, b,inicio
     WRITE (*,'(A15)', advance = 'no') "Valor Inicial: "
     READ *, x
     inicio=x
     WRITE (*,'(A15)', advance = 'no') "Valor Final: " !Esto es asi? 
     !si o si hay que definir un valor final?
     READ *, b
     WRITE (*,'(A33)', advance = 'no') "Cantidad maxima de iteraciones: "
     READ *, max_iter
     WRITE (*,'(A12)', advance = 'no') "Tolerancia: "
     READ *, tol
     error = 2*tol
     Iter = 0
     lambda = 1/maxDeriv(x,b)
!          open(UNIT=1, FILE='pfs.dat', STATUS='replace')!////////////
!          write(1,'(2F15.10)') x,0.!///////////////////
     DO WHILE ((error >= tol) .AND. (iter <= max_iter))
!          write(1,'(2F15.10)') x,(x - lambda*f(x))!///////////////////
       x = x - lambda*f(x)
       WRITE(*, '(I5, 2F15.10)') iter, x, f(x)
       error = abs(f(x))
       iter = iter + 1
     END DO
            open(unit=5, file='raices.dat', status='replace')
            write(5,'(2F15.6)') x,f(x)
            close(5)
     call Escribe_Puntos_pfs(inicio,x)
end subroutine puntoFijoSistematico

!-----------------------------------------------------------------------

subroutine puntoFijo
! Método de Punto Fijo
     INTEGER max_iter, iter
     REAL(8) x, error, tol, inicio
     WRITE (*,'(A15)', advance = 'no') "Valor Inicial: "
     READ *, x
     inicio=x
     WRITE (*,'(A33)', advance = 'no')"Cantidad maxima de iteraciones: "
     READ *, max_iter
     WRITE (*,'(A12)', advance = 'no') "Tolerancia: "
     READ *, tol
       error = 2*tol
       iter = 0

        DO WHILE ((error >= tol) .AND. (iter <= max_iter))
         x = g(x)
         WRITE(*, '(I5, 2F15.10)') iter, x, f(x)

         error = abs(f(x))
         iter = iter + 1
        END DO
call Escribe_Puntos_pf(inicio,x)
end subroutine puntoFijo

!-----------------------------------------------------------------------

subroutine newton
! Método de Newton-Raphson
     INTEGER max_iter, iter
     REAL(8) x, error, tol, inicio
     WRITE (*,'(A15)', advance = 'no') "Valor Inicial: "
     READ *, x
     inicio=x
     WRITE (*,'(A33)', advance = 'no') "Cantidad maxima de iteraciones: "
     READ *, max_iter
     WRITE (*,'(A12)', advance = 'no') "Tolerancia: "
     READ *, tol
     error = 2*tol
     iter = 0
          open(UNIT=1, FILE='newton.dat', STATUS='replace')!////////////
          write(1,'(2F15.10)') x,0.!///////////////////
          write(1,'(2F15.10)') x,f(x)!///////////////////
       DO WHILE ((error >= tol) .AND. (iter <= max_iter))
          x = x - f(x) / df(x)
          WRITE(*, '(I5, 2F15.10)') iter, x, f(x)
          write(1,'(2F15.10)') x,0.!///////////////////
          write(1,'(2F15.10)') x,f(x)!///////////////////

          error = abs(f(x))
          iter = iter + 1
       END DO
           close(1)
           CALL Escribe_Puntos_newton(inicio,x)
end subroutine newton

!-----------------------------------------------------------------------

subroutine biseccion
! Metodo de Biseccion
     INTEGER n, i
     REAL(8) a, b, m, error,inicio,fin
     WRITE (*,'(A20)', advance = 'no') "Extremo Izquierdo: "
     READ *, a
     inicio=a
     WRITE (*,'(A18)', advance = 'no')"Extremo Derecho: "
     READ *, b
     fin=b
     WRITE (*,'(A8)', advance = 'no') "Error: "
     READ *, error
     ! Calcula la cantidad máxima de iteraciones
     n = FLOOR((log(abs(b-a)/ error))/log( 2.0 ) + 0.5)
     ! Inicializa el contador de iteraciones
     i=0
     DO i = 1, n
        WRITE(*, '(I5, 3F15.10)') i, a, b, b-a
        ! Calcula el punto medio del sub-intervalo
        m = (a+b)/2.0
        ! Determina el sub-intervalo que contiene a la raíz
        IF (f(a)*f(m) < 0 ) THEN
           b = m
         ELSE
           a = m
        ENDIF
     END DO
            open(unit=5, file='raices.txt', status='replace')
            write(5,'(2F15.6)') a,f(a)
            close(5)
            CALL Escribe_Puntos_pfs(inicio,fin)
end subroutine biseccion
!-----------------------------------------------------------------------

!-----------------------------------------------------
        subroutine Escribe_Puntos_newton(a,b) !SUBRUTINA PARA PLOTEAR EL POLINOMIO
            integer puntos
            real(8) fin,inicio,paso,x,a,b
            !AUTOEXPLICATIVO, CAMBIAR DE SER NECESARIO
            !¿deberia hacer que esto se defina según los puntos dato?
            puntos=200
            paso=abs(b-a)/puntos
            if (b>=a) then 
              inicio=a
              fin=b
            end if
            if (b<a) then
              inicio=b
              fin=a
              end if
            x=inicio-(abs(inicio)/8)
            open(unit=1, file='funcion.txt', status='replace')
            open(unit=5, file='raices.txt', status='replace')
            write(5,'(5F15.6)') fin,f(fin)
           do while (x<(fin+(abs(inicio)/8))) !le agrego un paso para que agregue el ultimo
            write(1,'(2F15.6)') x,f(x)
            x=x+paso

           end do
        close(1)

        call system("C:\gnuplot\bin\gnuplot.exe -persist script.p")   
        end subroutine Escribe_Puntos_newton
!-------------------------------------------------
        subroutine Escribe_Puntos_pf(a,b) !SUBRUTINA PARA PLOTEAR LA SOLUCION DE PUNTO FIJO
            integer puntos
            real(8) fin,inicio,paso,x,a,b
            !AUTOEXPLICATIVO, CAMBIAR DE SER NECESARIO
            !¿deberia hacer que esto se defina según los puntos dato?
            puntos=200
            paso=abs(b-a)/puntos
            if (b>=a) then 
              inicio=a
              fin=b
            end if
            if (b<a) then
              inicio=b
              fin=a
              end if
            x=inicio
            open(unit=1, file='funcion.dat', status='replace')
            open(unit=5, file='raices.dat', status='replace')
            write(5,'(5F15.6)') fin,f(fin),g(fin)
           do while (x<(fin+(abs(inicio)/2))) !le agrego un paso para que agregue el ultimo
            write(1,'(5F15.6)') x,f(x),g(x),x
            x=x+paso

           end do
        close(1)
        close(5)
        call system("C:\gnuplot\bin\gnuplot.exe -persist scriptpf.p")   
        end subroutine Escribe_Puntos_pf
!-------------------------------------------------
!-------------------------------------------------
        subroutine Escribe_Puntos_pfs(a,b) !SUBRUTINA PARA PLOTEAR LA SOLUCION DE PUNTO FIJO
            integer puntos
            real(8) fin,inicio,paso,x,a,b
            !AUTOEXPLICATIVO, CAMBIAR DE SER NECESARIO
            !¿deberia hacer que esto se defina según los puntos dato?
            puntos=200
            paso=abs(b-a)/puntos
            if (b>=a) then 
              inicio=a
              fin=b
            end if
            if (b<a) then
              inicio=b
              fin=a
              end if
            x=inicio
            open(unit=1, file='funcion.dat', status='replace')
!            open(unit=5, file='raices.dat', status='replace')
!            write(5,'(2F15.6)') b,f(b)
           do while (x<(fin+(abs(inicio)/2))) !le agrego un paso para que agregue el ultimo
            write(1,'(3F15.6)') x,f(x) !,x
            x=x+paso

           end do
        close(1)
!        close(5)
        call system("C:\gnuplot\bin\gnuplot.exe -persist scriptpfs.p")   
        end subroutine Escribe_Puntos_pfs
!-------------------------------------------------
end program

PROGRAM G2EJ17

USE MetodosPVI_EDO  !No usa al modulo Derivada

IMPLICIT NONE

!Declaración de Variables
!INTEGER, PARAMETER :: CantEc = 2

REAL(8), DIMENSION(0:CantEc) :: Vec_i
REAL(8) Ls, h, tol
LOGICAL loop
INTEGER opcion

!Programa Principal
OPEN(UNIT=2, FILE='SolucionNumerica.txt', STATUS='replace')
WRITE(*,*) 'Ingrese condiciones iniciales.'
READ(*,*) Vec_i !Lee el vector tantas veces como componentes tenga
WRITE(*,*) 'Ingrese el limite superior del intervalo.' ! No pido el inferior ya que es x0
READ(*,*) Ls
WRITE(*,*) 'Ingrese el paso(h).'
READ(*,*) h
WRITE(*,*) 'Ingrese la tolerancia máxima.'
READ(*,*) tol
loop = .true.
CALL SYSTEM("clear") !Limpiamos el buffer de cualquier caracter o número que haya quedado
DO WHILE (loop)
    WRITE(*,*) 'Ingrese el método por el cual desea resolver la EDO.'
    WRITE(*,*) '1. Euler Simple.'
    WRITE(*,*) '2. Euler Modificado (Heun).'
    WRITE(*,*) '3. Euler Mejorado.'
    WRITE(*,*) '4. Runge-Kutta de 4to Orden.'
    WRITE(*,*) '5. Runge-Kutta-Fehlberg.'
    WRITE(*,*) '0. Finalizar.'
    WRITE(*,*)
    WRITE(*,'(A)', advance='no') 'Opcion: '
    READ(*,*) opcion
    CALL SYSTEM("clear")
    
    SELECT CASE (opcion)
    CASE(0)
        loop = .false.
    CASE(1)
        CALL EulerSimple (Vec_i, CantEc, Ls, h, tol)
        loop = .false.
    CASE(2)
        CALL EulerModificado (Vec_i, CantEc, Ls, h, tol)
        loop = .false.
    CASE(3)
        CALL EulerMejorado (Vec_i, CantEc, Ls, h, tol)
        loop = .false.
    CASE(4)
        CALL RK4 (Vec_i, CantEc, Ls, h, tol)
        loop = .false.
    CASE(5)
        CALL RKF (Vec_i, CantEc, Ls, h, tol)
        loop = .false.
    CASE DEFAULT
        WRITE(*,*) 'Opcion incorrecta.'
    END SELECT
END DO
CLOSE(2)
CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist Script.p")

CONTAINS

END PROGRAM




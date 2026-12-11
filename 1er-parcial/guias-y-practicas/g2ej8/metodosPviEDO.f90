!modulo metodos

MODULE MetodosPVI_EDO

USE Derivada

IMPLICIT NONE

CONTAINS

SUBROUTINE EulerSimple (Vec_i, CantEc, Ls, h, tol)

!Metodo de Euler Simple
INTEGER, INTENT(IN) :: CantEc
REAL(8), INTENT(IN), DIMENSION(0:CantEc) :: Vec_i
REAL(8), INTENT(IN) :: Ls, tol
REAL(8), DIMENSION(0:CantEc) :: Vec, VAux1, VAux2
INTEGER iter
REAL(8) h
LOGICAL h_adecuado

!Cuerpo
WRITE(2,'(I5, 2F10.6)') 0, Vec_i

Vec = Vec_i
iter = 0
DO WHILE (Vec(0) < Ls)
    iter = iter + 1
    VAux1 = Vec
    VAux2 = Vec
    h_adecuado = .false.
    DO WHILE (h_adecuado .eqv. .false.)
        VAux1 = VAux1 + h* vprima(VAux1)
        VAux2 = VAux2 + h / 2.0 * vprima(VAux2)
        VAux2 = VAux2 + h / 2.0 * vprima(VAux2)
        IF ((maxval(abs(VAux1 - VAux2)) > tol)) THEN
            h = h / 2.
        !ELSE IF ((maxval(abs(Vec2 - Vec3)) < tol / 1000000.)) THEN
        !       h = h * 2.
                ELSE          ! Optamos por nunca agrandar el h, en el caso de contemplar el caso de agrandar el h, la tolerancia debería ser muy pequeña
                    h_adecuado = .true.
        END IF
        VAux1 = Vec !Vuelvo a dejar los vectores como estaban, para una posible nueva iteración del ciclo.
        VAux2 = Vec
    END DO
    Vec = Vec + h* vprima(Vec)
    WRITE(2,'(I5, 2F10.6)') iter, Vec
END DO

END SUBROUTINE EulerSimple

SUBROUTINE EulerModificado (Vec_i, CantEc, Ls, h, tol)

!Metodo de Euler Modificado
INTEGER, INTENT(IN) :: CantEc
REAL(8), INTENT(IN), DIMENSION(0:CantEc) :: Vec_i
REAL(8), INTENT(IN) :: Ls, tol
REAL(8), DIMENSION(0:CantEc) :: Vec, VAux1, VAux2
INTEGER iter
REAL(8) h
LOGICAL h_adecuado

!Cuerpo
WRITE(2,'(I5, 2F10.6)') 0, Vec_i

Vec = Vec_i
iter = 0
DO WHILE (Vec(0) < Ls)
    iter = iter + 1
    VAux1 = Vec
    VAux2 = Vec
    h_adecuado = .false.
    DO WHILE (h_adecuado .eqv. .false.)
        VAux1 = VAux1 + h / 2.0 *(vprima(VAux1) + vprima((VAux1 + h*vprima(VAux1)))) ! El dos como REAL // Vec + h*vprima(Vec) = Vec(x+h,y+k)
        VAux2 = VAux2 + h / 4.0 *(vprima(VAux2) + vprima((VAux2 + h / 2.0 *vprima(VAux2))))
        VAux2 = VAux2 + h / 4.0 *(vprima(VAux2) + vprima((VAux2 + h / 2.0 *vprima(VAux2))))
        IF ((maxval(abs(VAux1 - VAux2)) > tol)) THEN
            h = h / 2.
        !ELSE IF ((maxval(abs(Vec2 - Vec3)) < tol / 1000000.)) THEN
        !       h = h * 2.
                ELSE          ! Optamos por nunca agrandar el h, en el caso de contemplar el caso de agrandar el h, la tolerancia debería ser muy pequeña
                    h_adecuado = .true.
        END IF
        VAux1 = Vec !Vuelvo a dejar los vectores como estaban, para una posible nueva iteración del ciclo.
        VAux2 = Vec
    END DO
    Vec = Vec + h / 2.0 *(vprima(Vec) + vprima((Vec + h*vprima(Vec))))
    WRITE(2,'(I5, 2F10.6)') iter, Vec
END DO

END SUBROUTINE EulerModificado

SUBROUTINE EulerMejorado (Vec_i, CantEc, Ls, h, tol)

!Metodo de Euler Mejorado
INTEGER, INTENT(IN) :: CantEc
REAL(8), INTENT(IN), DIMENSION(0:CantEc) :: Vec_i
REAL(8), INTENT(IN) :: Ls, tol
REAL(8), DIMENSION(0:CantEc) :: Vec, VAux1, VAux2
INTEGER iter
REAL(8) h
LOGICAL h_adecuado

!Cuerpo
WRITE(2,'(I5, 2F10.6)') 0, Vec_i !Escribo en el archivo los valores iniciales

Vec = Vec_i
iter = 0
DO WHILE (Vec(0) < Ls)
    iter = iter + 1
    VAux1 = Vec
    VAux2 = Vec
    h_adecuado = .false.
    DO WHILE (h_adecuado .eqv. .false.)
        VAux1 = VAux1 + h * vprima(VAux1 + h / 2.0 * vprima(VAux1))  !REVISARRRRRRRRRRRRRRRRRRR
        VAux2 = VAux2 + h / 2.0 * vprima(VAux2 + h / 4.0 * vprima(VAux2))
        VAux2 = VAux2 + h / 2.0 * vprima(VAux2 + h / 4.0 * vprima(VAux2))
        IF ((maxval(abs(VAux1 - VAux2)) > tol)) THEN
            h = h / 2.
        !ELSE IF ((maxval(abs(Vec2 - Vec3)) < tol / 1000000.)) THEN
        !       h = h * 2.
                ELSE          ! Optamos por nunca agrandar el h, en el caso de contemplar el caso de agrandar el h, la tolerancia debería ser muy pequeña
                    h_adecuado = .true.
        END IF
        VAux1 = Vec !Vuelvo a dejar los vectores como estaban, para una posible nueva iteración del ciclo.
        VAux2 = Vec
    END DO
    Vec = Vec + h * vprima(Vec + h / 2.0 * vprima(Vec))
    WRITE(2,'(I5, 2F10.6)') iter, Vec
END DO

END SUBROUTINE EulerMejorado

SUBROUTINE RK4 (Vec_i, CantEc, Ls, h, tol)

!Metodo de Runge-Kutta de 4to Orden
INTEGER, INTENT(IN) :: CantEc
REAL(8), INTENT(IN), DIMENSION (0:CantEc) :: Vec_i
REAL(8), INTENT(IN) :: tol, Ls
REAL(8) h
INTEGER iter
REAL(8), DIMENSION (0:CantEc) :: Vec

!Cuerpo
WRITE(2,'(I5, 2F12.6)') 0, Vec_i !Escribo en el archivo los valores iniciales

Vec = Vec_i
iter = 0
DO WHILE (Vec(0) < Ls)
    iter = iter + 1
    CALL Nuevo_h_RK4 (Vec, h, tol) !Llamo con Vec ya que el mismo no se verá alterado.
    CALL RK4_sub (Vec, h)
    WRITE(2,'(I5, 2F12.6)') iter, Vec
END DO

END SUBROUTINE RK4

SUBROUTINE RK4_sub (Vec, h)
!Parte que contiene los cálculos del método de RK4

!Variables
REAL(8), DIMENSION (0:CantEc) :: Vec, K1, K2, K3, K4
REAL(8), INTENT(IN) :: h

!Cuerpo
K1 = h * vprima(Vec)
K2 = h * vprima(Vec + K1 / 2.0)
K3 = h * vprima(Vec + K2 / 2.0)
K4 = h * vprima(Vec + K3)
Vec = Vec + 1.0/6.0 *(K1 + 2.0 * K2 + 2.0 * K3 + K4) 

END SUBROUTINE RK4_sub

SUBROUTINE Nuevo_h_RK4 (Vec, h, tol)

!Variables
REAL(8), INTENT(INOUT) :: h
REAL(8), INTENT(IN) :: tol
REAL(8), DIMENSION (0:CantEc) :: Vec, VAux1, VAux2
LOGICAL h_adecuado

!Cuerpo
VAux1 = Vec
VAux2 = Vec
h_adecuado = .false.
DO WHILE (h_adecuado .eqv. .false.)
    CALL RK4_sub (VAux1, h)
    CALL RK4_sub (VAux2, h / 2.0) !Llamo nuevamente para obtener el mismo Y*n+1 pero ahora con 2 pasos h/2
    CALL RK4_sub (VAux2, h / 2.0) 
    IF ((maxval(abs(VAux1 - VAux2)) > tol)) THEN
            h = h / 2.
        !ELSE IF ((maxval(abs(Vec2 - Vec3)) < tol / 1000000.)) THEN
        !       h = h * 2.
            ELSE          ! Optamos por nunca agrandar el h, en el caso de contemplar el caso de agrandar el h, la tolerancia debería ser muy pequeña
                h_adecuado = .true.
    END IF
    VAux1 = Vec !Vuelvo a dejar los vectores como estaban, para una posible nueva iteración del ciclo.
    VAux2 = Vec
END DO
    
END SUBROUTINE Nuevo_h_RK4

SUBROUTINE RKF (Vec_i, CantEc, Ls, h, tol)

!Metodo de Runge-Kutta-Fehlberg de 6to Orden
INTEGER, INTENT(IN) :: CantEc
REAL(8), INTENT(IN), DIMENSION (0:CantEc) :: Vec_i
REAL(8), INTENT(IN) :: tol, Ls
REAL(8)  h
INTEGER iter
REAL(8), DIMENSION (0:CantEc) :: Vec, VAux, E !Necesito el error, debo declararlo en RKF

!Cuerpo
E = 0
WRITE(2,'(I5, 4F12.6)') 0, Vec_i , E !Escribo en el archivo los valores iniciales

Vec = Vec_i
iter = 0
DO WHILE (Vec(0) < Ls)
    iter = iter + 1
    VAux = Vec
    CALL RKF_sub (VAux, E, h)
    CALL Nuevo_h_RKF (h, tol, E)
    CALL RKF_sub (Vec, E, h)
    WRITE(2,'(I5, 4F12.6)') iter, Vec, E
END DO

END SUBROUTINE RKF

SUBROUTINE RKF_sub (Vec, E, h)
!Parte que contiene los cálculos del método de RKF

!Variables
REAL(8), DIMENSION (0:CantEc) :: Vec, K1, K2, K3, K4, K5, K6, E !Los K sub i serán vectores que contendrán a las variables x, y, etc. en sus componentes
REAL(8), INTENT(IN) :: h

!Cuerpo
K1 = h * vprima(Vec)
K2 = h * vprima(Vec + K1 / 4.0)
K3 = h * vprima(Vec + K1 * 3.0 / 32.0 + K2 * 9.0 / 32.0)
K4 = h * vprima(Vec + K1 * 1932.0 / 2197.0 - K2 * 7200.0 / 2197.0 + K3 * 7296.0 / 2197.0)
K5 = h * vprima(Vec + K1 * 439.0 / 216.0 - K2 * 8.0 + K3 * 3680.0 / 513.0 - K4 * 845.0 / 4104.0)
K6 = h * vprima(Vec - K1 * 8.0 / 27.0 + K2 * 2.0 - K3 * 3544.0 / 2565.0 + K4 * 1859.0 / 4104.0 - K5 * 11.0 / 40.0)
Vec = Vec + (K1 * 25.0 / 216.0 + K3 * 1408.0 / 2565.0 + K4 * 2197.0 / 4104.0 - K5 / 5.0)
E = (K1 / 360.0 - K3 * 128.0 / 4275.0 - K4 * 2197.0 / 75240.0 + K5 / 50.0 + K6 * 2.0 / 55.0)

END SUBROUTINE RKF_sub

SUBROUTINE Nuevo_h_RKF (h, tol, E)

!Variables
REAL(8), INTENT(INOUT) :: h
REAL(8), INTENT(IN) :: tol
REAL(8) a, aux, Error
REAL(8), DIMENSION (0:CantEc) :: E

!Cuerpo
Error = maxval(abs(E))  !Tomamos el mayor valor del vector
IF (tol >= Error) THEN
    a = 0.2
ELSE
    a = 0.22
END IF
IF (Error .NE. 0.) THEN ! El operador .NE. significa DISTINTO (/=)
    aux = tol / Error
    aux = abs(aux)
    aux = aux**a
    h = h * aux
END IF

END SUBROUTINE Nuevo_h_RKF

END MODULE 

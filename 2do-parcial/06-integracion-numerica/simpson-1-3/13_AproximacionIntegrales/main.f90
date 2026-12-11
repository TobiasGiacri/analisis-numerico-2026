PROGRAM prog_aprox_integrales

! Constantes
INTEGER, PARAMETER :: puntos = 16
REAL(8), PARAMETER :: paso_h = 0.1
REAL(8) vector(puntos), paso_r, area
INTEGER paso

! Programa

! Definir puntos.
DO paso = 1, puntos
    paso_r = paso * paso_h
    vector(paso) = f(paso_r)
END DO

! Trapecios.
area = trapecios(puntos, paso_h, vector)
write (*, '("Integral aproximada por trapecios: " 1F10.8)'), area

! Simpson 1/3 (Solo si es impar)
if ((puntos .GE. 3) .AND. (mod(puntos, 2) .EQ. 1)) THEN
    area = simpson_1_3(puntos, paso_h, vector)
    WRITE (*, '("Integral aproximada por 1/3 Simpson: " 1F10.8)'), area
ELSE
    PRINT *, "No puede ser resuelto por 1/3 Simpson."
END IF

! Simpson 3/8 (Solo si es multiplo de 3k + 1 con k >= 1)
if ((puntos .GE. 4) .AND. (mod(puntos, 3) .EQ. 1)) THEN
    area = simpson_3_8(puntos, paso_h, vector)
    WRITE (*, '("Integral aproximada por 3/8 Simpson: " 1F10.8)'), area
ELSE
    PRINT *, "No puede ser resuelto por 3/8 Simpson."
END IF

! Solo si tiene una potencia de 2 + 1 de puntos.
if ((puntos .GE. 2) .AND. potencia_de_2(puntos)) THEN
    area = romberg(puntos, paso_h, vector)
    WRITE (*, '("Integral aproximada por Romberg: " 1F10.8)'), area
ELSE
    PRINT *, "No puede ser resuelto por Romberg."
END IF

! Subrutinas y funciones
CONTAINS

! Función para generar los datos.
FUNCTION f(x)
    REAL(8), INTENT(IN) :: x
    REAL(8) f
    f = dcos(x)
END FUNCTION

! Aproxima la integral de una función mediante trapecios.
! n cantidad de puntos.
! h paso entre puntos.
! v puntos dato de tamaño n.
FUNCTION trapecios(n, h, v)
    INTEGER n
    REAL(8) v(n), h, trapecios
    trapecios = (h / 2.0) * (v(1) + 2.0 * SUM(v(2:n-1)) + v(n))
END FUNCTION

! Aproxima la integral de una función mediante 1/3 Simpson.
! n cantidad de puntos.
! h paso entre puntos.
! v puntos dato de tamaño n
FUNCTION simpson_1_3(n, h, v)
    INTEGER n
    REAL(8) v(n), h, simpson_1_3
    simpson_1_3 = (h / 3.0) * (v(1) + 4.0 * SUM(v(2:n-1:2)) + 2.0 * SUM(v(3:n-2:2)) + v(n))
END FUNCTION

! Aproxima la integral de una función mediante 3/8 Simpson.
! n cantidad de puntos.
! h paso entre puntos.
! v puntos dato de tamaño n
FUNCTION simpson_3_8(n, h, v)
    INTEGER n
    REAL(8) v(n), h, simpson_3_8
    simpson_3_8 = (h * (3.0 / 8.0)) * (v(1) + 3.0 * SUM(v(2:n-1:3)) + 3.0 * SUM(v(3:n-1:3)) + 2.0 * SUM(v(4:n-1:3)) + v(n))
END FUNCTION

! Verifica si el entero es potencia de 2.
FUNCTION potencia_de_2(n)
    INTEGER n, pot
    LOGICAL potencia_de_2
    pot = 1
    DO WHILE (pot < n)
        pot = pot * 2
    END DO

    potencia_de_2 = n .EQ. pot
END FUNCTION

! Aproxima la integral de una función mediante Romberg.
! n cantidad de puntos.
! h paso entre puntos.
! v puntos dato de tamaño n
FUNCTION romberg(n, h, v)
    INTEGER n, nt, step, i, j, nv
    REAL(8) v(n), h, romberg
    REAL(8), ALLOCATABLE :: t(:)
    step = n - 1
    nt = LOG(REAL(step)) / LOG(2.0)
    ALLOCATE(t(0:nt))
    DO i = 0, nt
        t(i) = trapecios(((n-1)/step) + 1, step * h, v(::step))
        step = step / 2
    END DO

    nv = nt - 1
    DO j=2, nt+1
        DO i=0, nv
            t(i) = (4 ** (j-1) * t(i+1) - t(i)) / (4 ** (j-1) - 1)
        ENDDO
        nv = nv - 1
    ENDDO

    romberg = t(0)
    DEALLOCATE(t)
END FUNCTION

END PROGRAM

PROGRAM prog_edo

IMPLICIT NONE

! Constantes
INTEGER, PARAMETER :: prob_n = 3
REAL(8), PARAMETER :: prob_tolerancia = 0.00001
REAL(8) prob_vector(prob_n), prob_paso, prob_err_estimado(prob_n), prob_paso_max

! Programa

OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')
prob_err_estimado(:) = 0.0
prob_vector(1) = 0.0
prob_vector(2) = 0.0
prob_vector(3) = 10.0
prob_paso = 0.1
prob_paso_max = 0.2
DO WHILE (prob_vector(1) <= 4.0)
    ! Modificar ajuste_paso_1 para el metodo deseado.
    prob_paso = ajuste_paso_1(prob_vector, prob_paso, prob_tolerancia, prob_n, prob_paso_max)
    !prob_paso = ajuste_paso_2(prob_vector, prob_paso, prob_tolerancia, prob_n)
    !prob_vector = euler_simple_paso(prob_vector, prob_paso, prob_n)
    !prob_vector = euler_modificado_paso(prob_vector, prob_paso, prob_n)
    prob_vector = rk_paso(prob_vector, prob_paso, prob_n)
    !prob_vector = rkf_paso(prob_vector, prob_paso, prob_err_estimado, prob_n)
    WRITE (2, '(2F20.8)'), prob_vector(1), prob_vector(2)
END DO
CLOSE(2)

! Generar Script GNUPLOT
OPEN(UNIT=2, FILE ='script.p', STATUS='REPLACE')
WRITE(2, '(A)') 'set autoscale'
WRITE(2, '(A)') 'unset log'
WRITE(2, '(A)') 'unset label'
WRITE(2, '(A)') 'set xtic auto'
WRITE(2, '(A)') 'set ytic auto'
WRITE(2, '(A)') 'set grid'
WRITE(2, '(A)') 'set title "Titulo"'
WRITE(2, '(A)') 'set xlabel "x"'
WRITE(2, '(A)') 'set ylabel "y"'
WRITE(2, '(A)') 'plot "archA.dat" using 1:2 title "Archivo A" with lines'
!WRITE(2, '(A)') 'plot "archA.dat" using 1:2 title "Archivo A" with lines,\'
!WRITE(2, '(A)') '"archB.dat" using 1:2 title "Archivo B" with lines'
CLOSE(2)

! Graficar con GNUPLOT
! En Windows
 CALL SYSTEM ("gnuplot -persist script.p")

! En Linux
! CALL SYSTEM ("gnuplot -persist 'script.p'")

! Subrutinas y funciones
CONTAINS

! Calcula la norma vectorial maxima
FUNCTION norma_vec_m(v, n)
    INTEGER n, i
    REAL(8) :: norma_vec_m
    REAL(8), DIMENSION(n) :: v
    norma_vec_m = ABS(v(1))
    DO i = 2, n
        norma_vec_m = MAX(norma_vec_m, ABS(v(i)))
    END DO
END FUNCTION

! Función V' de n dimensiones
FUNCTION v_prima(v, n)
    INTEGER n
    REAL(8), DIMENSION(n) :: v, v_prima
    v_prima(1) = 1.0
    v_prima(2) = v(3)
    v_prima(3) = -10.0
END FUNCTION v_prima

! Metodo de Euler Simple
FUNCTION euler_simple_paso(v, h, n)
    INTEGER n
    REAL(8), INTENT(IN) :: h
    REAL(8), DIMENSION(n) :: v, euler_simple_paso
    euler_simple_paso = v + h * v_prima(v, n)
END FUNCTION

! Metodo de Euler Modificado
FUNCTION euler_modificado_paso(v, h, n)
    INTEGER n
    REAL(8), INTENT(IN) :: h
    REAL(8), DIMENSION(n) :: v, vp, euler_modificado_paso
    vp = v_prima(v, n)
    euler_modificado_paso = v + h * (vp + v_prima(v + h * vp, n)) / 2.0
END FUNCTION

! Metodo de Runge-Kutta (4to orden)
FUNCTION rk_paso(v, h, n)
    INTEGER n
    REAL(8), INTENT(IN) :: h
    REAL(8), DIMENSION(n) :: v, k1, k2, k3, k4, rk_paso
    k1 = h*v_prima(v, n)
    k2 = h*v_prima(v+k1/2.0, n)
    k3 = h*v_prima(v+k2/2.0, n)
    k4 = h*v_prima(v+k3, n)
    rk_paso = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
END FUNCTION

! Metodo de Runge-Kutta-Fehlberg (6to orden)
! Devuelve error en el vector pasado como referencia
FUNCTION rkf_paso(v, h, err_estimado, n)
    INTEGER n
    REAL(8), INTENT(IN) :: h
    REAL(8), DIMENSION(n) :: v, k1, k2, k3, k4, k5, k6, err_estimado, rkf_paso
    k1 = h * v_prima(v, n)
    k2 = h * v_prima(v + k1/4.0, n)
    k3 = h * v_prima(v + (3.0*k1 + 9.0*k2)/32.0, n)
    k4 = h * v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0, n)
    k5 = h * v_prima(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0, n)
    k6 = h * v_prima(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 - 11.0*k5/40.0, n)
    rkf_paso = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
    err_estimado = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
END FUNCTION

! Ajuste de paso 1.
FUNCTION ajuste_paso_1(vi, hi, tolerancia, n, h_max)
    LOGICAL h_encontrado, h_duplicado, h_dividido
    INTEGER n
    REAL(8), INTENT(IN) :: hi, tolerancia
    REAL(8) :: ajuste_paso_1, error_ajuste, h, h_max
    REAL(8), DIMENSION(n) :: vi, v_sig_a, v_sig_b, v_sig_c
    h = hi

    ! Estrategia 1 para los primeros 3 metodos.
    h_encontrado = .FALSE.
    DO WHILE (.NOT. h_encontrado)
        !v_sig_a = euler_simple_paso(vi, h, n)
        !v_sig_b = euler_simple_paso(vi, h/2, n)
        !v_sig_c = euler_simple_paso(v_sig_b, h/2, n)
        !v_sig_a = euler_modificado_paso(vi, h, n)
        !v_sig_b = euler_modificado_paso(vi, h/2, n)
        !v_sig_c = euler_modificado_paso(v_sig_b, h/2, n)
        v_sig_a = rk_paso(vi, h, n)
        v_sig_b = rk_paso(vi, h/2, n)
        v_sig_c = rk_paso(v_sig_b, h/2, n)

        error_ajuste = norma_vec_m(v_sig_a - v_sig_c, n)
        IF ((error_ajuste > tolerancia) .AND. (.NOT. h_duplicado)) THEN
            h = h / 2
            h_dividido = .TRUE.
        ELSE IF ((error_ajuste < (tolerancia / 2)) .AND. (.NOT. h_dividido) .AND. (h <= (h_max / 2))) THEN
            h = h * 2
            h_duplicado = .TRUE.
        ELSE
            h_encontrado = .TRUE.
        END IF
    END DO

    ! Retornamos el nuevo paso.
    ajuste_paso_1 = h
END FUNCTION


! Ajuste de paso 2 (Solo RKF).
FUNCTION ajuste_paso_2(vi, hi, tolerancia, n)
    INTEGER n
    REAL(8), INTENT(IN) :: hi, tolerancia
    REAL(8) :: ajuste_paso_2, error_ajuste, h, alpha
    REAL(8), DIMENSION(n) :: vi, v_sig, error_estimado
    h = hi

    ! Estrategia 2 para RKF con error estimado.
    v_sig = rkf_paso(vi, h, error_estimado, n)
    error_ajuste = norma_vec_m(error_estimado, n)
    IF (error_ajuste <= tolerancia) THEN
      alpha = 0.2
    ELSE
      alpha = 0.22
    END IF

    h = h * ((tolerancia / error_ajuste) ** alpha)

    ! Retornamos el nuevo paso.
    ajuste_paso_2 = h
END FUNCTION

END PROGRAM

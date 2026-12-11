
program velocidad_terminal
    IMPLICIT NONE
    
    real :: g, c, m1, m2, t, t_inicial, t_final, dt, v1, v2
    integer :: n, i
    character(len=100) :: archivo_salida

    
    g = 9.81D0
    c = 12.5D0
    m1 = 80.0D0
    m2 = 40.0D0
    
    t_inicial = 0.0D0 
    t_final = 10.0D0 
    
    n = 100 ! Número de puntos
    dt = (t_final - t_inicial) / real(n - 1) ! incremento, lo podes hacer variar en base el numero de puntos que quieras
    archivo_salida = "velocidad_terminal.dat" ! guardo los resultados de calculo en un file

    
    open(unit=10, file=archivo_salida, status="replace", action="write")

    ! Escribir encabezado en el archivo
    write(10, '(A)') "# t(s) v1(m/s) v2(m/s)"

    ! Calcular y guardar los valores de velocidad para cada tiempo
    do i = 0, n - 1
        t = t_inicial + i * dt
        v1 = calcular_velocidad(g, m1, c, t)
        v2 = calcular_velocidad(g, m2, c, t)
        write(10, '(F8.3, 2F12.3)') t, v1, v2
    end do

    
    close(10)
    
    ! El script lo cree por aca 
    open(unit=2, file='graficar_velocidad.p', status='replace', action='write')  !archivo para el script de Gnuplot
    write(2, '(A)') 'set title "velocidad de 2 cuarpos"'
    write(2, '(A)') 'set xlabel "tiempo (s)"'
    write(2, '(A)') 'set ylabel "velocidad (m/s)"'
    write(2, '(A)') 'set grid'
    write(2, '(A)') 'set key outside'
    write(2, '(A)') 'plot "velocidad_terminal.dat" using 1:2 with lines title "Cuerpo 1" lt 3 lw 2, \'
    write(2, '(A)') '     "velocidad_terminal.dat" using 1:3 with lines title "Cuerpo 2" lt 7 lw 2'
    close(2)

    ! uso gnuplot lo muestro y lo guardo
    call system("gnuplot -persist graficar_velocidad.p")

contains
    real function calcular_velocidad(g, m, c, t)
        implicit none
        real, intent(in) :: g, m, c, t
        calcular_velocidad = g * m / c * (1.0 - exp(-c / m * t))
    end function calcular_velocidad

end program velocidad_terminal
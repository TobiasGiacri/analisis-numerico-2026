program ejercicio
    use EDDP
    use arreglos
    use SELs

    implicit none
    
    real(8) t0, x0, xf, tf, tol, r, x
    integer(4) particionx, particiont, i
    real(8), dimension(:), allocatable :: ini
    character(len=20) archivo
    type(frontera) pi, pd

    x0 = 0.
    xf = 1.
    t0 = 0.
    tf = 32.
    particionx = 19
    particiont = 1000
    allocate(ini(particionx))
    x = x0
    do i = 0, particionx
        ini(i) = 50*sin(3.141592*x/xf)
        x = x+5e-2
    end do
    archivo = 'resultados.dat'
    !pi = formularProblemaImplicito(x0, xf, particionx, t0, tf, particiont, &
    !    ini, internos, cIzquierda, cDerecha)
    r = 1 * 0.1 / (5e-2)**2.
    pi%tipo = DIRICHLET
    pi%valor = ini(0)
    pd%tipo = DIRICHLET
    pd%valor = ini(ubound(ini,1))
    tol = 5e-2
    write(*, *) r
    call implicitoThomas(ini, pi, pd, x0, xf, t0, tf, erre, particionx, particiont, archivo)

contains

function erre(dx, dt)
    real(8), intent(in) :: dx, dt
    real(8) erre

    erre = 1 * dt / (dx)**2.
end function erre

subroutine internos(pi, i, d, ld, rd, term_ind)
    type(ParabolicasImplicito), intent(inout) :: pi
    integer(4), intent(in) :: i
    real(8), dimension(:) :: d, ld, rd, term_ind
    real(8) r
    real(8), parameter :: alfa = 1

    r = alfa * pi%dt / pi%dx**2.
    d(i) = 2. + 2.*r
    ld(i) = -r
    rd(i) = -r
    term_ind(i) = r * (pi%u(i+1) + pi%u(i-1)) + (2. - 2.*r) * pi%u(i)
end subroutine internos

subroutine cIzquierda(pi, i, d, ld, rd, term_ind)
    type(ParabolicasImplicito), intent(inout) :: pi
    integer(4), intent(in) :: i
    real(8), dimension(:) :: d, ld, rd, term_ind
    real(8) r
    real(8), parameter :: alfa = 1

    r = alfa * pi%dt / pi%dx**2.
    d(i) = 2. + 2.*r
    ld(i) = 0.
    rd(i) = -2.*r
    term_ind(i) = 2.*r*pi%u(i+1) + (2. - 2.*r) * pi%u(i)
end subroutine cIzquierda

subroutine cDerecha(pi, i, d, ld, rd, term_ind)
    type(ParabolicasImplicito), intent(inout) :: pi
    integer(4), intent(in) :: i
    real(8), dimension(:) :: d, ld, rd, term_ind
    real(8) r
    real(8), parameter :: alfa = 1, h = 186., k = 37.2, Tinf = 1400. 

    r = alfa * pi%dt / pi%dx**2.
    d(i) = 2. + 2.*r + 2.*r*h*pi%dx/k
    ld(i) = -2.*r
    rd(i) = 0.
    term_ind(i) = 2.*r*pi%u(i-1) + (2. - 2.*r - 2.*r*h*pi%dx/k) * pi%u(i) + 4.*r*h*pi%dx*Tinf/k
end subroutine cDerecha

end program ejercicio
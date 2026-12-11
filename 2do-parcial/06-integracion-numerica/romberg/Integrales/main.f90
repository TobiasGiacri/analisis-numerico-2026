program main
    use integrales
    implicit none

    real(8), dimension(0:7) :: x, y

    x = [0.393, 0.785, 1.178, 1.571, 1.963, 2.356, 2.749, 3.142]
    y = [0.947, 0.9, 0.784, 0.637, 0.471, 0.3, 0.139, 0.]
!    x = [0., 0.1, 0.2, 0.3, 0.4, 0.5]
!    y = [1., 7., 4., 3., 5., 2.]

    write(*, *) 'Trapecios: ', trapecios(x, y)
    !write(*, *) 'Simpson 1/3 solo al principio: ', simpsonUnTercio(x(0:4), y(0:4))
    !write(*, *) 'Trapecios solo al final: ', trapecios(x(4:5), y(4:5))
    !write(*, *) 'Simpson de 1/3 + Trapecios: ',trapecios(x(4:5), y(4:5)) + simpsonUnTercio(x(0:4), y(0:4))
    !write(*, *) 'Simpson de 3/8 al principio: ',simpsonTresOctavos(x(0:3), y(0:3))
    !write(*, *) 'Simpson de 1/3 al final: ',simpsonUnTercio(x(3:5), y(3:5))
    !write(*, *) 'Simpson de 1/3 + Simpson de 3/8: ',simpsonTresOctavos(x(0:3), y(0:3)) + simpsonUnTercio(x(3:5), y(3:5))
    write(*, *) 'Romberg 1-5: ', romberg(x(0:4), y(0:4))
    write(*, *) 'Simpson 1/3 5-8: ', simpsonUnTercio(x(4:), y(4:))
    write(*, *) 'Resultado : ', romberg(x(0:4), y(0:4)) + simpsonUnTercio(x(4:), y(4:))
    !write(*, *) 'Romberg + Trapecios: ', romberg(x(0:4), y(0:4)) + trapecios(x(4:5), y(4:5))
end program main
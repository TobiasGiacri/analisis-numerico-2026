program ej4
implicit none
	real(8),dimension(1:10)::l,d,u,b
	d=4.
	u=1.
	l=1.
	u(10)=0.
	l(1)=0.
	b=[10., 20., 30., 10., 5., 5., 10., 30., 20., 10.]
	call Thomas(u,d,l,b,10)

contains
SUBROUTINE Thomas(u_orig, d_orig, l_orig, term_indep,orden)
! Metodo de Thomas para matrices Tri-Diagonales
	integer,intent(in)::orden
	REAL(8), DIMENSION(:), INTENT(IN) :: term_indep
	REAL(8), DIMENSION(:), INTENT(IN) :: u_orig, d_orig, l_orig
	REAL(8), DIMENSION(:), ALLOCATABLE :: b
	REAL(8), DIMENSION(:), ALLOCATABLE :: u, d, l
	INTEGER  cant_vec, i

	cant_vec = 1
	! Realiza copias del original
	ALLOCATE(u(orden), d(orden), l(orden))
	u = u_orig
	d = d_orig
	l = l_orig
	b = term_indep
	! Aqui comienza el algoritmo
	DO i=1, orden-1
		u(i) = u(i) / d(i)
		b(i) = b(i) / d(i)
		d(i) = 1.0
		d(i+1) = d(i+1) - l(i+1)*u(i)
		b(i+1) = b(i+1) - l(i+1)*b(i)
		l(i+1) = 0.0
	ENDDO
	! Obtencion de la solucion por Sustitucion Inversa
	b(:) = b(:)/d(orden)
	DO i=orden-1, 1, -1
		b(i) = b(i) - u(i)*b(i+1) / d(i)
	END DO
	write(*,*)"solucion:",b
DEALLOCATE(u, d, l, b)
END SUBROUTINE
end program

module modparcial
	implicit none
	integer n
	real(8) xi,xf
	real(8), parameter :: e = 2.71828 !defino el numero e como constante
	contains
		subroutine calculafuncion(xi,xf,n)
			implicit none
			real(8), intent(in) :: xi,xf !declaro las variables con intent(in) ya que sus valores no necesitan ser modificados
			integer, intent(in) :: n
			real(8) aux,h,i
			
			open(1,file = "parcial_1.txt")
			
			h = abs(1.0*(xf-xi)/n) !Ajusto el paso para que haya n valores entre xi y xf
			i = xi
			do while(i<=xf) 
				aux = i*(e**i/2.0)-sin(3.0*i) !Calcula la funcion
				write(1,'(2F10.6)')i,aux !Graba x y f(x) dentro del archivo
				i = i+h !itera hacia el siguiente punto
			enddo
			close(1)
		end subroutine
end module

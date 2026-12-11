Program ejercicio8A
	implicit none
	integer, parameter :: canteq=4
	real, dimension(0:canteq) :: vi = [10.0,1.15,0.9,0.0,0.0],v
	real h,tol,e

h=5
tol=0.001
v=vi

open(2,file='datosrk.txt', status = "replace")
	
write(*,'(5F10.6)')vi
write(2,'(5F10.6)')vi
	
	do while(v(0)<100)

		call RKH(v,h,tol,e)
		call rungekutta(v,h)
		write(*,'(7F10.4)')h,v,e
		write(2,'(5F10.6)')v

	end do
	
call eulersimple(vi,h)
call system ("gnuplot -persist script.p")

close(2)

contains

		subroutine eulersimple(vi,h)
			real, intent(inout), dimension(0:canteq):: vi
			real, dimension(0:canteq):: v
			real, intent(in) :: h
			v = vi
			
			open(1, file = "datoseuler.txt")
			
			write(*,*)h
			write(*,'(5F10.6)')vi
			write(1,'(5F10.6)')vi
			
			do while (v(0)<=100)
				v = v + h*v_prima(v)
				write(*,'(5F10.6)')v
				write(1,'(5F10.6)')v
			end do 
			close(1)
		end subroutine
	subroutine RKH(v,h,tol,e)
		implicit none
		real,dimension(0:canteq) :: v,rungekuttaUnH,rungekuttaDosH
		real, intent(inout)::h,e
		real, intent(in)::tol
		
		rungekuttaUnH=v
		rungekuttaDosH=v
		
		e=2*tol
		do while(e>tol)
			call rungekutta(rungekuttaUnH,h)
			call rungekutta(v,h/2)
			call rungekutta(rungekuttaDosH,h/2)
		e = abs(rungekuttaUnH(1)-rungekuttaDosH(1))
		if (e > tol) then
			h=h/2		 
		end if			 
		
		rungekuttaUnH=v
		rungekuttaDosH=v
		
		end do

	end subroutine

	subroutine rungekutta(v,h)
		implicit none
		real h
		real, dimension (0:canteq) :: v,k1,k2,k3,k4

			k1=h*v_prima(v)
			k2=h*v_prima(v+k1/2.0)
			k3=h*v_prima(v+k2/2.0)
			k4=h*v_prima(v+k3)
			v=v+(k1+2.0*k2+2.0*k3+k4)/6.0
		
	end subroutine
	
	function v_prima(v)
		real, dimension(0:canteq)::v,v_prima
			
		v_prima(0) = 1.0
		v_prima(1) = (-0.75*v(1)*(v(2)**2))/vi(0)
		v_prima(2) = (-2.0*(0.75*v(1)*(v(2)**2)))/vi(0)
		v_prima(3) = (0.75*v(1)*(v(2)**2) - (0.15*v(3)) + (0.025*v(4)) )/vi(0)
		v_prima(4) = ((0.15*v(3)) - (0.025*v(4)))/vi(0)
			
 	end function v_prima
end program

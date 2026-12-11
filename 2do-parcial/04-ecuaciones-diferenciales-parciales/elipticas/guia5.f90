PROGRAM guia5
IMPLICIT NONE
call hiperbolicas()
CONTAINS
SUBROUTINE elipticas(nx,ny)
	integer, intent(in) :: nx,ny
	real(8), dimension(1:ny,1:nx) :: mat
	integer :: i,j,iter,max_iter
	max_iter=1000
	iter=0
	mat=0.
	!condiciones frontera de la matriz
	mat (:,1)=0.
	mat(1,:)=0.
	mat(ny,:)=0.
	mat(:,nx)=100.
	do while (iter<=max_iter)
		do i=2,ny-1
			do j=2,nx-1
				mat(i,j)=(mat(i-1,j)+mat(i+1,j)+mat(i,j-1)+mat(i,j+1))/4.
			end do
		end do
		iter=iter+1
	end do
	open(unit=2, file='datos.dat', status='replace', action='write')
	do i=1,ny
		do j=1,nx
			write (*,'(F8.2)',advance='no')mat(i,j)
			write (2,'(3F8.2)')(j-1.0)*5.0,(i-1.0)*5.0,mat(i,j)
		end do
		write(2,*)
		write(*,*)
	end do

END SUBROUTINE elipticas

SUBROUTINE elipticasSOR(nx,ny)
integer, intent(in) :: nx,ny
	real(8), dimension(1:nx,1:ny) :: mat
	integer :: i,j,iter,max_iter
	real(8) :: w
	w=4./(2.+sqrt(4.-(cos(3.14/(nx-1.))+cos(3.14/(ny-1.)))**2))
	max_iter=1000
	iter=0
	mat=0.
	!condiciones frontera de la matriz
	mat (:,1)=0.
	mat(1,:)=0.
	mat(nx,:)=0.
	mat(:,ny)=100.
	do while (iter<=max_iter)
		do i=2,nx-1
			do j=2,ny-1
				if (j/=i) then
					mat(i,j)=mat(i,j)+w*(mat(i-1,j)+mat(i+1,j)+mat(i,j-1)+mat(i,j+1)-4*mat(i,j))/4.
				end if
			end do
		end do
		iter=iter+1
	end do
	do i=1,nx
		do j=1,ny
			write (*,'(F8.2)',advance='no')mat(i,j)
		end do
		write(*,*)
	end do

END SUBROUTINE elipticasSOR

SUBROUTINE parabolicasEXP(cant)
	integer, intent(in) :: cant
	real(8) ::deltaX,deltaT,k,c,p,tiempo,r,xm
	real(8), dimension(1:cant) :: x,xant
	integer :: i
	tiempo=0!tiempo inicial
	deltaX=0.25!paso de x
	!ctes de la ecucaion y del problema
	k=0.13
	c=0.11
	p=7.8
	
	deltaT=(c*p*(deltaX)**2)/(2*k)!este delta t sale de esta ecuacion (puede cambiar)
	r=(k*deltaT)/(c*p*(deltaX)**2)!igual que delta t
	!condicion inicial
	write (*,'(i3)',advance='no')0
	xm=0
	do i=1,cant
		if (xm<=1) then
			x(i)=100*xm
		else
			x(i)=100*(2-xm)
		end if
		write (*,'(f8.2)',advance='no')x(i)
		xm=xm+deltax
	end do
	write(*,*)
	
	do while (tiempo<2.100)
		tiempo=tiempo+deltaT
		write (*,'(f8.3)',advance='no')tiempo
		xant=x
		write (*,'(f8.3)',advance='no')x(1)
		do i=2,cant
			x(i)=r*(xant(i+1.)+xant(i-1.))+(1.-2.*r)*xant(i)
			write (*,'(f8.3)',advance='no')x(i)
		end do
		write(*,*)
	end do

END SUBROUTINE parabolicasEXP

SUBROUTINE hiperbolicas()
	real(8) ::deltaX,deltaT
	real(8), dimension(1:9) :: x,xant,xant2
	integer :: i,j
	deltaX=6.0
	deltaT=3.0
	!condicion inicial
	
	xant(1)=0.0
	xant(9)=0.0
	write (*,'(f8.2)',advance='no')xant(1)
	do i=2,8
		if (i<=3) then
			xant(i)=3*10*(i-1)/100.
		else
			xant(i)=(80-10*(i-1))/100.
		end if
		write (*,'(f8.2)',advance='no')xant(i)
	end do
	write (*,'(f8.2)',advance='no')xant(9)
	write (*,*)
	
	xant2(1)=0.0
	xant2(9)=0.0
	write (*,'(f8.2)',advance='no')xant2(1)
		do i=2,8
		xant2(i)=(xant(i-1)+xant(i+1))/2.
		write (*,'(f8.2)',advance='no')xant2(i)
	end do
	write (*,'(f8.2)',advance='no')xant2(9)
	write(*,*)
	
	x(1)=0.0
	x(9)=0.0
	i=0
	do while (i<=14)
		write (*,'(f8.2)',advance='no')x(1)
		do j=2,8
			x(j)=xant2(j-1)+xant2(j+1)-xant(j)
			write (*,'(f8.2)',advance='no')x(j)
		end do
		write (*,'(f8.2)',advance='no')x(9)
		write(*,*)

		xant=xant2
		xant2=x
		i=i+1
	end do

END SUBROUTINE hiperbolicas
END PROGRAM guia5

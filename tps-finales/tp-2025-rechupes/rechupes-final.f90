program calculoRechupes

implicit none


real(8),parameter :: X = 0.16
real(8),parameter :: Y = 0.16
real(8),parameter :: Z = 1
real(8),parameter :: t = 3000

real(8),parameter :: dx = 0.001
real(8),parameter :: dy = 0.001
real(8),parameter :: dt = 1
integer,parameter :: inA =60
integer,parameter :: inB =100


integer,parameter :: Nodx = Int(Aint(X/dx - 0.5)) + 1  !cantidad de nodos en x
integer,parameter :: Nody = Int(Aint(Y/dy - 0.5)) + 1  !cantidad de nodos en y
integer,parameter :: Nodt = Int(Aint(t/dt - 0.5)) + 1  !cantidad de nodos en t

real(8),parameter :: Ti = 510.0    ![k] (Temperatura inicial)
real(8),parameter :: Tc = 446.0    ![k] (Temperatura critica)
real(8),parameter :: Ta = 298.15   ![k] (Temperatura ambiente)


real(8),parameter :: Cp = 1675.0   ![J/KgK] (Calor especifico)
real(8),parameter :: K = 0.15      ![W/m.K] (Conductividad termica)		
real(8),parameter :: p = 895.0     ![kg/m3](Densidad en estado de fundido)
real(8),parameter :: ps = 946.0    ![kg/m3] (Densidad en estado solido)
real(8),parameter :: H = 90000.0   ![J/kg] (Entalpia)

real(8) :: u(0:Nodx-1, 0:Nody-1), u_critica(0:Nodx-1, 0:Nody-1), volumenR

real(8) :: rx
real(8) :: ry

rx = (K*dt)/((dx**2)*p*Cp)                     ! rx + ry tiene que ser < 1/4 para 
ry = (K*dt)/((dy**2)*p*Cp)

call iniciaTempNodos(u)
call metodoExplicito(u, rx, ry, u_critica)
call guardarDatosGnuplot(u_critica)
call system ("gnuplot -persist grafico.p")
volumenR = volumenRechupe(u_critica)
write(*,*) "Volumen del rechupe = ",  volumenR
write(*,*) "Volumen del cuerpo = ",  x*y*z
write(*,*) "Volumen porcentual del rechupe = ",  volumenR/(x*y*z)*100, "%"
 

CONTAINS



!subroutine imprimeMatriz(M, t)
!  implicit none
!  real(8), intent(in) :: M(0:Nodx, 0:Nody)
!  integer, intent(in) :: t
!  integer :: i, j
!
!  write(*,'(A,I6)') 'Tiempo: ', t
!  do i = 0, Nodx - 1
!    do j = 0, Nody - 1
!      write(*,'(F10.2)', advance='NO') M(i, j)
!      write(*,'(A)', advance='NO') '  '
!   end do
!   write(*,*)
!  end do
!end subroutine

subroutine iniciaTempNodos(u)
real(8), intent(inout):: u(0:Nodx-1, 0:Nody-1)
u(:,:) = Ti
u(:,0) = Ta
u(:,Nody-1) = Ta
u(0,:) = Ta
u(Nodx-1,:) = Ta
end subroutine iniciaTempNodos

function volumenRechupe (u_critica)
real(8) :: volumenRechupe
real(8) :: vol_ambiente, vol_liquido
real(8), intent(in) :: u_critica(0:Nodx-1, 0:Nody-1)
integer :: i,j

vol_ambiente= 0
vol_liquido = 0
do i=1,Nodx-1
  do j=1,Nody-1
    if (u_critica(i,j)>Tc) then
      vol_liquido = vol_liquido + (1.14967 + 0.00095 * (u_critica(i,j)-273))*0.001*dx*z*dy*p                                            !volumen que esta ocupando
      vol_ambiente = vol_ambiente + (1.039962247841 + 0.000970415445 * (Ta-273) - 0.000051979414 * (Ta-273)**2 + &                      !volumen que ocuparia el mismo nodo a temp ambiente
       0.000001903712 * (Ta-273)**3 - 0.000000024906 * (Ta-273)**4 + 0.000000000109 * (Ta-273)**5)*0.001*dx*z*dy*ps 
    end if
  end do
end do
volumenRechupe = vol_liquido - vol_ambiente
end function volumenRechupe



subroutine metodoExplicito (u, rx, ry,u_critica)
real(8) :: pasoC(0:Nodx, 0:Nody)
real(8), intent(in) ::  rx, ry
real(8), intent(inout) :: u(0:Nodx-1, 0:Nody-1), u_critica(0:Nodx-1, 0:Nody-1)
integer :: i,j,q
logical :: in_abierta

in_abierta = .TRUE.
pasoC(:,:) = 0

Do q=1,Nodt
  Do i=1,Nodx-1
    Do j=1,Nody-1
      if (u(i,j)<= Tc .AND. pasoC(i,j)==0) then
        u(i,j)= rx *(u(i+1,j)+u(i-1,j)) + ry *(u(i,j+1)+u(i,j-1)) + (1- 2*rx - 2*ry) * u(i,j) + (H*dx*dy*z*ps)/(p*Cp)
        pasoC(i,j) = 1
      else
        u(i,j)= rx *(u(i+1,j)+u(i-1,j)) + ry *(u(i,j+1)+u(i,j-1)) + (1- 2*rx - 2*ry) * u(i,j)
      end if
    end do
  end do
  
  if (in_abierta) then
    in_abierta = .FALSE.
    do j = inA, inB                                !esto es parte de la inyeccion, la ineccion sucede en el intervalo [inA, inB]
      u(Nodx-1,j)=u(Nodx-2,j)
      if (u(Nodx-1,j) > Tc) then
        in_abierta = .TRUE.
      end if
    end do
    if (in_abierta .eqv. .FALSE.) then
      u_critica = u
    end if
  else
    do j = inA, inB                              
      u(Nodx-1,j)=u(Nodx-2,j)
    end do
  end if
  
end do
end subroutine

subroutine guardarDatosGnuplot(u_critica)
  implicit none
  real(8), intent(in) :: u_critica(0:Nodx-1, 0:Nody-1)
  integer :: i, j
  real(8) :: x, y

  open(unit=20, file='datos.dat', status='replace')

  do j = 0, Nody-1
    do i = 0, Nodx-1
      x = i * dx
      y = j * dy
      write(20,'(F10.5,1X,F10.5,1X,F10.5)') x, y, u_critica(i,j)
    end do
    write(20,*)  ! Línea en blanco para que Gnuplot separe las columnas
  end do

  close(20)
end subroutine guardarDatosGnuplot

end program
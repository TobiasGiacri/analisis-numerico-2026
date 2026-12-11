program calculoRechupes

implicit none


real(8),parameter :: X = 0.1 ! [m] (Ancho del molde)
real(8),parameter :: Y = 0.1 ! [m] (Alto del molde)
real(8),parameter :: Z = 10 ! [m] (Profundidad del molde)
real(8),parameter :: t = 30000 ! [s] (Tiempo de enfriamiento)

real(8),parameter :: dx = 0.001
real(8),parameter :: dy = 0.001
real(8),parameter :: dt = 1
integer,parameter :: inA =45 ! [nodo] (Inicio de la boca de inyeccion)
integer,parameter :: inB =55 ! [nodo] (Fin de la boca inyeccion)

integer,parameter :: Nodx = Int(Aint(X/dx - 0.5)) + 1 
integer,parameter :: Nody = Int(Aint(Y/dy - 0.5)) + 1
integer,parameter :: Nodt = Int(Aint(t/dt - 0.5)) + 1

real(8),parameter :: Ti = 3000.0    ![k] (Temperatura inicial del material)
real(8),parameter :: Tc = 446.0    ![k] (Temperatura critica )
real(8),parameter :: Ta = 298.15   ![k] (Temperatura ambiente)


real(8),parameter :: Cp = 1675.0   ![J/KgK] (Calor especifico)
real(8),parameter :: K = 0.15      ![W/m.K] (Conductividad termica)		
real(8),parameter :: p = 895.0     ![kg/m3](Densidad en estado de fundido)
real(8),parameter :: ps = 946.0    ![kg/m3] (Densidad en estado solido)
real(8),parameter :: H = 90000.0   ![J/kg] (Entalpia)

real(8) :: u(0:Nodx, 0:Nody), u_critica(0:Nodx, 0:Nody), volumenR

real(8) :: rx
real(8) :: ry
! write(*,'(A,F5.1,A)') 'X (Ancho del molde): ', X, ' m'
! write(*,'(A,F5.1,A)') 'Y (Alto del molde): ', Y, ' m'
! write(*,'(A,I0)') 'inA (Inicio de la boca de inyeccion): ', inA
! write(*,'(A,I0)') 'inB (Fin de la boca de inyeccion): ', inB
write(*,'(A,F6.1,A)') 'Ti (Temperatura inicial del material): ', Ti, ' K'
write(*,'(A,F6.1,A)') 'Tc (Temperatura critica): ', Tc, ' K'
write(*,'(A,F6.1,A)') 'Ta (Temperatura ambiente): ', Ta, ' K'


rx = (K*dt)/((dx**2)*p*Cp)
ry = (K*dt)/((dy**2)*p*Cp)
! write(*,*) 'rx: ', rx, 'ry: ', ry

call iniciaTempNodos(u) 
call metodoExplicito(u, rx, ry, u_critica)
volumenR = volumenRechupe(u_critica)
! call generaMapaCalor(u_critica)

CONTAINS


subroutine iniciaTempNodos(u)
real(8), intent(inout):: u(0:Nodx, 0:Nody)
u(:,:) = Ti
u(:,0) = Ta
u(:,Nody) = Ta
u(0,:) = Ta
u(Nodx,:) = Ta
end subroutine iniciaTempNodos

function volumenRechupe (u_critica)
real(8) :: volumenRechupe
real(8) :: vol_ambiente, vol_liquido
real(8), intent(in) :: u_critica(0:Nodx, 0:Nody)
integer :: i,j

vol_ambiente= 0
vol_liquido = 0 !volumen del material que esta liquido 
do i=1,Nodx-1
  do j=1,Nody-1
    if (u_critica(i,j)>Tc) then !si el nodo esta por encima de la temperatura critica, acumulo el volumen de liquido
      vol_liquido = vol_liquido + (1.14967 + 0.00095 * (u_critica(i,j)-273))*dx*z*dy*p                                            !volumen que esta ocupando
      vol_ambiente = vol_ambiente + (1.039962247841 + 0.000970415445 * (Ta-273) - 0.000051979414 * (Ta-273)**2 + &                      !volumen que ocuparia el mismo nodo a temp ambiente
       0.000001903712 * (Ta-273)**3 - 0.000000024906 * (Ta-273)**4 + 0.000000000109 * (Ta-273)**5)*dx*z*dy*ps 
    end if
  end do
end do
volumenRechupe = vol_liquido - vol_ambiente


! write (*,*) 'Volumen de material liquido: ', vol_liquido
! write (*,*) 'Volumen de material ambiente: ', vol_ambiente
write (*,*) 'Volumen de material que se perdio por rechupes: ', volumenRechupe

if (vol_liquido > 0.0d0) then
	write(*,*) 'Porcentaje de material perdido por rechupes: ', 100.0d0 * volumenRechupe / vol_liquido, '%'
end if
return 



end function volumenRechupe



subroutine metodoExplicito (u, rx, ry,u_critica) !
real(8) :: pasoC(0:Nodx, 0:Nody)
real(8), intent(in) ::  rx, ry
real(8), intent(inout) :: u(0:Nodx, 0:Nody), u_critica(0:Nodx, 0:Nody) !u_critica es la matriz que se va a devolver
integer :: i,j,q
logical :: in_abierta

in_abierta = .TRUE.
pasoC(:,:) = 0

Do q=1,Nodt !Itera por el tiempo, cada iteracion es un paso de tiempo
  Do i=1,Nodx-1
    Do j=1,Nody-1
      if (u(i,j)<= Tc .AND. pasoC(i,j)==0) then 
        u(i,j)= rx *(u(i+1,j)+u(i-1,j)) + ry *(u(i,j+1)+u(i,j-1)) + (1- 2*rx - 2*ry) * u(i,j) + (H*dx*dy*z*ps)/(p*Cp) ! esto ocurre en el momento de la solidificacion, se agrega el calor de solidificacion
        pasoC(i,j) = 1
      else
        u(i,j)= rx *(u(i+1,j)+u(i-1,j)) + ry *(u(i,j+1)+u(i,j-1)) + (1- 2*rx - 2*ry) * u(i,j) ! impementacion del metodo explicito 
      end if
    end do
  end do
  !esto es parte de la inyeccion, la ineccion sucede en el intervalo [inA, inB]
  if (in_abierta) then  !itera hasta que se cierre la inyeccion 
    in_abierta = .FALSE.
    do j = inA, inB   ![inA, inB] (Intervalo de la boca de inyeccion)                                
      u(Nodx,j)=u(Nodx-1,j) !el valor de la fila de abajo se copia a la fila de arriba, esto simula el cambio de temperatura en el material
      if (u(Nodx,j) > Tc) then 
        in_abierta = .TRUE. !puedo afirmar que la inyeccion sigue abierta
      end if
    end do
    if (in_abierta .eqv. .FALSE.) then
      u_critica = u !si la inyeccion ya no esta abierta, guardo la matriz u en u_critica
      write(*,'(A,F10.2)') "La inyeccion se cierra en t = ", real(q*dt,8)
    end if
  else  
    do j = inA, inB                              
      u(Nodx,j)=u(Nodx-1,j)
    end do
  end if
  
end do
end subroutine

subroutine generaMapaCalor(matriz)
  implicit none
  real(8), intent(in) :: matriz(0:Nodx, 0:Nody)
  integer :: i, j, istat
  character(len=100) :: datfile, pltfile, cmd
  datfile = 'mapa_calor.dat'
  pltfile = 'mapa_calor.gnuplot'
  cmd = 'gnuplot -persist '//trim(pltfile)

  ! Escribir los datos en un archivo
  open(unit=10, file=datfile, status='replace')
  do i = 0, Nodx
    do j = 0, Nody
      write(10,*) i*dx, j*dy, matriz(i,j)
    end do
    write(10,*)
  end do
  close(10)

  ! Escribir el script de gnuplot
  open(unit=11, file=pltfile, status='replace')
  write(11,*) "set terminal wxt size 800,600"
  write(11,*) "set title 'Mapa de calor de u_critica'"
  write(11,*) "set xlabel 'X (m)'"
  write(11,*) "set ylabel 'Y (m)'"
  write(11,*) "set pm3d map"
  write(11,*) "set colorbox"
  write(11,*) "set xrange [0:", X, "]"
  write(11,*) "set yrange [0:", Y, "]"
  write(11,*) "splot '"//trim(datfile)//"' using 1:2:3 with pm3d notitle" !pm3d es lo que da el color para el heatmap
  close(11)

  write(*,*) "Datos guardados en ", trim(datfile)
  write(*,*) "Script de gnuplot guardado en ", trim(pltfile)
  write(*,*) "Abriendo visualizador de Gnuplot..."

  call system(cmd)
end subroutine generaMapaCalor

end program

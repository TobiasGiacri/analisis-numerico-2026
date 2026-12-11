module ModuloTPF
	integer, parameter :: n=72,maxiter=100
	real(8),parameter :: tol=0.0001
	contains 
!####################################### Funciones de Entrada de datos ###############################################
		subroutine IngresaMatriz(Mat)
			real(8) Mat(n,n)
			integer ios,i
			i=1
			ios = 0
			open(1, file='Matriz.csv',decimal='comma',delim='quote') !Lee la matriz desde el archivo .csv
			read(1,*,IOSTAT = ios)Mat(i,:)
			do while(ios == 0)
				i = i+1
				read(1,*,IOSTAT = ios)Mat(i,:)
			end do
			close(1)
		end subroutine 
		
		subroutine IngresaVec(v)
			real(8), intent(inout) :: v(n)
			integer ios,i
			i=1
			ios = 0
			open(1, file='VectorTI.csv',decimal='comma',delim='quote') 
			read(1,*,IOSTAT = ios)v(i)
			do while(ios == 0)
				i=i+1
				read(1,*,IOSTAT = ios)v(i)
			end do
			close(1)
		end subroutine 
		
		subroutine PasaANewton(TermInd,Nodo,Carga)
			real(8), intent(inout) :: TermInd(n)
			real(8), intent(in) :: Carga
			integer, intent(in) :: Nodo
			integer i
			
			do i=1,n
				TermInd(i) = TermInd(i)*9.8
			end do
			TermInd(Nodo) = TermInd(Nodo) + Carga
		end subroutine
		
!###############################Fin de funciones de entrada de datos#########################################
!####################################################################################################################
!########################################Funciones de calculo de datos###############################################
		subroutine UnionPG(TermInd)
			real(8), intent(in) :: TermInd(n)
			real(8) Fx,Fy,FT,F1,F2,F3,F1x,F2x,F1y,F2y
			
			F1 = TermInd(36)
			F2 = TermInd(37)
			F3 = TermInd(18)
			
			F1x = F1*cos(0.5253)!30° en radianes
			F1y = F1*sin(0.5253)
			
			F2x = F2*cos(0.3316)!19° en radianes
			F2y = F2*sin(0.3316)
			
			Fx = F1x+F2x+F3
			Fy = F1y+F2y
			
			FT = sqrt(Fx**2 + Fy**2)
			print*,'La fuerza en la union de la pluma y la grua es: ',FT
		end subroutine
		
		subroutine TensionMaxima(TermInd)
			real(8), intent(in) :: TermInd(n)
			real(8) maxF
			integer i,nodomax
			character eje
			maxF = 0
			!Se podria hacer con maxval pero no sabriamos en que nodo se realiza la fuerza
			do i=1,n
				if(abs(TermInd(i))>maxF)then
					maxF=abs(TermInd(i))
					if (mod(i,2)==0) then 
						nodomax=i/2
						eje = 'Y'
					else 
						nodomax=1+i/2
						eje = 'X'
					endif
				endif
			end do
			print*,'Maxima fuerza: ',maxF,' Newtons'
			print*,'Nodo:',nodomax
			print*,'Eje: ',eje
		end subroutine 
		
		subroutine Comparacion()
			integer i,ios
			real(8) gj(n),gs(n),aux
			
			ios = 0
			open(1, file='GaussJordan.csv',decimal='comma',delim='quote')
			open(2, file='GaussSeidel.csv',decimal='comma',delim='quote')
			
			do i=1,n
				read(1,*,IOSTAT = ios)gj(i)
				read(1,*,IOSTAT = ios)gs(i)
				aux = abs(gj(i)-gs(i))
				write(*,'(F10.6)')aux
			end do
			close(1)
			close(2)
		end subroutine
		
!######################################Fin Funciones de calculo de datos ###########################################
!############################################################################################################
!########################################Metodos Directos####################################################		
		subroutine GaussJordan(Mat,TermInd,MatAmp)
			real(8), intent(inout) :: TermInd(n),MatAmp(n,n+1)
			real(8), intent(in) :: Mat(n,n)
			real(8) aux
			integer i,j,k
			
			do i=1,n
				do j=1,n
					MatAmp(i,j) = Mat(i,j)
				end do
			end do 
			do i=1,n
				MatAmp(i,n+1)=TermInd(i)
			end do
			
			do i=1,n
				call PivoteoParcial(MatAmp,i)
				do j=i+1,n+1
					MatAmp(i,j)=MatAmp(i,j)/MatAmp(i,i)
				end do
				MatAmp(i,i)=1
				do k=i+1,n
					aux=MatAmp(k,i)
					do j=i+1,n+1
						MatAmp(k,j)=MatAmp(k,j)-(aux*MatAmp(i,j))
					end do
					MatAmp(k,i)=0
				end do
			end do
			
			do j=n+1,1,-1
				do i=j-2,1,-1
					MatAmp(i,n+1)=MatAmp(i,n+1)-(MatAmp(i,j-1)*MatAmp(j-1,n+1))
				end do
				do i=j-2,1,-1
					MatAmp(i,j-1)=0
				end do
			end do
			
			do i=1,n
				TermInd(i)=MatAmp(i,n+1)
			end do
		end subroutine
		
		subroutine PivoteoParcial(MatAmp,i)
			real(8), intent(inout) :: MatAmp(n,n+1)
			integer, intent(in) :: i
			real(8) maximo,aux
			integer h,fila
			maximo = 0
			do h=i,n
				if(abs(MatAmp(h,i))>maximo)then
					maximo = abs(MatAmp(h,i))
					fila = h
				end if
			end do
			do h=i,n+1
				aux = MatAmp(i,h)
				MatAmp(i,h) = MatAmp(fila,h)
				MatAmp(fila,h)=aux
			end do 
		end subroutine 
!########################################### Fin metodos directos #####################################################
!######################################################################################################################
!############################################ Metodos Indirectos ######################################################
		subroutine Gaussseidel(Mat,TermInd,X)
			real(8), intent(in) :: Mat(n,n),TermInd(n)
			real(8), intent(inout) :: X(n)
			real(8) S, error
			integer i,j,iter
			X=0
			iter=0
			error=2*tol
			do while ((error>tol).AND.(iter<maxiter))
				iter=iter+1
				do i=1,n
					S=0
					do j=1,i-1
						S=S+(Mat(i,j)*X(j))
					end do 
					do j=i+1,n
						S=S+(Mat(i,j)*X(j))
					end do 
					X(i)=(TermInd(i)-S)/Mat(i,i)
				end do
				error=normaMMV(TermInd-MATMUL(Mat,X))
				! vector residuo B-MATMUL(A,X)
			END DO
			print*,'La cantidad de iteraciones fue:',iter
			print*,'El error es ',error
		end subroutine
		
		function normaMMV(v)
			real(8), intent(in) :: v(n)
			real(8) normaMMV
			normaMMV= maxval(abs(v))
		end function
!########################################### Fin Metodos Indirectos #################################################

end module 

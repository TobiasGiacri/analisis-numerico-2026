module SEL
	contains 
		!Funciones y Subrutinas auxiliares
		subroutine CreaMatrizAmpliada(Mat, TermInd, MatAmp)
			implicit none
			real(8), intent(in) :: Mat(:,:), TermInd(:,:)
			real(8), intent(out), allocatable :: MatAmp(:,:)
			integer :: rango, colsTerm
        
			rango = size(Mat, dim=2)
			colsTerm = size(TermInd, dim=2)
			allocate(MatAmp(rango, rango + colsTerm))
			MatAmp(:,1:rango) = Mat(:,1:rango)
			MatAmp(:,rango+1:rango+colsTerm) = TermInd(:,1:colsTerm)
		end subroutine CreaMatrizAmpliada
			
		subroutine imprimeMatriz(Mat)
			real(8),dimension(:,:),intent(in):: Mat
			integer rango,i,j

			rango = size(Mat, dim = 1)
			do i=1,rango
				do j=1, rango+1
					write(*,'(F10.6)',advance = 'NO')Mat(i,j)
				enddo
				write(*,*)"  "
			enddo
			close(2,status='keep')
		end subroutine imprimeMatriz
		!Fin de funciones y subrutinas auxiliares
		subroutine Gauss(Mat,TermInd)
			implicit none
			real(8), intent(in) :: Mat(:,:)
			real(8), intent(inout) :: TermInd(:,:)
			real(8), allocatable :: MatAmp(:,:),Aux(:)
			integer :: t, fila, rango, rangoAmp, i, max
			
			rango = size(Mat, dim = 1)
			call CreaMatrizAmpliada(Mat,TermInd,MatAmp)
			rangoAmp = size(MatAmp, dim = 2)
			allocate(Aux(rangoAmp))
			do t=1,rango
				max = t
				do i=t+1, rango
					if (abs(MatAmp(i,t)) > abs(MatAmp(max,t))) then
						max=i
					end if 
				end do
				if (MatAmp(max,t) /= 0) then
					Aux = MatAmp(t,:)
					MatAmp(t,:) = MatAmp(max,:)
					MatAmp(max,:) = Aux
				end if
				do fila=t+1, rango
					MatAmp(fila,t+1:) = MatAmp(fila,t+1:) - MatAmp(t,t+1:)*MatAmp(fila,t) / MatAmp(t,t)
					MatAmp(fila,t) = 0.0
				end do
			end do
			call imprimeMatriz(MatAmp)
			deallocate(Aux,MatAmp)
		end subroutine Gauss
		
		subroutine GaussJordan(Mat, TermInd)
			implicit none
			real(8), intent(in) :: Mat(:,:)
			real(8), intent(inout) :: TermInd(:,:)
			real(8), allocatable ::MatAmp(:,:), Aux(:)
			integer :: t, fila, rango, rangoAmp, i, max

			call CreaMatrizAmpliada(Mat, TermInd, MatAmp)
			rango = size(Mat, dim=2)
			rangoAmp = size(MatAmp, dim=2)
			allocate(Aux(rangoAmp))
			do t=1, rango
				max = t
				do i=t+1, rango
					if (abs(MatAmp(i,t)) > abs(MatAmp(max,t))) then
						max = i
					end if
				end do
				if (MatAmp(max,t) /= 0) then
					Aux = MatAmp(t,:)
					MatAmp(t,:) = MatAmp(max,:)
					MatAmp(max,:) = Aux
				end if
				do fila=1, t-1
					MatAmp(fila,t+1:) = MatAmp(fila,t+1:) - MatAmp(t,t+1:)*MatAmp(fila,t) / MatAmp(t,t)
					MatAmp(fila,t) = 0.0
				end do            
				do fila=t+1, rango
					MatAmp(fila,t+1:) = MatAmp(fila,t+1:) - MatAmp(t,t+1:)*MatAmp(fila,t) / MatAmp(t,t)
					MatAmp(fila,t) = 0.0
				end do
				MatAmp(t,:) = MatAmp(t,:)/MatAmp(t,t)
			end do
			call imprimeMatriz(MatAmp)
			deallocate(MatAmp, Aux)
		end subroutine GaussJordan
end module

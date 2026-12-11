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
			
		subroutine imprimeMatrizAmpliada(MatAmp)
			real(8),dimension(:,:),intent(in):: MatAmp
			integer rango,i,j

			rango = size(MatAmp, dim = 1)
			do i=1,rango
				do j=1, rango+1
					write(*,'(F10.6)',advance = 'NO')MatAmp(i,j)
				enddo
				write(*,*)"  "
			enddo
		end subroutine imprimeMatrizAmpliada
		
		subroutine imprimeMatriz(Mat)
			real(8),dimension(:,:),intent(in):: Mat
			integer rango,i,j

			rango = size(Mat, dim = 1)
			do i=1,rango
				do j=1, rango
					write(*,'(F10.6)',advance = 'NO')Mat(i,j)
				enddo
				write(*,*)"  "
			enddo
		end subroutine imprimeMatriz
		
		subroutine imprimeVec(X)
			real(8),dimension(:,:),intent(in)::X
			integer rango,i
			
			rango = size(X,dim = 1)
			
			do i=1,rango
				write(*,'(F10.6)')X(i,1)
			enddo
		end subroutine imprimeVec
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
			call imprimeMatrizAmpliada(MatAmp)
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
			call imprimeMatrizAmpliada(MatAmp)
			deallocate(MatAmp, Aux)
		end subroutine GaussJordan
		
		subroutine Thomas(UD, DC, LD, TermInd) !UD, DC, LD no salen modificados, en TermInd sale el resultado
			implicit none
			real(8), intent(in) :: UD(:), DC(:), LD(:)
			real(8), intent(inout) :: TermInd(:,:)
			real(8), allocatable :: U(:), D(:), L(:)
			integer :: rango, i
        
			rango = size(TermInd, dim=1)
			allocate(U(rango), D(rango), L(rango))
			U = UD
			D = DC
			L = LD
			do i=1, rango-1
				!se divide a la fila por D(i), queda 1 en la D
				U(i) = U(i) / D(i)
				TermInd(i,:) = TermInd(i,:) / D(i)
				D(i) = 1.0
				!"Multiplico" la fila por el elemento que quiero hacer 0 y la resto a D
				D(i+1) = D(i+1) - L(i+1)*U(i)
				TermInd(i+1,:) = TermInd(i+1,:) - L(i+1)*TermInd(i,:)
				L(i+1) = 0.0
			end do
			!Ultima fila procesada a parte por ser un caso particular
			TermInd(rango,:) = TermInd(rango,:)/D(rango)
			!Resuelve de manera regresiva
			do i=rango-1, 1, -1
				TermInd(i,:) = TermInd(i,:) - U(i)*TermInd(i+1,:) / D(i)
			end do
			
			call imprimeVec(TermInd)
		end subroutine Thomas
		
		function RedCrout(Mat)
			real(8) Mat(:,:), RedCrout(size(Mat, dim=1), size(Mat, dim=2))
			integer rango, i, fila, k, col
 
			RedCrout = Mat
			RedCrout(1, 2:) = RedCrout(1, 2:) / RedCrout(1, 1)
			rango = size(Mat, dim=1)
			do i = 2, rango
				! Calculo de la columna i de L
				do fila = i, rango
					do k = 1, i - 1
						RedCrout(fila, i) = RedCrout(fila, i) - RedCrout(fila, k) * RedCrout(k, i)
					enddo
				enddo
				! Calculo de la fila i de U
				do col = i + 1, rango
					do k = 1, i - 1
						RedCrout(i, col) = RedCrout(i, col) - RedCrout(i, k) * RedCrout(k, col)
					enddo
					RedCrout(i, col) = RedCrout(i, col) / RedCrout(i, i)
				enddo
			enddo
		end function RedCrout
		
		function SolCrout(Mat, TermInd)
			real(8), dimension(:, :), intent(in) :: Mat, TermInd
			real(8), dimension(size(TermInd, dim=1), size(TermInd, dim=2)) :: SolCrout, c
			real(8) aux(size(Mat, dim=1), size(Mat, dim=2))
			integer i, rango, k
 
			rango = size(Mat, dim=1)
			aux = RedCrout(Mat)
 
			! Calcula c
			c(1, :) = TermInd(1, :) / aux(1, 1)
			do i = 2, rango
				c(i, :) = TermInd(i, :)
				do k = 1, i - 1
					c(i, :) = c(i, :) - aux(i, k) * c(k, :)
				end do
				c(i, :) = c(i, :) / aux(i, i)
			end do
 
			! Calcula la Solución
			SolCrout(rango, :) = c(rango, :)
			do i = rango -1, 1, -1
				SolCrout(i, :) = c(i, :)
				do k = i + 1, rango
					SolCrout(i, :) = SolCrout(i, :) - aux(i, k) * SolCrout(k, :)
				end do
			end do
		end function
end module

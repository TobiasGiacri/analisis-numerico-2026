module SEL
	contains 
!####################Funciones y Subrutinas auxiliares ##########################################
		function NormaM(Mat)
			implicit none
			real(8) :: NormaM
			real(8) :: Mat(:,:)
			real(8), allocatable :: Aux(:)
			integer :: rango, i
        
			rango = size(Mat, dim=1)
			allocate(Aux(rango))
			do i=1, rango
				Aux(i) = sum(abs(Mat(i,:)))
			end do
			NormaM = maxval(abs(Aux))
			deallocate(Aux)
		end function NormaM

		function NormaMV(Vect)
			implicit none
			real(8) :: NormaMV
			real(8) :: Vect(:)
        
			NormaMV = maxval(abs(Vect))
		end function NormaMV
		
		function NormaMMV(X)
			implicit none
			real(8) :: NormaMMV
			real(8) :: X(:,:)
        
			NormaMMV = maxval(abs(X))
		end function NormaMMV
		
		function NumCond(Mat)
			implicit none
			real(8) :: NumCond
			real(8) :: Mat(:,:)
			real(8), allocatable :: Aux(:,:)
			integer :: rango
        
			rango = size(Mat, dim=1)
			allocate(Aux(rango,rango))
			Aux = Inversa(Mat)
			! write (*,'(3F15.6)') matmul(Mat, Aux)
			NumCond = NormaM(Mat) * NormaM(Aux)
		end function NumCond

		function CotaErrorRel(Mat, Mat_, TermInd, TermInd_)
			implicit none
			real(8) :: Mat(:,:), Mat_(:,:), TermInd(:,:), TermInd_(:,:)
			real(8) :: CotaErrorRel, Cond, varMat, varB

			Cond = NumCond(Mat)
			varMat = NormaM(Mat_ - Mat) / NormaM(Mat)
			varB = NormaM(TermInd_ - TermInd) / NormaM(TermInd)
			CotaErrorRel = (Cond/(1-Cond*varMat))*(varMat + varB)
		end function CotaErrorRel
		
!#######################################################################################		
		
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
			integer rango,rango2,i,j

			rango = size(Mat, dim = 1)
			rango2 = size(Mat, dim = 2)
			do i=1,rango
				do j=1, rango2
					write(*,'(F20.6)',advance = 'NO')Mat(i,j)
				enddo
				write(*,*)"  "
			enddo
		end subroutine imprimeMatriz
		
		subroutine imprimeVec(X)
			real(8),dimension(:,:),intent(in)::X
			integer rango,i
			
			rango = size(X,dim = 1)
			
			do i=1,rango
				write(*,'(F40.20)')X(i,1)
			enddo
		end subroutine imprimeVec
		
		subroutine CreaMatrizID(rango, Mat)
			implicit none
			integer, intent(in) :: rango
			real(8), allocatable, intent(out) :: Mat(:,:)
			integer :: i

			allocate(Mat(rango,rango))
			Mat = 0
			do i=1,rango
				Mat(i,i) = 1.0
			end do
		end subroutine CreaMatrizID
		
		function Inversa(Mat) !Calcula la inversa de manera regular
		
			implicit none
			real(8) :: Mat(:,:)
			real(8), allocatable :: MatID(:,:), Inversa(:,:)
			integer :: rango

			rango = size(Mat, dim=1)
			call CreaMatrizID(rango, MatID)
			call GaussJordan(Mat, MatID)
			allocate(Inversa(rango,rango))
			Inversa = MatID
		end function Inversa
		
		subroutine DiagonalDom(Mat) !Por filas
			implicit none
			real(8), intent(inout) :: Mat(:,:)
			real(8), allocatable :: Aux(:)
			integer :: filas, cols, max, t, i
        
			filas = size(Mat, dim=1)
			cols = size(Mat, dim=2)
			allocate(Aux(cols))
			do t=1, filas
				max = t
				do i=t+1, filas
					if (abs(Mat(i,t)) > abs(Mat(max,t))) then
						max = i
					end if
				end do
				if (Mat(max,t) == 0) then
					do i=1, t
						if (abs(Mat(i,t)) > abs(Mat(max,t))) then
							max = i
						end if
					end do
				end if
				Aux = Mat(t,:)
				Mat(t,:) = Mat(max,:)
				Mat(max,:) = Aux
			end do
		end subroutine DiagonalDom	
		
		subroutine EDDcol(Mat) !Por columnas (Si tienen distinto nombre pq me los robe)
			real(8),allocatable:: aux(:)
			real(8), intent(inout) :: Mat(:,:)
			integer i,j,mxm,rango
				rango = size(Mat,dim = 1)
				allocate(aux(rango))
				do i=1,rango
					mxm=i
					do j=i+1,rango
						if (abs(Mat(i,j))>abs(Mat(i,mxm))) mxm=j
					enddo
					if (Mat(i,mxm)==0.) then
						do j=1,i
							if (abs(Mat(i,j))>abs(Mat(i,mxm))) mxm=j
						enddo
					end if
					aux=Mat(i,:)
					Mat(i,:)=Mat(mxm,:)
					Mat(mxm,:)=aux
				enddo
				deallocate(aux)
		end subroutine EDDcol

		subroutine sustRegresiva(MatAmp,X)
        real(8),dimension(:,:),intent(inout):: MatAmp
        real(8),dimension(:),intent(out):: X
        real(8) suma
        integer i,j,n
		
		n = 4
        X(n)=MatAmp(n,n+1)/MatAmp(n,n)
        do i=n-1,1, -1
            suma=0.
            do j=i+1,n,1
                suma=suma+MatAmp(i,j)*X(j)
            enddo
            X(i)=(MatAmp(i,n+1)-suma)/MatAmp(i,i)
        enddo

		end subroutine sustRegresiva
!####################Fin de funciones y subrutinas auxiliares ###############################
!############################################################################################		
!################################Metodos Directos############################################
		
		subroutine Gauss(Mat,TermInd,X)
			implicit none
			real(8), intent(in) :: Mat(:,:)
			real(8), intent(inout) :: TermInd(:,:)
			real(8), allocatable :: MatAmp(:,:),Aux(:)
			real(8), intent(inout), dimension(:) :: X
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
			
			call sustRegresiva(MatAmp,X)
			
			write(*,'(F40.15)')X
			deallocate(Aux,MatAmp)
		end subroutine Gauss
		
		subroutine GaussJordan(Mat, TermInd)
			implicit none
			real(8), intent(in) :: Mat(:,:)
			real(8), intent(inout) :: TermInd(:,:)
			real(8), allocatable ::MatAmp(:,:), Aux(:)
			integer :: t, fila, rango, rangoAmp, i,j, max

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
			call imprimematriz(MatAmp)
			do i=1,rango !Para calcular matrices inversas
				do j = rango+1, rangoAmp
					TermInd(i,j-rango) = MatAmp(i,j)
				enddo
			enddo
			deallocate(MatAmp, Aux)
		end subroutine GaussJordan
		
		subroutine RefinamientoIt(Mat, TermInd, tol, Residuo)
			implicit none
			real(8), intent(in) :: tol
			real(8), intent(inout) :: Mat(:,:)
			real(8), intent(inout) :: TermInd(:,:)
			real(8), intent(out), allocatable :: Residuo(:,:)
			real(8), allocatable :: A(:,:), X(:,:), DX(:,:)
			integer :: rango, filas, cols
        
			rango = size(Mat, dim=1)
			filas = size(Mat, dim = 1)
			cols = size(TermInd, dim=2)
			allocate(A(rango,rango), X(rango,cols))
			A = Mat
			X = TermInd
			call GaussJordan(A, X)
			allocate(Residuo(filas,cols))
			Residuo = matmul(Mat, X) - TermInd
			do while (NormaM(Residuo)>tol)
				allocate(DX(rango, cols))
				!debo resolver  Mat * deltaX = Residuo
				DX = Residuo
				call GaussJordan(Mat, DX)
				X = X - DX
				Residuo = matmul(Mat, X) - TermInd
			end do
			TermInd = X
		end subroutine RefinamientoIt
		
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
		
!###################################Fin metodos directos########################################
!###############################################################################################
!####################################Metodos Indirectos#########################################

!Hay que tener cuidado, si las matrices no son diagonalmente dominantes a veces no dan los resultados
!Si haces una matriz ampliada, llamas a la funcion diagonaldom, y desarmas la ampliada en matriz y terminos indep de nuevo
!Recien ahi podes llamar a los metodos indirectos para que resuelvan
		 subroutine Jacobi(Mat, TermInd, X, tol, maxIter)
			implicit none
			real(8), intent(in) :: Mat(:,:), TermInd(:,:)
			integer, intent(inout) :: maxIter
			real(8), intent(inout) :: tol, X(:,:)
			real(8), allocatable :: Xant(:,:)
			integer iter, rango, cantInd, i, j
			real(8) error,e1,e2,e3

			rango = size(Mat, dim=1)
			cantInd = size(TermInd, dim=2)
			allocate(Xant(rango, cantInd))
			iter = 0
			error = tol
			do while ((iter < maxIter) .AND. (tol <= error))
				Xant = X
				do i=1, rango
					X(i,:) = TermInd(i,:)
					do j=1, i-1
						X(i,:) = X(i,:) - Mat(i,j) * Xant(j,:)
					end do
					do j=i+1, rango
						X(i,:) = X(i,:) - Mat(i,j) * Xant(j,:)
					end do
					X(i,:) = X(i,:) / Mat(i,i)
				end do
				iter = iter + 1
				! Calcula el error como la norma de la diferencia de dos iterados sucesivos
				error = NormaM(Xant - X)
				! Calcula el error como la norma del residuo
				! error = NormaM(matmul(Mat, X) - TermInd)
				if (iter == 13) then
					e1 = error
				else if (iter == 14) then
					e2 = error
				else if (iter == 15) then
					e3 = error
				end if
			end do
			maxIter = iter    
			tol = error
			call imprimeVec(X)
			write(*,'(A,I5)')'El numero maximo de iteraciones fue:',maxIter
			write(*,'(A,3F10.6)')'Los errores en las ultimas iteraciones fueron',e1,e2,e3
		end subroutine Jacobi
		
		subroutine GaussSeidel(Mat,TermInd,X,tol,maxIter)
			implicit none
			real(8), intent(in) :: Mat(:,:), TermInd(:,:)
			integer, intent(inout) :: maxIter
			real(8), intent(inout) :: tol, X(:,:)
			integer iter, rango, i, j
			real(8) error
			
			iter = 0
			error = tol
			rango = size(Mat, dim = 1)
			do while ((iter < maxIter) .and. (tol<=error))
				do i=1,rango
					x(i,:) = TermInd(i,:)
					do j=1, i-1
						x(i,:) = x(i,:) - Mat(i,j)*x(j,:)
					end do
					do j=i+1,rango
						x(i,:) = x(i,:) - Mat(i,j)*x(j,:)
					end do
						x(i,:) = x(i,:)/Mat(i,i)
				end do
				iter = iter +1
				error = NormaMMV(matmul(Mat,X)-TermInd)
				write(*,*)error
			end do
			print*, X
			write(*,'(A,I5)')'El numero de iteraciones fue:',iter
		end subroutine GaussSeidel
		
		subroutine GaussSeidelSOR(Mat, TermInd, X, tol, maxIter, w) !Adaptado a metodo SOR, usar con w = 1.0
			implicit none
			real(8), intent(in) :: Mat(:,:), TermInd(:,:)
			integer, intent(inout) :: maxIter
			real(8), intent(inout) :: tol, X(:,:)
			real(8), allocatable :: Xant(:,:), sigma(:)
			integer iter, rango, cantInd, i, j
			real(8) error, w

			rango = size(Mat, dim=1)
			cantInd = size(TermInd, dim=2)
			allocate(Xant(rango, cantInd), sigma(cantInd))
			iter = 0
			error = tol
			do while ((iter < maxIter) .AND. (tol <= error))
				Xant = X
				do i=1, rango
					sigma = 0
					do j=1, i-1
						sigma = sigma + Mat(i,j) * X(j,:)
					end do
					do j=i+1, rango
						sigma = sigma + Mat(i,j) * X(j,:)
					end do
					sigma = (TermInd(i,:) - sigma)/Mat(i,i)
					X(i,:) = (1-w) * X(i,:) + w * sigma
				end do
				iter = iter + 1
				! Calcula el error como la norma de la diferencia de dos iterados sucesivos
				error = NormaM(Xant - X)
				! Calcula el error como la norma del residuo
				! error = NormaM(matmul(Mat, X) - TermInd)
			end do
			maxIter = iter    
			tol = error		
			print*,X
		end subroutine GaussSeidelSOR
!###################################Fin metodos Indirectos######################################
end module

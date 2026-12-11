program TPfinal
	use ModuloTPF
	implicit none
	real(8) Mat(n,n),TermInd(n),MatAmp(n,n+1),X(n),Carga
	integer Nodo,i,opcion,ios
	
	ios=0
	
	print*,'Ingrese la carga en kg: '
	read(*,*)Carga
	print*,'Ingrese el nodo al que se le aplica la carga: '
	read(*,*)Nodo
	
	Carga=Carga*9.8
	Nodo=Nodo*2
	call System ('CLS')
	
	call IngresaMatriz(Mat)
	call IngresaVec(TermInd)
	call PasaANewton(TermInd,Nodo,Carga)

	print*,'Indique forma de resolver:'
	print*,'1)Metodos Directos'
	print*,'2)Metodos Indirectos' 
	read(*,*)opcion
	call system('CLS')
	
	select case(opcion)
		case(1)
			print*,'Resultados obtenidos con Gauss-Jordan:'
			call GaussJordan(Mat,TermInd,MatAmp)
			do i=1,n
				print*,'x[',i,']=',TermInd(i)
			end do
			read(*,*)
			call system('CLS')
			
			call UnionPg(TermInd)
			read(*,*)
			call system('CLS')
	
			call TensionMaxima(TermInd)
			read(*,*)
			call system('CLS')
			
			open(1, file='GaussJordan.csv',decimal='comma',delim='quote')
			do i=1,n
				write(1,*,IOSTAT = ios)TermInd(i)
			end do
						
		case(2)
			print*,'Resultados obtenidos con Gauss-Seidel'
			call GaussSeidel(Mat,TermInd,X)
			do i=1,n
				print*,'x[',i,']=',X(i)
			end do
			read(*,*)
			call system('CLS')
			
			call UnionPg(X)
			read(*,*)
			call system('CLS')
	
			call TensionMaxima(X)
			read(*,*)
			call system('CLS')
						
			open(1, file='GaussSeidel.csv',decimal='comma',delim='quote')
			do i=1,n
				write(1,*,IOSTAT = ios)X(i)
			end do
	end select	
	call Comparacion											
end program 

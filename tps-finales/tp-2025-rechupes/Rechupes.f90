Program defectopiezasplasticas
Use Parametros
Implicit none
	Real(8) 										::	VolumenPieza,VolumenRechupe, rx, ry!, r
	Real(8), Allocatable, Dimension(:,:,:) 			::	U
	Integer, Allocatable, Dimension(:,:) 			::	cont
	Integer											::	cierrecanal
	

	
	
	Call Title('Calculo de rechupes')									!Setea el titulo de la cmd
	Call File_generate(Folder)											!Crea la carpeta que contiene los archivos de la solucion
	!-------------------------------------------------------------------!
	!					      Calculo de r  							!
	!-------------------------------------------------------------------!
	!	Metodo explicito [1D]:											!
	!	  ✒ Si r < 1/2, El metodo es estable.							!
	!	  ✒ Si r = 1/6, Error de truncamiento minimo.					!
	!	  ✒ Si r > 1/2, El metodo es inestable.							!
	!-------------------------------------------------------------------!
	!	Metodo explicito [2D]:											!
	!	  ✒ Si r < 1/4, El metodo es estable.							!
	!	  ✒ Si r > 1/4, El metodo es inestable.							!
	!-------------------------------------------------------------------!
	!	Metodo explicito [2D]:											!
	!	  ✒ Si r < 1/8, El metodo es estable.							!
	!	  ✒ Si r > 1/8, El metodo es inestable.							!
	!-------------------------------------------------------------------!

	rx = (K*dt)/((dx**2)*p*Cp)   										!los valores de r límite tienen que ser menor a 0.25 en caso bidimensional
	ry = (K*dt)/((dy**2)*p*Cp)
	
	!r=0.6																!Descomentar para seleccionar un dt en base a r, dx y dy
	!Write(*,*) 'dt: ', (r*Cp*p)/(K*(1/dx**2 + 1/dy**2))
	
	!Write(*,*) 'rx= ', rx
	!Write(*,*) 'ry= ', ry
	!Write(*,*) 'r= ', rx+ry
	!-------------------------------------------------------------------!
	!					 Verificacion del metodo						!
	!-------------------------------------------------------------------!
	If ((rx+ry>0.25).or.Ny<pfe) Then									!Verifica si con los parametros ingresados se puede resolver el ejercicio, en caso de no ser posible advierte por pantalla
		If (rx+ry>0.25) Then
			Call Warning('El sistema no converge, es inestable (r debe ser menor a 0.25)',.True.) 			!si los r no son correctos el programa nunca ejeculta el ciclo. Si son menores a 0.25, llama
			Write(*,100) 'rx = ', rx
			Write(*,100) 'ry = ', ry
			Write(*,100) 'r = ', rx+ry
		Else
			Call Warning('La entrada de fundido esta por fuera de la pieza, ajustar pfe y pie',.True.)
			Write(*,*)
			Write(*,Fmt=102) 'pfe max: ',Ny
		End if
	Else
		!---------------------------------------------------------------!
		!				     	   Resolucion							!
		!---------------------------------------------------------------!
		
		
		Allocate(U(0:Nt,0:Nx,0:Ny))
		Call CI(U)														!Lectura de condiciones iniciales	
		!Call M_to_text(U(0,:,:),5,0,Folder//'\CI.txt')					!Descomentar para ver las CI
		
		Write(*,*)
		Call Please_wait('Se estan realizando los calculos, por favor espere')
		Call Paraboloca(U,rx,ry,cierrecanal,cont)
		Call M_to_text(Real(cont,8),1,0,path_Cont)						!Escribe la matriz cont en un archivo de texto
		Deallocate(cont)
		Call A_to_plot_2D(U(:cierrecanal,:,:),Dig,Dec,path_Plot)		!Genera el archivo a graficar
		Call system('Cls')
		
		Write(*,*)
		Call Please_wait('Graficando')
		Call Grafica(1,2,cierrecanal,.False.)
		Call system('Cls')
		
		Write(*,*)
		Call Please_wait('Sigo graficando')
		Call Grafica(1,2,cierrecanal,.True.)
		Call Delate(path_Plot)
		Call system('Cls')
		Call Sleep(1)
		
		VolumenPieza   = X*Y*Z
		VolumenRechupe = calculavolumen(U,cierrecanal)
		Deallocate(U)
		!---------------------------------------------------------------!
		!				    Devolucion de resultados					!
		!---------------------------------------------------------------!
		Write(*,Fmt=101) 'Largo de la pieza en x es:		', X,' m'
		Write(*,Fmt=101) 'Largo de la pieza en y es:		', Y,' m'
		Write(*,Fmt=101) 'Largo de la pieza en z es:		', Z,' m'
		Write(*,Fmt=101) 'Tiempo de estudio de la pieza:		', t,' s'
		Write(*,Fmt=101) 'Tiempo hasta cierre del canal:		', cierrecanal*dt,' s'
		Write(*,*)
		Write(*,Fmt=102) 'Nodos calculados en X son:		',Nx
		Write(*,Fmt=102) 'Nodos calculados en Y son:		',Ny
		Write(*,Fmt=102) 'Nodos calculados en t son:		',Nt
		Write(*,Fmt=102) 'Nodo temporal del cierre del canal:	', cierrecanal
		Write(*,*)
		Write(*,Fmt=100) 'rx: ',rx
		Write(*,Fmt=100) 'ry: ',ry
		Write(*,*)
		Write(*,Fmt=101) 'Temperatura del molde:			',Tm, ' K'
		Write(*,Fmt=101) 'Temperatura del fundido:		',Ti, ' K'
		Write(*,*)
		Write(*,Fmt=101) 													!'Volumen de la pieza:			',VolumenPieza,' m3'
		Write(*,Fmt=103) 'Volumen del rechupe:			',VolumenRechupe,' m3'
		Write(*,Fmt=101) 'Volumen porcentual del rechupe:	',(VolumenRechupe/VolumenPieza)*100,' %'
		Write(*,*)
		Call Warning('Las graficas se encuentran en la carpeta '//Folder,.False.)
	End if
	
	!-------------------------------------------------------------------!
	!					   Formatos de escritura						!
	!-------------------------------------------------------------------!
	100 Format(X,G0,F0.5)
	101 Format(X,G0,F0.5,G0)
	102 Format(X,2G0)
	103 Format(X,G0,F0.10,G0)
	!-------------------------------------------------------------------!
Contains
	Subroutine CI(U)													!Ingresa en U las condiciones de borde y las condiciones iniciales
		Real(8), Dimension(0:,0:,0:), Intent(Out) 	::	U
		!---------------------------------------------------------------!
		!					  Condiciones iniciales						!
		!---------------------------------------------------------------!
		U(0,1:Nx-1,1:Ny-1) = Ti
		!---------------------------------------------------------------!
		!					  Condiciones de borde						!
		!---------------------------------------------------------------!
		!	Setea la temperatura de borde con la temperatura del molde	!
		!		(la temperatura de borde no cambia con el tiempo)		!
		U(:,:,0)  = Tm 													!Borde inferior
		U(:,:,Ny) = Tm													!Borde superior
		U(:,0,:)  = Tm 													!Borde izquierdo
		U(:,Nx,:) = Tm													!Borde derecho 
		!---------------------------------------------------------------!
	End subroutine CI

	Function calculavolumen(U,cierrecanal)								!CALCULO DEL VOLUMEN DE RECHUPE CON LAS GRÁFICAS
		Integer, Intent(In)								::	cierrecanal
		Real(8), Dimension(0:,0:,0:), Intent(In) 		::	U
		
		Real(8) 										::	Vol, Vol1, calculavolumen, T, TaC=Ta-273
		Integer 										::	i, j
		
		
		Vol=0
		Vol1=0
		Do i=1,Nx-1
			Do j=1,Ny-1
				If (U(cierrecanal,i,j)>Tc) Then
					T = U(cierrecanal,i,j) - Ta
					Vol  = Vol  + ((0.000380702186*T**1 + 0.774950826377)*0.001)*dx*dy*Z*p 												!EL 0.001 ES UN CAMBIO DE UNIDAD PARA PASARLO TODO A M3/KG
					Vol1 = Vol1 + ((0.000000089386*TaC**3 - 0.000009981435*TaC**2 + 0.000405854335*TaC**1 + 0.749650201845)*0.001)*dx*dy*Z*ps	!ESTO ES EL VOLUMEN A T=25
				End if
			End do
		End do			

		calculavolumen = Vol - Vol1   									!Vol es con los nodos con T>Tc y Vol1 es con los nodos a Ta.
	End function calculavolumen

	Subroutine Paraboloca(U,rx,ry,cierrecanal,cont)						!Resuelve una ecuacion diferencial parabolica con dispersion en los ejes X e Y por el metodo explisito
		Real(8), Dimension(0:,0:,0:), Intent(Inout) 		::	U
		Real(8), Intent(In)									::	rx, ry	
		Integer, Intent(Out) 								::	cierrecanal
		Integer, Allocatable, Dimension(:,:), Intent(Out) 	::	cont
		
		Integer 											::	i,j,q
		Logical 											::	Abierto
		
		
		Allocate(cont(0:Nx,0:Ny))
		Abierto= .True.													!Inicialmente, el canal esta abierto
		cont=0 
		Do q=1,Nt
			Do i=1,Nx-1
				Do j=1,Ny-1
					If ((U(q-1,i,j)<=Tc).And.(cont(i,j)==0)) then  
						U(q,i,j)=rx*(U(q-1,i+1,j)+U(q-1,i-1,j))+ry*(U(q-1,i,j+1)+U(q-1,i,j-1))+(1-2*rx-2*ry)*U(q-1,i,j)+(ps*0.1*H)/(p*Cp)
						cont(i,j)=1
					Else
						U(q,i,j)=rx*(U(q-1,i+1,j)+U(q-1,i-1,j))+ry*(U(q-1,i,j+1)+U(q-1,i,j-1))+(1-2*rx-2*ry)*U(q-1,i,j)
					End if
				End do
			End do

			If ((U(q,Nx-1,centro)<=Tc).And.(cont(Nx-1,centro)==1).And. Abierto)then		!Verifica si la temperatura en la entrada inferior derecha es mayor a la temperatura de cristalizacion
				cierrecanal = q 										!Guarda el instante temporal en que se cerro el canal
				Abierto= .False.	                                    !Cierra el canal de fundido                 										
			End if
		!---------------------------------------------------------------!
		!					  Entrada de fundido						!
		!---------------------------------------------------------------!
			!Do j=pie,pfe
			!	U(q,0,j) = U(q,1,j) 									!Entrada izquierda inferior
			!End do
			
			!Do j=Ny-pie,Ny-pfe,-1
			!	U(q,0,j) = U(q,1,j) 									!Entrada izquierda superior
			!End do
			
			Do j=pie,pfe
				U(q,Nx,j) = U(q,Nx-1,j) 								!Entrada derecha inferior
			End do
			
			!Do j=Ny-pie,Ny-pfe,-1
			!	U(q,Nx,j) = U(q,Nx-1,j) 								!Entrada derecha superior
			!End do
		!---------------------------------------------------------------!
		!					Condiciones de Neumann						!
		!---------------------------------------------------------------!
		!
		!Do i=1,Nx
		!	U(q,i,0) = U(q,i,1) 										!Borde inferior
		!End do
		!
		!Do j=0,Ny
		!	U(q,Nx,j) = U(q,Nx-1,j) 									!Borde derecho
		!End do															!No activar, interfiere con alguna otra cuenta
		!
		!Do i=1,Nx
		!	U(q,i,Ny) = U(q,i,Ny-1) 									!Borde superior
		!End do
		!
		!Do j=0,Ny	
		!	U(q,0,j) = U(q,1,j) 										!Borde izquierdo
		!End do															
		!---------------------------------------------------------------!
		End do
	End subroutine Paraboloca

	Subroutine Grafica(C1,C2,C3,Gif)									!Genera el script de gnuplot y lo ejecuta, Si Gif=.False. el grafico es una imagen segun las columnas C1, C2 y C3, Si Gif=.True. el grafico es un gif que varia entre t=0 y C3
		Integer, Intent(In)							::	C1,C2,C3
		Logical, Intent(In)							::	Gif
		
		Real(8)										::	Ratio
		Integer										::	Pix_X, Pix_Y, Inc
		
		Ratio = Real(Ny)/Nx												!Calcula el ratio de la imagen de salida en base a las escalas del grafico
		
		Pix_X = 1000													!Pixeles de la imagen de salida en X
		Pix_Y = Int(Aint(Pix_X*Ratio))									!Calcula los pixeles de la imagen de salida en Y para que no salga deformada la escala del grafico
		
		Inc = Int(C3/15)												!Para que no tarde tanto en crear el gif, calculo un incremento. El intremento es cada cuantos dt va a tomar un fotograma del Gif
		
		Open(Unit=5,File=path_Script,Status='Replace')
		Write(5,300) 'cd "'//Folder//'"'								!Ingresa a la carpeta donde se encuentran los archivos a graficar
		Write(5,300)
		Write(5,300) 'set pm3d map'
		Write(5,300) 'set nokey'
		!Write(5,300) 'set yrange [] reverse'							!Invierte el eje Y del grafico
		Write(5,300) 'set xlabel "Eje X [m]"'
		Write(5,300) 'set ylabel "Eje Y [m]"'
		If (Gif) Then
		Write(5,300) 'set title "Difusion t=0 --> t_{cierre}"'			!Titulo del grafico
		Write(5,304) 'set terminal gif animate delay 20 size ',Pix_X,',',Pix_Y	!Define las caracteristicas del gif, el delay es el tiempo que muestra cada imagen del gif
		Write(5,300) 'set output "Animacion.gif"'						!Setea el nombre del png de salida
		Write(5,300)
		Write(5,300) 'k = 3'
		Write(5,303) 'do for[i=3:',C3,']{'
		Write(5,305) 'splot "Plot.dat" using ',C1,':',C2,':k'
		Write(5,302) 'k = k + ',Inc
		Write(5,300) '}'
		Else
		Write(5,300) 'set title "Distribusion en t = t_{cierre}"'		!Titulo del grafico
		Write(5,304) 'set terminal png size ',Pix_X,',',Pix_Y			!Setea el tamaño del png de salida en pixeles
		Write(5,300) 'set output "Distribucion.png"'					!Setea el nombre del png de salida
		Write(5,306) 'splot "Plot.dat" using ',C1,':',C2,':',C3
		End if
		Close(Unit=5,Status='Keep')

		Call system("gnuplot -persist "//path_Script)					!Grafica el script generado
		Call Delate(path_Script)										!Elimina el script que ya no se usa
		!---------------------------------------------------------------!
		!					 Formatos de escritura						!
		!---------------------------------------------------------------!
		300 Format(1G0)
		302 Format(2G0)
		303 Format(3G0)
		304 Format(4G0)
		305 Format(5G0)
		306 Format(6G0)
		!---------------------------------------------------------------!
	End subroutine Grafica



	

	
	Subroutine M_to_text(A,Dig,Dec,path)      			                !Escribe en la ruta "path" un archivo de texto con una matriz mxn
		Real(8), Dimension(:,:), Intent(In)			::	A				!Crea una matriz con las dimensiones de entrada
		Character(Len=*), Intent(In)				::	path			!Crea una variable de caracteres, aqui se encuentra la ruta del archivo
		Integer, Intent(In)							::	Dig, Dec
		
		Character(Len=100)							::	Formato			!Crea una variable de caracteres, aqui se encuentra el formato con que se graba el archivo
		Character									::	Separador		!Caracter con el cual se separan los datos
		Integer 									::	N, M, i			!Crea variables enteras
		
		Separador = ' '
		
		Open(Unit=22,File=path)                                         !Abre un archivo en la ruta "path"
	 
		M = Size(A,Dim=1)												!Lee la cantidad de filas de la matriz
		N = Size(A,Dim=2)												!Lee la cantidad de columnas de la matriz
			
		If (Dec>0) Then													!Si no hay decimales escribe la matriz como un integer para que no quede un punto en el archivo
			Write(Formato,Fmt='(9G0)') '(',N,'(F',Dig,'.',Dec,',"',Separador,'"))'
			Write(Unit=22,Fmt=Formato) (A(i,:),i=1,M)			 		!Escribe la fila i de una matriz [Do implicito]
		Else
			Write(Formato,Fmt='(9G0)') '(',N,'(I',Dig,',"',Separador,'"))'
			Write(Unit=22,Fmt=Formato) (Int(Aint(A(i,:))),i=1,M)		!Escribe la fila i de una matriz [Do implicito]
		End if
		Close(Unit=22)                                                  !Cierra el archivo
	End subroutine M_to_text
	
	Subroutine A_to_plot_2D(A,Dig,Dec,path)								!Genera un archivo para plotear una funcion bidimensional
		Real(8), Dimension(0:,0:,0:), Intent(In)			::	A
		Integer, Intent(In)									::	Dig, Dec
		Character(Len=*), Intent(In)						::	path
		
		Integer												::	i,j,Nt
		Character(Len=100)									::	Formato

		Nt = Size(A,Dim=1) - 1
		
		Write(Formato,Fmt='(7G0)')  '(',Nt+2,'(F',Dig,'.',Dec,',"	"))'
		
		Open(Unit=22, Action='Write', File=path, Status='Replace')
		
		Do j=0, Ny
			Do i=0, Nx
				Write(Unit=22,Fmt=Formato) i*dx, j*dy, A(:,i,j)
			End do
			Write(Unit=22,Fmt='(X)')
		End do
		Close(Unit=22,Status='Keep')
	End subroutine A_to_plot_2D
	
	
	Subroutine Title(Text)												!Setea el titulo de la cmd
		Character(Len=*), Intent(In)					::	Text
		
		Call system("title "//Text)
	End subroutine
	
	Subroutine File_generate(Text)										!Verifica si existe la carpeta de nombre Text en el directorio, de no existir la crea utilizando la cmd
		Character(Len=*), Intent(In)					::	Text
		Logical											::	Ex
		
		Inquire(File = Text,Exist = Ex)
		
		If (Ex .eqv. .False.) Then
		Call system('md '//Text)
		End if
	End subroutine

	Subroutine Please_wait(Text)										!Muestra un texto en pantalla seguido por puntos suspensivos
		Character(Len=*), Intent(In)					::	Text
		
		Integer											::	i, N=4
		
		Write(*,Advance='No',Fmt=11) Text	
		Do i=1,N
			Write(*,Advance='No',Fmt=10) ' .'
			Call Sleep(1)
		End do
		Write(*,Fmt=10)
		
		10 Format(G0)
		11 Format(X,G0)
	End subroutine Please_wait
	
	Subroutine Delate(path)												!Elimina el archivo en la ruta path
		Character(Len=*), Intent(In)					::	path
		
		Call system("del /s /q "//path)
	End subroutine

	Subroutine Warning(Text,Sound)										!Muestra en pantalla el texto, seguido por una serie de beeps
		Character(Len=*), Intent(In)					::	Text
		Logical, Intent(In)								::	Sound
		
		Integer											::	i, N=3
		
		Write(*,*)
		Do i=1,Len(Text)+2
			Write(*,Advance='No',Fmt=10) '-'							!Escribe divisor
		End do
		
		Write(*,*)
		Write(*,*)	Text												!Escribe la advertencia por pantalla
		
		Do i=1,Len(Text)+2
			Write(*,Advance='No',Fmt=10) '-'							!Escribe divisor
		End do
		
		If (Sound) Then
			Do i=1, N														!Reproduce un beep por pantalla varias veces
				Write(*,Fmt=11) char(7)										!Beep
				Call Sleep(1)												!Delay de 1 segundo
			End do
		End if
		Write(*,*)
		
		10 Format(G0)
		11 Format(G0,$)
	End subroutine Warning
End program

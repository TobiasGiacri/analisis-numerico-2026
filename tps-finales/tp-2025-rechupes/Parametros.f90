Module Parametros
Implicit none

Real(8),Parameter 								:: 	dx	= 0.001
Real(8),Parameter 								:: 	dy	= 0.001
Real(8),Parameter 								::	dt	= 1

Real(8),Parameter 								::	X	= 0.1
Real(8),Parameter 								::	Y	= 0.1
Real(8),Parameter 								::	Z	= 10
Real(8),Parameter 								::	t	= 250

Integer,Parameter 								::	Nx	= Int(Aint(X/dx - 0.5)) + 1
Integer,Parameter 								::	Ny	= Int(Aint(Y/dy - 0.5)) + 1
Integer,Parameter 								::	Nt	= Int(Aint(t/dt - 0.5)) + 1

Real(8),Parameter 								:: 	Cp	= 1675.0
Real(8),Parameter 								:: 	K	= 0.15
Real(8),Parameter 								:: 	p	= 895.0
Real(8),Parameter 								:: 	ps	= 946.0
Real(8),Parameter 								:: 	H	= 90000.0

Real(8),Parameter 								:: 	Tm	= 323.0
Real(8),Parameter 								:: 	Ti	= 503.0
Real(8),Parameter 								:: 	Tc	= 446.0
Real(8),Parameter 								:: 	Ta	= 273.0

Integer,Parameter 								::	pie	= 18
Integer,Parameter 								::	pfe	= 24
Integer,Parameter 								::	centro = (pie+pfe)/2

Integer,Parameter 								::	Dig = 10
Integer,Parameter 								::	Dec = 5

Character(Len=*), Parameter						::	Folder = 'Archivos'
Character(Len=*), Parameter						::	path_Script = 'Gnuplot.p'
Character(Len=*), Parameter						::	path_Cont = Folder//'\Cont.dat'
Character(Len=*), Parameter						::	path_Plot = Folder//'\Plot.dat'


!-----------------------------------------------------------------------!
!                             Variables                                	!
!-----------------------------------------------------------------------!
!																		!
!	✒ X:	Medida de la pieza en el eje X				[m]				!
!	✒ Y:	Medida de la pieza en el eje Y				[m]				!
!	✒ Z:	Medida de la pieza en el eje Z				[m]				!
!	✒ t:	Tiempo de estudio de la pieza				[s]				!
!																		!
!	✒ dx:	Paso de avance en X							[m]				!
!	✒ dy:	Paso de avance en Y							[m]				!
!	✒ dt:	Paso de avance en t							[s]				!
!																		!
!	✒ Nx:	Numero de intervalos en x									!
!	✒ Ny:	Numero de intervalos en y									!
!	✒ Nt:	Numero de iteraciones temporales							!
!																		!
!------------------- Caracteristicas del material ----------------------!
!																		!
!	✒ Cp:	Calor especifico							[J/KgK]			!
!	✒ K:	Conductividad termica						[W/m.K]			!
!	✒ p:	Densidad en estado de fundido				[kg/cm3]		!
!	✒ ps:	Densidad en estado solido					[kg/cm3]		!
!	✒ H:	Entalpia									[J/kg]			!
!																		!
!--------------------------- Temperaturas ------------------------------!
!																		!
!	✒ Tm:	Temperatura del molde						[K]				!
!	✒ Ti:	Temperatura del fundido						[K]				!
!	✒ Tc:	Temperatura de cristalizacion				[K]				!
!	✒ Ta:	Temperatura ambiente						[K]				!
!																		!
!------------------------ Entrada de fundido ---------------------------!
!																		!
!	✒ pie:	Ubicacion del lado superior de la entrada        			!
!	✒ pfe:	Ubicacion del lado inferior de la entrada       			!
!	✒ centro: Ubicacion del centro de la entrada						!
!																		!
!----------------------------- General ---------------------------------!
!																		!
!	✒ Dig: Digitos con los cuales se escriben los archivos				!
!	✒ Dec: Decimales con los cuales se escriben los archivos			!
!																		!
!-----------------------------------------------------------------------!
!                               Notas									!
!-----------------------------------------------------------------------!
!																		!
!	 Las variables character contienen las rutas de escritura de los	!
!	archivos utilizados e el programa									!
!																		!
!	 El programa utiliza varias subrrutinas que llaman a la cmd, no		!
!	se como funcionara si se ejecuta en un sistema operativo que no		!
!	sea Windows.														!
!
!

End module

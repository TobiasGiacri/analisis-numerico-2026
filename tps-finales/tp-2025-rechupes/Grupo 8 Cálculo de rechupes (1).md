<!-- Source: Grupo 8 Cálculo de rechupes (1).pptx -->

## Slide 1

Trabajo final de aplicación
Cálculo de rechupes en piezas inyectadas
Integrantes: Hecheme Palauro, Octavio; Martin,Rodrigo ; Vozza German ; Zornetta, Exequiel

---

## Slide 2

Procesamiento de polímeros
Llenado del molde
Enfriamiento desde la superficie hacia el centro
Inyección del polímero fundido
Contracción volumétrica
Rechupes
Moldeo por inyección

---

## Slide 3

Modelado mediante diferencias finitas
Permite mayor sencillez de
configuración
y rapidez en los resultados
Variables :
Temperatura del molde
Temperatura del fundido
Puntos de
inyección
,
ubicación
y cantidad
Geometría
de la pieza

---

## Slide 4

Suposiciones
Polímero
: Polipropileno
isotáctico
(
homopolímero
)
Molde de 0.1 m x 0.1 m x 10 m
Dimensión
Z >> Y y Z>>X (se desprecia en dicho eje la transferencia de calor)
Volumen=0.1m3

---

## Slide 5

Se
calculó
r para determinar
qué
método
usar:
Ecuación
de flujo de calor :
Se obtuvo r = 0.2094 y al ser r<0.25 se puede utilizar el
método
explícito
garantizando una buena exactitud

---

## Slide 6

Discretización de las derivadas parciales para el método explícito

---

## Slide 7

Discretización de las derivadas parciales para el método implícito

---

## Slide 8

Discretización
de las derivadas parciales para el
método
explícito

---

## Slide 9

Estas 3
últimas
expresiones
se reemplazan en la
ecuación
de flujo de calor ,y denominando h=Δx y k=Δy se obtiene:
Estas ecuaciones diferenciales requieren condiciones iniciales y de borde

---

## Slide 10

Parámetros

---

## Slide 11

Código
de C.I y C.B
Subroutine CI(U)			!
Ingresa en U las condiciones de borde y las condiciones iniciales
Real(8), Dimension(0:,0:,0:), Intent(Out) ::U
!Condiciones iniciales
U(0,1:Nx-1,1:Ny-1) = Ti
! Condiciones de borde
!Setea la temperatura de borde con la temperatura del molde
!(la temperatura de borde no cambia con el tiempo)
U(:,:,0)  = Tm
!Borde inferior
U(:,:,Ny) = Tm
!Borde superior
U(:,0,:)  = Tm
!Borde izquierdo
U(:,Nx,:) = Tm
!Borde derecho
End subroutine CI

---

## Slide 12

Código
de Entrada de Fundido
!Entrada de fundido
!Do j=pie,pfe
!U(q,0,j) = U(q,1,j)
!Entrada izquierda inferior
!End do
!Do j=Ny-pie,Ny-pfe,-1
!U(q,0,j) = U(q,1,j)
!Entrada izquierda superior
!End do
Do j=pie,pfe
U(q,Nx,j) = U(q,Nx-1,j)
!Entrada derecha inferior
End do
!Do j=Ny-pie,Ny-pfe,-1
!U(q,Nx,j) = U(q,Nx-1,j)
!Entrada derecha superior
!End do

---

## Slide 13

Condiciones de Neumann
!Condiciones de Neumann
!Do i=1,Nx
!U(q,i,0) = U(q,i,1)
!Borde inferior
!End do
!Do j=0,Ny
!U(q,Nx,j) = U(q,Nx-1,j)
!Borde derecho
!End do
!Do i=1,Nx
!U(q,i,Ny) = U(q,i,Ny-1)
!Borde superior
!End do
!Do j=0,N
!U(q,0,j) = U(q,1,j)
!Borde izquierdo
!End do

---

## Slide 14

Subrutina para graficar
Subroutine
Grafica(C1,C2,C3,Gif)!
Genera el script de gnuplot y lo ejecuta, Si Gif=.False.
El gráfico
es una imagen
según
las columnas C1, C2 y C3, Si Gif=.True. el grafico es un gif que
varía
entre t=0 y C3
Integer, Intent(In)
::	C1,C2,C3
Logical, Intent(In
)	::	Gif
Real
(
8
)	::	Ratio
Integer
::	Pix_X, Pix_Y, Inc
Ratio =
Real
(Ny)/Nx
!Calcula el ratio de la imagen de salida en base a las escalas del
gráfico
Pix_X =
1000
!Pixeles de la imagen de salida en X
Pix_Y =
Int(Aint
(Pix_X*Ratio))
!Calcula los
píxeles
de la imagen de salida en Y para que no salga deformada la escala del
gráfico
Inc =
Int
(C3/
15
)
!Para que no tarde tanto en crear el gif,
calculó
un incremento. El
incremento
es cada cuantos dt va a tomar un fotograma del Gif

---

## Slide 15

Open(Uni
t=5,File=path_Script,
Status
='Replace')
Write
(
5,300
)
'cd "
'
//Folder//
'"
'
!Ingresa a la carpeta donde se encuentran los archivos a graficar
Write
(
5,300
)
Write
(
5,300
)
'set pm3d map'
Write
(
5,300
)
'set nokey'
!Write(5,300) 'set yrange [] reverse'
!Invierte el eje Y del
gráfico
Write(
5,300) 'set xlabel "Eje X [m]"'
Write
(
5,300) 'set ylabel "Eje Y [m]"'
If
(Gif)
Then
Write
(5,300) 'set title "Difusion t=0 --> t_{cierre}"'
!Titulo del grafico
Write
(5,304) 'set terminal gif animate delay 20 size
'
,Pix_X,',',Pix_Y	!
Define las
características
del gif, el delay es el tiempo que muestra cada imagen del gif
Write
(5,300) 'set output "Animacion.gif"
'!Setea el nombre del png de salida
Write
(5,300)
Write
(5,300) 'k = 3'
Write
(5,303) 'do for[i=3
:',C3,
']{'
Write
(5,305) 'splot "Plot.dat" using '
,C1,
':'
,C2,'
:k'
Write
(5,302) 'k = k + ',
Inc
Write
(5,300) '}'
Subrutina para graficar
continuación

---

## Slide 16

Else
Write
(5,300) 'set title "Distribucion en t = t_{cierre}"
'
!Titulo del grafico
Write
(5,304) 'set terminal png size '
,Pix_X,
','
,Pix_Y
!Setea el tamaño del png de salida en pixele
s
Write
(5,300) 'set output "Distribucion.png"'
!Setea el nombre del png de salida
Write
(5,306) 'splot "Plot.dat" using '
,C1,':',C2,':',C3
End if
Close
(
Unit
=
5
,
Status
=
'Keep'
)
Call system
(
"gnuplot -persist "
//path_Script)
!Grafica el script generado
Call
Delate(path_Script)
!Elimina el script que ya no se usa
! Formatos de escritura
300 Format
(
1G0
)
302 Format
(
2G0
)
303 Format
(
3G0
)
304 Format
(
4G0
)
305 Format
(
5G0
)
306 Format
(
6G0
)
End subroutine
Grafica
Subrutina para graficar continuación

---

## Slide 17

Resultados
Distribución
de temperaturas en la pieza
Volumen del rechupe:0.004775 m3
Volumen porcentual del rechupe vs volumen total :4.77%
Iteraciones temporales para el cierre del canal :157

---

## Slide 18

Variación
de la temperatura del molde

---

## Slide 19

Variación
en el tiempo de cierre del canal

---

## Slide 20

Variación
de la temperatura de
inyección

---

## Slide 21

Variación de la temperatura de inyección

---

## Slide 23

Análisis
del cambio en cantidad  y
disposición
de los puntos de
inyección
Dos puntos de inyección
Cuatro puntos de
inyección

---

## Slide 24

Conclusiones
Se obtuvo la
solución
al problema indicado utilizando la
implementación
del
método
Explícito
,y a su vez modificando las diferentes variables de procesamiento es posible conocer la
condición
ideal para la pieza analizada.
Las condiciones de procesamiento son dependientes de la pieza a analizar, la
aplicación
de la misma y las propiedades
mecánicas.
Se realizó la solución del problema mediante la inyección de polipropileno en un punto, cabe destacar que el código puede adaptarse con el fin de agregar puntos de inyección en distintas disposiciones.
Se logró una buena aproximación de la parte superior de la curva teórica de volumen específico vs temperatura, utilizando mínimos cuadrados.

<!-- Source: 2Parciales.pdf -->

<!-- Page 1 -->

Cuestionario 4
CUESTIONARIO N°4 2021. Grupo 1
Ejercicio 1




Es una ecuación diferencial de derivadas parciales Elíptica.
Conozco los valores del borde izquierdo 100°C y de los bordes superior e inferior
ambos con 0°C. Estas condiciones de frontera son condiciones de contorno de
Dirichlet.
En el borde derecho hay una condición de contorno de Neumann, ya que se
especifica los valores de la derivada de u(x,y). En este caso, este borde está aislado,
no hay flujo de calor a través de él.




PROGRAM parcial

IMPLICIT NONE

!Variables
INTEGER, PARAMETER :: N = 8
INTEGER max_iter, i

---

<!-- Page 2 -->

REAL(8), DIMENSION(N) :: X
REAL(8) tol



!Programa Principal
tol = 0.00000001
max_iter = 2000

!VECTOR SOLUCIÓN INICIAL
X = 0.
CALL Gauss_Seidel(X, tol, max_iter)
WRITE(*,'(A, I4)') 'La cantidad de iteraciones fue ', max_iter
WRITE(,) 'El vector solucion es: '
DO i=1, N
  WRITE(*,'(A, I1, A, F10.6)') 'u', i ,' = ', X(i)
END DO

CONTAINS

SUBROUTINE Gauss_Seidel (U, tol, max_iter)

!Variables
REAL(8), DIMENSION(:) :: u
REAL(8), ALLOCATABLE :: u_ant(    🙂
REAL(8), INTENT(IN) :: tol
REAL(8) Error
INTEGER, INTENT(INOUT) :: max_iter
INTEGER N, iter

!Cuerpo
N = SIZE(u)
ALLOCATE(u_ant(N))
Error = 2 * tol
iter = 0
DO WHILE ((Error .GE. tol) .AND. (iter < max_iter))
   u_ant = u
   u(1) = (100. + u(2)+ u(5)) / 4.
   u(2) = (u(1)+ u(3) + u(6)) / 4.
   u(3) = (u(2) + u(4) + u(7)) / 4.
   u(4) = (u(8) +(2* u(3))) / 4.
   u(5) = (100.+ u(1) + u(6)) / 4.
   u(6) = (u(2) + u(7)+ u(5)) / 4.
   u(7) = (u(6) + u(3) + u(8)) / 4.
   u(8) = (u(4) + (2*u(7))) / 4.
   iter = iter + 1

---

<!-- Page 3 -->

!Ya no se podrá calcular el error a través del primer método
  Error = maxval(abs(u - u_ant)) / maxval(abs(u))
END DO
max_iter = iter ! En caso de que querramos saber el número de iteraciones que
hubo (con esto podríamos saber por qué razón salió del ciclo)
DEALLOCATE(u_ant)

END SUBROUTINE Gauss_Seidel

END PROGRAM




Ejercicio 2




   1.   Las EDDP Elípticas son ecuaciones a derivadas segundas las cuales no
        dependen del tiempo, es decir que la variable se analiza en un caso
        estático. Estas ecuaciones poseen condiciones de borde.
        Se aplican para resolver problemas estacionarios tales como distribución
        de calor en sólidos, difusión de partículas y vibración de una membrana.
        Las EDDP Hiperbólicas tienen una derivada de segundo orden
        dependiente del tiempo y a una derivada de segundo orden dependiente
        de la posición en el espacio. Entonces la variable a analizar no solo varía
        según el desplazamiento en la superficie, sino también varía con respecto
        al tiempo. Estas ecuaciones poseen condiciones de borde y condiciones
        iniciales.
        Se aplican para resolver problemas, tales como conducción transitoria de
        calor, difusión transitoria de neutrones y comportamiento de fluidos.

---

<!-- Page 4 -->

Ejercicio 3




Ejercicio 4




CUESTIONARIO N°4 2021. Grupo 2
Ejercicio 1

---

<!-- Page 5 -->

EJERCICIO 2




EJERCICIO 3

---

<!-- Page 6 -->

EJERCICIO 4




EJERCICIO 5

---

<!-- Page 7 -->

Codigo del B

PROGRAM G5EJ8

IMPLICIT NONE

!Variables
!######################################################################
INTEGER, PARAMETER :: N = 15
!######################################################################
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8), PARAMETER :: pi = 3.14159265359
REAL(8) deltaX, deltaT, x, r
INTEGER i, max_iter

!Propiedades de la sustancia estudiada
REAL(8), PARAMETER :: k = 217, c = 907, rho = 2700
open(unit=3,file='Puntos.txt',status='replace')
!Programa Principal

deltaX = 0.25
deltaT=100      !si delta t es dato
!Método Explícito
!r = 0.5 !si no tengo que buscar valor de r
r= (deltaT*k)/(c*rho*((deltaX)**2)) !si r es incognita

!deltaT = (r * c * rho * (deltaX) **2) / k !
!deltaT estará en función de deltaX, esta fórmula sirve para esta E.D.(ecuación del intercambiador de
calor de flujo laminar)
WRITE(*,'(A, F28.5)') 'deltaX = ', deltaX
WRITE(*,'(A, F28.5)') 'deltaT = ', deltaT
WRITE(*,'(A, F28.5)') 'r = ', r
!Corte del ciclo
max_iter = 500

!Condiciones de Frontera
u(0) = 250.
u_ant(0) = 250.

---

<!-- Page 8 -->

u(N+1) = 250

u_ant(N+1) = 250 !no toco

!Condiciones Iniciales
x = deltaX
DO i=1, N
  u_ant(i) = (50*(x**2))-(200*x)+250
  u_ant(i+1)= 250.
  x = x + deltaX
END DO
CALL MetodoExplicito(N, r, u, u_ant, deltaX, deltaT, max_iter)

CONTAINS

SUBROUTINE MetodoExplicito(N, r, u, u_ant, deltaX, deltaT, max_iter)

!Variables
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8) deltaX, deltaT, x, t, r
INTEGER N, i, j, iter, max_iter

!Cuerpo
!######################################################################
x = 0.
t = 0.
!######################################################################
OPEN (UNIT=2, FILE='Temperaturas-MetExp.txt')
WRITE(2,*) ' Tiempo              Distribución de Temperaturas calculadas en'
WRITE(2,*)
WRITE(2,'(A)', ADVANCE='NO') ' t               '
DO i=0, N+1
   WRITE(2,'(A, F5.2, A)', ADVANCE='NO') 'x=', x ,' '
   x = x + deltaX
END DO
WRITE(2,*) !Bajamos en la línea del archivo
WRITE(2,'(F8.3, A)', ADVANCE='NO') t, ' '
!Grabamos las condiciones iniciales en el archivo
DO j=0, N+1
   WRITE(2,'(F9.4)', ADVANCE='NO') u_ant(j)
END DO
WRITE(2,*)
t = t + deltaT
iter = 1
DO WHILE (iter <= max_iter)
   DO i=1, N !Recorremos todo el vector
      u(i) = r * (u_ant(i-1) + u_ant(i+1)) + (1. - 2. * r) * u_ant(i)
   END DO
   WRITE(2,'(F10.3, A)', ADVANCE='NO') t, ' '
   DO j=0, N+1
      WRITE(2,'(F9.4)', ADVANCE='NO') u(j)
   END DO
   WRITE(2,*)
   u_ant = u
   t = t + deltaT

---

<!-- Page 9 -->

iter = iter + 1
END DO
CLOSE(2)
END SUBROUTINE MetodoExplicito
END PROGRAM


CUESTIONARIO 4 2021. Grupo 4
EJERCICIO 1




Utilizo el Metodo explicito, este metodo depende de los valores anteriores y es un metodo mas simple, para
poder discretizar la ecuación diferencial se utiliza el método de diferencias finitas (reemplazo las derivadas
parciales por aproximaciones finitas)
La letra i indica la variable temporal (t) y la letra j indica la variable espacial (x)
DU/Dt= T (i, j+1) - T(i,j) /Dt
D^2U/dx^2 = T(i-1,j) - 2T(i,j) + T (i+1,j) / dx^2
Reemplazo en la ecuacion de derivadas parciales y sabiendo que r es igual a:
r=k.dt/c.p.dx^2
nos queda:
U(i,j)=r*(U(i-1,j+1)+U(i-1,j-1))+(1.-2.*r)*(U(i-1,j))
notar que si r toma un valor de 0.5 la ecuación se simplifica quedando de la siguiente manera
U(i,j)=0.5*(U(i-1,j+1)+U(i-1,j-1))
para que r tome un valor de 0.5 en este caso, el dx tendra que tomar el valor de 0.036m

B) Para este caso use el metodo explicito tomando un dt=30s y un dx=0.05m dando un r=0.2734, y como r<0.5
no hay problemas de inestabilidad con este metodo.
Con estas condiciones planteadas el tiempo que tarda el nodo a 0.35m en llegar a una temperatura menor que
500ºC es de t=3780s y la temperatura fue de T=499.9ºC

PROGRAM G5EJ8

IMPLICIT NONE

!Variables
!######################################################################
INTEGER, PARAMETER :: N = 19
!######################################################################
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8), PARAMETER :: pi = 3.14159265359
REAL(8) deltaX, deltaT, x, r
INTEGER i, max_iter

!Propiedades de la sustancia estudiada

---

<!-- Page 10 -->

REAL(8), PARAMETER :: k = 80.2, c = 447, rho = 7870
open(unit=3,file='Puntos.txt',status='replace')
!Programa Principal

deltaX = 0.05
deltaT=30
!Método Explícito
!r = 0.5
r=(deltaT*k)/(c*rho*(deltaX**2))
!deltaT = (r * c * rho * (deltaX) **2) / k !
!deltaT estará en función de deltaX, esta fórmula sirve para esta E.D.(ecuación del intercambiador de calor de flujo laminar)
WRITE(*,'(A, F8.5)') 'deltaX = ', deltaX
WRITE(*,'(A, F8.5)') 'deltaT = ', deltaT
WRITE(*,'(A, F8.5)') 'r = ',r
!Corte del ciclo
max_iter = 500

!Condiciones de Frontera
u(0) = -25.
u_ant(0) = -25.
u(N+1) = 850.
u_ant(N+1) = 850.

!Condiciones Iniciales
x = deltaX
DO i=1, N
  u_ant(i) = 850
  u_ant(i+1)= 850
  x = x + deltaX
END DO


       CALL MetodoExplicito(N, r, u, u_ant, deltaX, deltaT, max_iter)


CONTAINS

SUBROUTINE MetodoExplicito(N, r, u, u_ant, deltaX, deltaT, max_iter)

!Variables
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8) deltaX, deltaT, x, t, r
INTEGER N, i, j, iter, max_iter

!Cuerpo
!######################################################################
x = 0.
t = 0.
!######################################################################
OPEN (UNIT=2, FILE='Temperaturas-MetExp.txt')
WRITE(2,*) ' Tiempo              Distribución de Temperaturas calculadas en'
WRITE(2,*)
WRITE(2,'(A)', ADVANCE='NO') ' t                '
DO i=0, N+1
   WRITE(2,'(A, F5.2, A)', ADVANCE='NO') 'x=', x ,' '
   x = x + deltaX
END DO
WRITE(2,*) !Bajamos en la línea del archivo
WRITE(2,'(F8.3, A)', ADVANCE='NO') t, ' '
!Grabamos las condiciones iniciales en el archivo
DO j=0, N+1
   WRITE(2,'(F9.4)', ADVANCE='NO') u_ant(j)
END DO
WRITE(2,*)
t = t + deltaT
iter = 1
DO WHILE (iter <= max_iter)
   DO i=1, N !Recorremos todo el vector
      u(i) = r * (u_ant(i-1) + u_ant(i+1)) + (1. - 2. * r) * u_ant(i)
   END DO

---

<!-- Page 11 -->

WRITE(2,'(F8.3, A)', ADVANCE='NO') t, ' '
 DO j=0, N+1
    WRITE(2,'(F9.4)', ADVANCE='NO') u(j)
 END DO
 WRITE(2,*)
 u_ant = u
 t = t + deltaT
 iter = iter + 1
END DO
CLOSE(2)
END SUBROUTINE MetodoExplicito
END PROGRAM

Para este caso use el metodo explicito tomando un dt=30s y un dx=0.05m dando un r=0.2734, y como r<0.5
no hay problemas de inestabilidad con este metodo.
Con estas condiciones planteadas el tiempo que tarda el nodo a 0.35m en llegar a una temperatura menor que
500ºC es de t=3780s y la temperatura fue de T=499.9ºC

C) para las condiciones planteadas en este caso tome los mismo valores de dx=0.05, r=0.2734 y dt=30s, sigo
usando el metodo explicito ya que no hay problemas de inestabilidad
con estas nuevas condiciones de contorno el nodo a 0.35m de la superficie izquierda llega a una temperatura
menor a 500ºC en un tiempo t=4110s y la temperatura fue T=499.12




EJERCICIO 2




EJERCICIO 3

---

<!-- Page 12 -->

CUESTIONARIO 4. 2021. Grupo 5
EJERCICIO 1




EJERCICIO 2

---

<!-- Page 13 -->

EJERCICIO 3




CUESTIONARIO 4. 2020. LIZARRALDE
Ejercicio 1

---

<!-- Page 14 -->

EJERCICIO 2




EJERCICIO 3




EJERCICIO 4




CUESTIONARIO 4. Grupo 3. 2020
EJERCICIO 1

---

<!-- Page 15 -->

PROGRAM puntob

IMPLICIT NONE

!Variables
!######################################################################
INTEGER, PARAMETER :: N = 9
!######################################################################
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8), PARAMETER :: pi = 3.14159265359
REAL(8) deltaX, deltaT, x, r
INTEGER i, max_iter

!Propiedades de la sustancia estudiada
REAL(8), PARAMETER :: k = 50, c = 458, rho = 7849
open(unit=3,file='Puntos.txt',status='replace')
!Programa Principal

deltaX = 0.1
!deltaT=100      !si delta t es dato
!Método Explícito
r = 1/6. !si no tengo que buscar valor de r
!r= (deltaT*k)/(c*rho*((deltaX)**2)) !si r es incognita

deltaT = (r * c * rho * (deltaX) **2) / k !
!deltaT estará en función de deltaX, esta fórmula sirve para esta E.D.(ecuación del intercambiador de calor de
flujo laminar)
WRITE(*,'(A, F28.5)') 'deltaX = ', deltaX
WRITE(*,'(A, F28.5)') 'deltaT = ', deltaT
WRITE(*,'(A, F28.5)') 'r = ', r
!Corte del ciclo
max_iter = 500

!Condiciones de Frontera
u(0) = 25.
u_ant(0) = 25.
u(N+1) = 25
u_ant(N+1) = 25 !no toco

!Condiciones Iniciales
x = deltaX
DO i=1, N
  u_ant(i) = 500.

---

<!-- Page 16 -->

u_ant(i+1)= 25.
  x = x + deltaX
END DO
CALL MetodoExplicito(N, r, u, u_ant, deltaX, deltaT, max_iter)
CONTAINS
SUBROUTINE MetodoExplicito(N, r, u, u_ant, deltaX, deltaT, max_iter)

!Variables
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8) deltaX, deltaT, x, t, r
INTEGER N, i, j, iter, max_iter

!Cuerpo
!######################################################################
x = 0.
t = 0.
!######################################################################
OPEN (UNIT=2, FILE='Temperaturas-MetExp.txt')
WRITE(2,*) ' Tiempo              Distribución de Temperaturas calculadas en'
WRITE(2,*)
WRITE(2,'(A)', ADVANCE='NO') ' t               '
DO i=0, N+1
   WRITE(2,'(A, F5.2, A)', ADVANCE='NO') 'x=', x ,' '
   x = x + deltaX
END DO
WRITE(2,*) !Bajamos en la línea del archivo
WRITE(2,'(F8.3, A)', ADVANCE='NO') t, ' '
!Grabamos las condiciones iniciales en el archivo
DO j=0, N+1
   WRITE(2,'(F9.4)', ADVANCE='NO') u_ant(j)
END DO
WRITE(2,*)
t = t + deltaT
iter = 1
DO WHILE (iter <= max_iter)
   DO i=1, N !Recorremos todo el vector
      u(i) = r * (u_ant(i-1) + u_ant(i+1)) + (1. - 2. * r) * u_ant(i)
   END DO
   WRITE(2,'(F10.3, A)', ADVANCE='NO') t, ' '
   DO j=0, N+1
      WRITE(2,'(F9.4)', ADVANCE='NO') u(j)
   END DO
   WRITE(2,*)
   u_ant = u
   t = t + deltaT
   iter = iter + 1
END DO
CLOSE(2)
END SUBROUTINE MetodoExplicito
END PROGRAM

Se obtiene una T menor a 200°C en t= 7549.169 segundos.


Resolucion punto C

PROGRAM puntoC
IMPLICIT NONE
INTEGER,PARAMETER :: n=11
REAL(8),PARAMETER :: Pi=3.1415,r=1/6.,k=50,C=458,p=7849,deltax=0.1 !Pulgadas a m
REAL(8) deltat,U(n),U_Ant(n),tf
INTEGER j

---

<!-- Page 17 -->

deltat=119.82807
OPEN(UNIT=1,FILE='temperaturas.dat',STATUS='REPLACE')

!Condiciones iniciales y de frontera
U(:)=500.
U(1)=25.
U(n)=25.
tf=0
DO WHILE (U(6)>=40.)
          CALL EscribeVec(U,tf)
          U_Ant=U
          DO j=2,n-1
                    U(j)=r*((U_Ant(j-1)+U_Ant(j+1)))+(1.0-2.0*r)*U_Ant(j)
          END DO
          tf=tf+deltat
          U(n)=(25-(tf/10.))
END DO

CLOSE(1,STATUS='keep')
CALL SYSTEM("gnuplot -persist script.txt")

CONTAINS

SUBROUTINE EscribeVec(X,tf)
      REAL(8) X(n)
      INTEGER j
      REAL(8) paso,tf

         paso=0
         DO j=1,n
                    WRITE(1,'(F20.5,X,F20.5,X,F20.5)')paso,tf,X(j)
                    paso=paso+deltax
         END DO
         WRITE (1,'(x)')
END SUBROUTINE EscribeVec
END PROGRAM
Para x=0.5 la T es menor a 100 en 8387.96501 segundos


EJERCICIO 2




CUESTIONARIO 4. Grupo 5.2020
EJERCICIO 1

---

<!-- Page 18 -->

EJERCICIO 2

---

<!-- Page 20 -->

CUESTIONARIO N°4 2022. Grupo 1




   1. Utilizó para resolverlo un método explícito




Pregunta 2
   a) En el método de resolución de ecuaciones diferenciales hiperbólicas,
      explique con detalle cómo se calcula el primer paso de tiempo.
      Para calcular el primer valor de una EDDP hiperbólica se necesita conocer
                                                                        𝑗−1
      la velocidad inicial, ya que es necesario cambiar el término 𝑢𝑖         de la
                                                    −1       1
      ecuación general por un valor que resulta 𝑢𝑖       = 𝑢𝑖 − 2 𝑣(𝑥) Δ𝑡.
      Para llegar a la ecuación general:
      Siendo la ecuación general: U=u+u-u (para llegar a esto, en el caso de
      cuerdas se consideró que T*g*(dt^2)/ (w*(dx^2))=1). Lo que permite obtener
      un avance temporal = dt= dx/(T+g/w)^1/2.Ahora, reemplazando el valor de
      upara el instante inicial j=0, se llega a: u=u+u-u+ 2 v(x) Δt.Reordenando se
      obtiene la expresión que permite realizar el cálculo de los valores
      correspondientes al primer paso del método:u=(u+u)/2+ 2 v(x) ΔtEsto es
      necesario realizarlo ya que no se tienen datos de un tiempo anterior a las
      condiciones iniciales.
   b) Describir las características de las EDDP parabólicas, hiperbólicas y
      elípticas.

---

<!-- Page 21 -->

Las EDDP Elípticas son ecuaciones a derivadas segundas las cuales no
       dependen del tiempo, es decir que la variable se analiza en un caso
       estático. Estas ecuaciones poseen condiciones de borde.

       Las EDDP Parabólicas tienen una derivada de primer orden dependiente
       del tiempo y a una derivada de segundo orden dependiente de la posición
       en el espacio. Entonces la variable a analizar no solo varía según el
       desplazamiento en la superficie, sino también varía con respecto al tiempo.
       Estas ecuaciones poseen condiciones de borde y condiciones iniciales.

       Las EDDP Hiperbólicas tienen una derivada de segundo orden
       dependiente del tiempo y a una derivada de segundo orden dependiente
       de la posición en el espacio. Entonces la variable a analizar no solo varía
       según el desplazamiento en la superficie, sino también varía con respecto
       al tiempo.




Correctas:
   ● b
   ● e.
   ● c?

---

<!-- Page 22 -->

Correctas:
   ● b.
   ● f.

Falsas:

---

<!-- Page 23 -->

CUESTIONARIO N°4 2022. Grupo 4




Correctas:
-(c) Al utilizar el metodo explicito con r=0.5,el valor de la funcion en el tiempo
actual se calcula como el promedio de los valores de izquierda y derecha del
mismo en el tiempo anterior
-(d) El metodo implicito converge siempre a la solucion buscada con una gran
exactitud

---

<!-- Page 24 -->

Correctas:
-(a) El orden de error de la discretizacion depende de la forma de discretizarla
-(b) Es posible utilizar una discretizacion tanto ascendente como centrada

---

<!-- Page 25 -->

Correctas:
-(a) La discretizacion tiene en cuenta valores de dos intervalos de tiempo
atras
-(d) Se puede aplicar una discretizacion explicita de la ecuacion exepto para la
primera iteracion

---

<!-- Page 27 -->

Cuestionario 5
CUESTIONARIO 5. 2021 LIZARRALDE
EJERCICIO 1




Respuesta:
   a)
program Te_amo_capo_<3
!Este programa calcula la aproximacion de funciones dados los puntos



implicit none

real(8),dimension(:,:),allocatable:: mat
real(8),dimension(:),allocatable::vecd,veca,vecdi
integer ans
Write (*,*) '*********************Puntos equispaciados*************************************'
Write (*,*) 'Ingrese 1 si quiere diferencias ascendentes (valor a la cabeza de la tabla)'
Write (*,*) 'Ingrese 2 si quiere diferencias descendentes (valor cerca del fin de la tabla)'
Write (*,*) ' '
Write (*,*) '*********************Puntos no equispaciados**********************************'
Write (*,*) 'Ingrese 3 si quiere diferencias divididas'
read*,ans
select case (ans)
case(1)
call system ("clear")
call ingreso_puntos(mat)
call system ("clear")
call ascendentes(mat,veca)
call muestrapoli(veca,mat,1)
call grabapoli(veca,mat,1)
Write (*,*)
Write (*,*) 'RECORDAR S=(X-Xo)/h'
case(2)
call system ("clear")
call ingreso_puntos(mat)
call system ("clear")
call descendentes(mat,vecd)
call muestrapoli(vecd,mat,2)
call grabapoli(vecd,mat,2)
Write (*,*)

---

<!-- Page 28 -->

Write (*,*) 'RECORDAR S=(X-Xo)/h'
case(3)
call system ("clear")
call ingreso_puntos(mat)
call system ("clear")
call divididas(mat,vecdi)
call muestrapoli(vecdi,mat,3)
call grabapoli(vecdi,mat,3)
end select

!***********************************************************************
contains

subroutine ingreso_puntos (mat)
real(8),dimension(:,:),allocatable:: mat
integer cant,i
!integer j

print*,'Ingrese la cantidad de pares de puntos'
read*,cant
allocate (mat(cant,-1:cant-1))
! Armo una matriz de la forma (xi f(xi) D D2 D3 ... Dn )
mat=0

do i=1,cant

 print*,'Ingrese el punto P',i
 read*,mat(i,-1)
 read*,mat(i,0)



end do

!do i=1,cant
! do j=-1,cant-1
! write (*,'(f10.6)',advance='no'),mat(i,j)
! end do
! write (*,*)
!end do
!read*,
end subroutine
!***********************************************************************

subroutine ascendentes(mat,veca)
real(8),dimension(:,:),allocatable :: mat
real(8),dimension(:),allocatable :: veca
integer i,j,cant

cant=size(mat,dim=1)
allocate(veca(0:cant-1))
do j=1,cant-1
 do i=1,cant-j

 mat(i,j) = mat(i+1,j-1)-mat(i,j-1)

---

<!-- Page 29 -->

end do
end do

print*,'El vector de diferencias ascendentes es '

do i=0,cant-1
 veca(i)=mat(1,i)
 write (*,'(f10.6)',advance='no') mat (1,i)

end do

read(*,*)
print*,'La matriz queda '



do i=1,cant
 do j=-1,cant-1
  write(*,'(f10.6)',advance='no') mat(i,j)
 end do
 write(*,*)
end do
read*,

end subroutine

!***********************************************************************
subroutine descendentes (mat,vecd)
real(8),dimension(:,:),allocatable :: mat
real(8),dimension(:),allocatable :: vecd
integer i,j,cant

cant=size(mat,dim=1)
allocate(vecd(0:cant-1))
do j=1,cant-1 !calcula la columna 1 de los D1, a la columna cant-1
 do i=cant,2+j-1,-1

 mat(i,j) = mat(i,j-1)-mat(i-1,j-1)
 end do
end do

print*,'El vector de diferencias descendentes es '

do i=0,cant-1
 vecd(i)=mat(cant,i)
 write (*,'(f17.6)',advance='no') mat(cant,i)

end do

read(*,*)
print*,'La matriz queda '

do i=1,cant
 do j=-1,cant-1
 write(*,'(f10.6)',advance='no') mat(i,j)
end do

---

<!-- Page 30 -->

write(*,*)
end do
read*,



end subroutine
!***********************************************************************

subroutine divididas(mat,vecdi)
real(8),dimension(:,:),allocatable :: mat
real(8),dimension(:),allocatable :: vecdi
integer i,j,cant

cant=size(mat,dim=1)
allocate(vecdi(0:cant-1))

do j=1,cant-1
 do i=1,cant-j
 mat(i,j) = (mat(i+1,j-1)-mat(i,j-1))/(mat(i+j,-1)-mat(i,-1))
 end do
end do

print*,'El vector de diferencias divididas es '

do i=1,cant-1
 vecdi(i)=mat(1,i)
 write (*,'(f10.6)',advance='no') mat (1,i)

end do

read(*,*)
print*,'La matriz queda '



do i=1,cant
 do j=-1,cant-1
  write(*,'(f10.6)',advance='no') mat(i,j)
 end do
 write(*,*)
end do
read*,

end subroutine
!***********************************************************************

function fact(n)
integer fact, n,i
fact=1
do i=1,n
fact=fact*i
end do

end function
!***********************************************************************

---

<!-- Page 31 -->

subroutine muestrapoli(vector,mat,metodo)
real(8), intent(in), allocatable, dimension(:) :: vector
real(8), intent(in), allocatable, dimension(:,:) :: mat
integer, intent(in) :: metodo
integer cant,i,j
cant=size(mat,dim=1)

write (*,*) ' El polinomio resultante es:'




if (metodo==1) then
write (*,*) ' metodo ascendente'
write (*,'(A1,I2,A6)', advance='no') 'P',cant-1,'(S) = '

do i=0,cant-1
if (i==0) then
 write (*,'(f10.6,A3)',advance='no') vector(i),' + '
else if ((i==cant-1).and.(i/=1)) then
   do j=0,i-1
   if (j/=i-1) then
       write (*,'(A3,I2,A2)',advance='no') '(S-',j,')*'
   else if (j==i-1) then
          write (*,'(A3,I2,A1)',advance='no') '(S-',j,')'
   end if
   end do
   write (*,'(A4,I5,A2,f10.6)',advance='no') '*(1/',fact(i),')*',vector(i)

else if ((i==1).and.(i/=cant-1)) then
write (*,'(f10.6,A5)',advance='no') vector(i),'*S + '

else if ((i==1).and.(i==cant-1)) then
write (*,'(f10.6,A2)',advance='no') vector(i),'*S'

else
  do j=0,i-1
  if (j/=i-1) then
      write (*,'(A3,I2,A2)',advance='no') '(S-',j,')*'
  else if (j==i-1) then
         write (*,'(A3,I2,A1)',advance='no') '(S-',j,')'
  end if
  end do
  write (*,'(A4,I5,A2,f10.6,A3)',advance='no') '*(1/',fact(i),')*',vector(i),' + '
end if
end do




else if (metodo==2) then
write (*,*) ' metodo descendente'
write (*,'(A1,I2,A6)', advance='no') 'P',cant-1,'(S) = '
do i=0,cant-1
 if (i==0) then
 write (*,'(f10.6,A3)',advance='no') vector(i),' + '
else if ((i==cant-1).and.(i/=1)) then

---

<!-- Page 32 -->

do j=0,i-1
  if (j/=i-1) then
      write (*,'(A3,I2,A2)',advance='no') '(S+',j,')*'
  else if (j==i-1) then
         write (*,'(A3,I2,A1)',advance='no') '(S+',j,')'
  end if
  end do
  write (*,'(A4,I5,A2,f10.6)',advance='no') '*(1/',fact(i),')*',vector(i)

else if ((i==1).and.(i/=cant-1)) then
write (*,'(f10.6,A5)',advance='no') vector(i),'*S + '

else if ((i==1).and.(i==cant-1)) then
write (*,'(f10.6,A2)',advance='no') vector(i),'*S'

else
  do j=0,i-1
  if (j/=i-1) then
      write (*,'(A3,I2,A2)',advance='no') '(S+',j,')*'
  else if (j==i-1) then
         write (*,'(A3,I2,A1)',advance='no') '(S+',j,')'
  end if
  end do
  write (*,'(A4,I5,A2,f10.6,A3)',advance='no') '*(1/',fact(i),')*',vector(i),' + '
end if
end do




else if (metodo==3) then
write (*,*) ' metodo divididas'
write (*,'(A1,I2,A6)', advance='no') 'P',cant-1,'(x) = '
do i=1,cant
 if (i==1) then
 write (*,'(f10.6,A3)',advance='no') vector(i-1),' + '

 else if (i==cant) then
  do j=1,i-1
  if (j/=i-1) then
      write (*,'(A3,f10.6,A2)',advance='no') '(X-',mat(j,-1),')*'

  else if (j==i-1) then
       write (*,'(A3,f10.6,A1)',advance='no') '(X-',mat(j,-1),')'
  end if
  end do
  write (*,'(A1,f10.6)',advance='no') '*',vector(i-1)

 else
  do j=1,i-1
  if (j/=i-1) then
      write (*,'(A3,f10.6,A2)',advance='no') '(X-',mat(j,-1),')*'
  else if (j==i-1) then
         write (*,'(A3,f10.6,A1)',advance='no') '(X-',mat(j,-1),')'
  end if
  end do

---

<!-- Page 33 -->

write (*,'(A1,f10.6,A3)',advance='no') '*',vector(i-1),' + '

 end if
end do



end if



end subroutine
!***********************************************************************

subroutine grabapoli(vector,mat,metodo)
real(8), intent(in), allocatable, dimension(:) :: vector
real(8), intent(in), allocatable, dimension(:,:) :: mat
integer, intent(in) :: metodo
integer cant,i,j
cant=size(mat,dim=1)
open (3,file='poli.dat',status='replace')
write (3,*) ' El polinomio resultante es:'




if (metodo==1) then
write (3,*) ' metodo ascendente'
write (3,'(A1,I2,A6)', advance='no') 'P',cant-1,'(S) = '

do i=0,cant-1
if (i==0) then
 write (3,'(f10.6,A3)',advance='no') vector(i),' + '
else if ((i==cant-1).and.(i/=1)) then
   do j=0,i-1
   if (j/=i-1) then
       write (3,'(A3,I2,A2)',advance='no') '(S-',j,')*'
   else if (j==i-1) then
          write (3,'(A3,I2,A1)',advance='no') '(S-',j,')'
   end if
   end do
   write (3,'(A4,I5,A2,f10.6)',advance='no') '*(1/',fact(i),')*',vector(i)

else if ((i==1).and.(i/=cant-1)) then
write (3,'(f10.6,A5)',advance='no') vector(i),'*S + '

else if ((i==1).and.(i==cant-1)) then
write (3,'(f10.6,A2)',advance='no') vector(i),'*S'

else
  do j=0,i-1
  if (j/=i-1) then
      write (3,'(A3,I2,A2)',advance='no') '(S-',j,')*'
  else if (j==i-1) then
         write (3,'(A3,I2,A1)',advance='no') '(S-',j,')'
  end if
  end do
  write (3,'(A4,I5,A2,f10.6,A3)',advance='no') '*(1/',fact(i),')*',vector(i),' + '

---

<!-- Page 34 -->

end if
end do




else if (metodo==2) then
write (3,*) ' metodo descendente'
write (3,'(A1,I2,A6)', advance='no') 'P',cant-1,'(S) = '
do i=0,cant-1
 if (i==0) then
 write (3,'(f10.6,A3)',advance='no') vector(i),' + '
else if ((i==cant-1).and.(i/=1)) then
   do j=0,i-1
   if (j/=i-1) then
       write (3,'(A3,I2,A2)',advance='no') '(S+',j,')*'
   else if (j==i-1) then
          write (3,'(A3,I2,A1)',advance='no') '(S+',j,')'
   end if
   end do
   write (3,'(A4,I5,A2,f10.6)',advance='no') '*(1/',fact(i),')*',vector(i)

else if ((i==1).and.(i/=cant-1)) then
write (3,'(f10.6,A5)',advance='no') vector(i),'*S + '

else if ((i==1).and.(i==cant-1)) then
write (3,'(f10.6,A2)',advance='no') vector(i),'*S'

else
  do j=0,i-1
  if (j/=i-1) then
      write (3,'(A3,I2,A2)',advance='no') '(S+',j,')*'
  else if (j==i-1) then
         write (3,'(A3,I2,A1)',advance='no') '(S+',j,')'
  end if
  end do
  write (3,'(A4,I5,A2,f10.6,A3)',advance='no') '*(1/',fact(i),')*',vector(i),' + '
end if
end do




else if (metodo==3) then
write (3,*) ' metodo divididas'
write (3,'(A1,I2,A6)', advance='no') 'P',cant-1,'(x) = '
do i=1,cant
 if (i==1) then
 write (3,'(f10.6,A3)',advance='no') vector(i-1),' + '

 else if (i==cant) then
  do j=1,i-1
  if (j/=i-1) then
      write (3,'(A3,f10.6,A2)',advance='no') '(X-',mat(j,-1),')*'

  else if (j==i-1) then
       write (3,'(A3,f10.6,A1)',advance='no') '(X-',mat(j,-1),')'

---

<!-- Page 35 -->

end if
  end do
  write (3,'(A1,f10.6)',advance='no') '*',vector(i-1)

 else
  do j=1,i-1
  if (j/=i-1) then
      write (3,'(A3,f10.6,A2)',advance='no') '(X-',mat(j,-1),')*'
  else if (j==i-1) then
         write (3,'(A3,f10.6,A1)',advance='no') '(X-',mat(j,-1),')'
  end if
  end do
  write (3,'(A1,f10.6,A3)',advance='no') '*',vector(i-1),' + '

 end if
end do



end if
close (3, status='keep')

end subroutine
!***********************************************************************



end program

Método newton Ascendente
P12(S) = 0.002208 + 0.253249*S + (S- 0)*(S- 1)*(1/ 2)* 0.012716 + (S- 0)*(S- 1)*(S- 2)*(1/ 6)* -0.118549 +
(S- 0)*(S- 1)*(S- 2)*(S- 3)*(1/ 24)* 0.254025 + (S- 0)*(S- 1)*(S- 2)*(S- 3)*(S- 4)*(1/ 120)* -0.516380 + (S- 0)*(S-
1)*(S- 2)*(S- 3)*(S- 4)*(S- 5)*(1/ 720)* 0.943810 + (S- 0)*(S- 1)*(S- 2)*(S- 3)*(S- 4)*(S- 5)*(S- 6)*(1/ 5040)*
-1.575062 + (S- 0)*(S- 1)*(S- 2)*(S- 3)*(S- 4)*(S- 5)*(S- 6)*(S- 7)*(1/40320)* 2.426743 + (S- 0)*(S- 1)*(S- 2)*(S-
3)*(S- 4)*(S- 5)*(S- 6)*(S- 7)*(S- 8)*(1/*****)* -3.411905 + (S- 0)*(S- 1)*(S- 2)*(S- 3)*(S- 4)*(S- 5)*(S- 6)*(S- 7)*(S-
8)*(S- 9)*(1/*****)* 4.118872 + (S- 0)*(S- 1)*(S- 2)*(S- 3)*(S- 4)*(S- 5)*(S- 6)*(S- 7)*(S- 8)*(S- 9)*(S-10)*(1/*****)*
-3.241762 + (S- 0)*(S- 1)*(S- 2)*(S- 3)*(S- 4)*(S- 5)*(S- 6)*(S- 7)*(S- 8)*(S- 9)*(S-10)*(S-11)*(1/*****)* -2.758017

    b)
Ingresa número a programa y programa devuelve número

    c)


EJERCICIO 2

---

<!-- Page 36 -->

EJERCICIO 3




EJERCICIO 4




CUESTIONARIO 5. 2021. Grupo 2
EJERCICIO 1

---

<!-- Page 37 -->

EJERCICIO 2




EJERCICIO 3




EJERCICIO 4

---

<!-- Page 38 -->

CUESTIONARIO 5.2021. Grupo 4
EJERCICIO 1




EJERCICIO 2

---

<!-- Page 39 -->

EJERCICIO 3

---

<!-- Page 40 -->

EJERCICIO 4




CUESTIONARIO 5. 2021. Grupo 5
EJERCICIO 1

---

<!-- Page 41 -->

EJERCICIO 2




EJERCICIO 3

---

<!-- Page 42 -->

CUESTIONARIO 5.2020. Grupo 2
EJERCICIO 1

Describa las características de los métodos de Lagrange, Newton Ascendente,
Newton Descendente y Newton diferencias divididas. Que ventajas, desventajas y
limitaciones tiene cada uno de ellos, en que caso usaría cada uno y en que caso
no los usaría.

EJERCICIO 2




EJERCICIO 3




EJERCICIO 4

---

<!-- Page 43 -->

EJERCICIO 5




CUESTIONARIO 5. 2020 LIZARRALDE
EJERCICIO 1

---

<!-- Page 44 -->

EJERCICIO 2




EJERCICIO 3

---

<!-- Page 45 -->

EJERCICIO 4




CUESTIONARIO 5. 2020. Grupo 3
EJERCICIO 1

---

<!-- Page 46 -->

EJERCICIO 2




CUESTIONARIO 5. 2020. GRUPO 5
EJERCICIO 1

---

<!-- Page 47 -->

EJERCICIO 2

---

<!-- Page 48 -->

CUESTIONARIO 5. 2022 grupo 1




Correctas:
   ● A. Dado un conjunto de puntos equiespaciados, el polinomio P(s) obtenido
      por la fórmula de Lagrange para es el mismo que se obtiene por la fórmula
      de Newton con diferencias ascendentes.
   ● D. Dado un conjunto de puntos equiespaciados, el polinomio P(x) obtenido
      por la fórmula de Lagrange es el mismo que se obtiene por la fórmula de
      Newton con diferencias divididas.
   ● C. Dado un conjunto de datos de 6 puntos L (x ) es igual a 0.

EJERCICIO 2

---

<!-- Page 49 -->

0.953426 -0.240610 0.018279 -0.192634 0.257794 -0.264168 0.1972324

respuesta correcta c

---

<!-- Page 50 -->

EJERCICIO 3

EJERCICIO 4


CUESTIONARIO 5. 2022 LUCAS
Ejercicio 1




Ejercicio 2

---

<!-- Page 51 -->

Ejercicio 3

---

<!-- Page 52 -->

Correctas:
-(d) La varianza es un valor objetivo que permite decidir cuál es el grado del polinomio más
adecuado par aproximar
-(e) En la implementación del método se requiere resolver un sistema de ecuaciones lineales que no
es estrictamente diagonal dominante


Ejercicio 4




Correctas:
-(a) Varios polinomios de grado 7 van a interpolar los valores datos
-(e) Los coeficientes indeterminados se pueden obtener con la resolución de un sistema lineal

---

<!-- Page 53 -->

Cuestionario 5. 2021. Grupo 3
Ejercicio 1

---

<!-- Page 54 -->

Cuestionario 6
CUESTIONARIO 6. 2021 LIZARRALDE
EJERCICIO 1




EJERCICIO 2




Program ejercicio_2
IMPLICIT NONE
INTEGER,PARAMETER :: N=3 !NUMERO DE PUNTOS
REAL(8),PARAMETER :: a=1.0,b=3.0,h=(2. /17.) !h=0.25 h=0.5 !LIMITES DE
INTEGRACION Y TAMAÑO DEL INTERVALO
REAL(8) V(N)

CALL CargaDatos(V)
WRITE(*,'(A31,F10.8)')'El resultado por trapecios es: ',Trapecios(n,h,V)
WRITE(*,'(A30,F20.8)')'El resultado por Romberg es : ',Romberg(V)

---

<!-- Page 55 -->

CONTAINS

!CARGO LOS DATOS DE LA TABLA
SUBROUTINE CargaDatos(V)
     INTEGER i
     REAL(8) V(n)

      OPEN(UNIT=1,FILE='Puntos.txt',ACCESS='SEQUENTIAL',ACTION='READ')
      DO i=1,n
             READ(1,'(F6.4)')V(i) !Acordarse de cambiar los f segun el set de datos
      END DO

END SUBROUTINE CargaDatos

!Función que calcula la integral numérica por el método de los Trapecios
REAL(8) FUNCTION trapecios(n,h,V)
      INTEGER n
      REAL(8) V(n),h

      trapecios=h*(V(1)+2*SUM(V(2:n-1))+V(n))/2.0

END FUNCTION trapecios

!Función que calcula la integral numérica por el método de Romberg
FUNCTION romberg(V)
      INTEGER i, j, nt, nv, step
      REAL(8) romberg, v(n)
      REAL(8), ALLOCATABLE :: t(:)

      step = n-1
      nt = NINT(LOG(REAL(step))/LOG(2.))
      ALLOCATE(t(0:nt))
      DO i=0, nt
             t(i) = trapecios(NINT(2.**i)+1, step*h, v(::step))
             step = step/2
      ENDDO
      nv = nt-1
      DO j=2, nt+1
             DO i=0, nv
                      t(i) = (4**(j-1)*t(i+1) - t(i))/(4**(j-1)-1)
             ENDDO
             nv = nv - 1

---

<!-- Page 56 -->

ENDDO
     romberg = t(0)

END FUNCTION romberg
End program ejercicio_2

EJERCICIO 3




EJERCICIO 4




  1) Falso. El método de bisección solo puede calcular raíces reales del
     problema.
  2) Verdadero.
  3) Falso. El método de Newton tiene como condición de convergencia que la
     tangente en el extremo del intervalo cuya derivada sea mínima cruce al eje
     x en el intervalo.
  4) Falso.
  5) Verdadero.




CUESTIONARIO 6. 2021. Grupo 2
EJERCICIO 1

---

<!-- Page 57 -->

EJERCICIO 2




EJERCICIO 3

---

<!-- Page 58 -->

EJERCICIO 4




CUESTIONARIO 6. 2021. Grupo 4
EJERCICIO 1

---

<!-- Page 59 -->

EJERCICIO 2




  1.   El resultado es 0.67819181434755227
       Codigo:
       PROGRAM EJ3D
       IMPLICIT NONE
       INTEGER, PARAMETER :: N=7 !Cantidad de puntos
       REAL(8), PARAMETER :: a=-1.,b=1.,h=(b-a)/(N-1) !Paso
       REAL(8), PARAMETER :: PI = 3.14159265358979323846264338327950288419716939937510
       REAL(8) V(n),x
       INTEGER i

       x=-1.
       DO i=1,N
                  V(i)=(1/(2*PI)**(0.5))*exp((-x**2)/2)
                  x=x+h
       END DO

       WRITE(*,*)'El resultado es',trapecios(V)

       CONTAINS

       !CARGO LOS DATOS DE LA TABLA
       SUBROUTINE CargaDatos(V)
               INTEGER i
               REAL(8) V(n)

                  OPEN(UNIT=1,FILE='Puntos.txt',ACCESS='SEQUENTIAL',ACTION='READ')
                  DO i=1,n
                           READ(1,'(F6.4)')V(i) !Acordarse de cambiar los f segun el set de datos
                  END DO

       END SUBROUTINE CargaDatos

       !Función que calcula la integral numérica por el método de los Trapecios

---

<!-- Page 60 -->

REAL(8) FUNCTION trapecios(V)
                 REAL(8) V(n)

                   trapecios=h*(V(1)+2*SUM(V(2:n-1))+V(n))/2.0

        END FUNCTION trapecios




        END PROGRAM EJ3D




     2. El resultado por un tercio de Simpson es:                            0.682758604455234
        Codigo:
        PROGRAM EJ3D2
        IMPLICIT NONE
        INTEGER,PARAMETER :: N=7 !NUMERO DE PUNTOS [IMPORTANTE: tiene que ser un número IMPAR]
        REAL(8),PARAMETER :: a=-1.,b=1.,h=(b-a)/(N-1) !LIMITES DE INTEGRACION [a,b] Y TAMAÑO DEL INTERVALO
        REAL(8), PARAMETER :: PI = 3.14159265358979323846264338327950288419716939937510
        REAL(8) V(N),x
        INTEGER i

        DO i=1,N
                   x=a+(i-1)*h !NO SE TOCA
                   v(i)=(1/(2*PI)**(0.5))*exp((-x**2)/2) !FUNCION F(X)
        END DO
        WRITE(*,'(A42,F20.15)')'El resultado por un tercio de Simpson es: ',Simpson13(V)

        CONTAINS

        !Función que calcula la integral numérica por el método de 1/3 de Simpson
        REAL(8) FUNCTION simpson13(v)
                  REAL(8) v(n)

                   simpson13 = h*(v(1)+4*SUM(v(2:n-1:2))+2*SUM(v(3:n-2:2))+v(n))/3.0

        END FUNCTION simpson13

        END PROGRAM EJ3D2



   3.
EJERCICIO 3




1.

---

<!-- Page 61 -->

2.




EJERCICIO 4




CUESTIONARIO 6. 2021. Grupo 5
EJERCICIO 1

---

<!-- Page 62 -->

EJERCICIO 2




EJERCICIO 3

---

<!-- Page 63 -->

CUESTIONARIO 6. 2020 LIZARRALDE
EJERCICIO 1




EJERCICIO 2




   1.
EJERCICIO 3




EJERCICIO 4




EJERCICIO 5

---

<!-- Page 64 -->

CUESTIONARIO 6. 2020. Grupo 2
EJERCICIO 1
Explique en detalle, en qué consiste el método de 1/3 Simpson, sus ventajas y
desventajas respecto de otros métodos, y limitaciones.

EJERCICIO 2




EJERCICIO 3

---

<!-- Page 65 -->

CUESTIONARIO 6. 2020. Grupo 3
EJERCICIO 1




  1.   El resultado es 0.67819181434755227
       Codigo:
       PROGRAM EJ3D
       IMPLICIT NONE
       INTEGER, PARAMETER :: N=7 !Cantidad de puntos
       REAL(8), PARAMETER :: a=-1.,b=1.,h=(b-a)/(N-1) !Paso
       REAL(8), PARAMETER :: PI = 3.14159265358979323846264338327950288419716939937510
       REAL(8) V(n),x
       INTEGER i

       x=-1.
       DO i=1,N
                  V(i)=(1/(2*PI)**(0.5))*exp((-x**2)/2)

---

<!-- Page 66 -->

x=x+h
     END DO

     WRITE(*,*)'El resultado es',trapecios(V)

     CONTAINS

     !CARGO LOS DATOS DE LA TABLA
     SUBROUTINE CargaDatos(V)
             INTEGER i
             REAL(8) V(n)

                OPEN(UNIT=1,FILE='Puntos.txt',ACCESS='SEQUENTIAL',ACTION='READ')
                DO i=1,n
                         READ(1,'(F6.4)')V(i) !Acordarse de cambiar los f segun el set de datos
                END DO

     END SUBROUTINE CargaDatos

     !Función que calcula la integral numérica por el método de los Trapecios
     REAL(8) FUNCTION trapecios(V)
               REAL(8) V(n)

                trapecios=h*(V(1)+2*SUM(V(2:n-1))+V(n))/2.0

     END FUNCTION trapecios




     END PROGRAM EJ3D




  2. El resultado por un tercio de Simpson es:                            0.682758604455234
     Codigo:
     PROGRAM EJ3D2
     IMPLICIT NONE
     INTEGER,PARAMETER :: N=7 !NUMERO DE PUNTOS [IMPORTANTE: tiene que ser un número IMPAR]
     REAL(8),PARAMETER :: a=-1.,b=1.,h=(b-a)/(N-1) !LIMITES DE INTEGRACION [a,b] Y TAMAÑO DEL INTERVALO
     REAL(8), PARAMETER :: PI = 3.14159265358979323846264338327950288419716939937510
     REAL(8) V(N),x
     INTEGER i

     DO i=1,N
                x=a+(i-1)*h !NO SE TOCA
                v(i)=(1/(2*PI)**(0.5))*exp((-x**2)/2) !FUNCION F(X)
     END DO
     WRITE(*,'(A42,F20.15)')'El resultado por un tercio de Simpson es: ',Simpson13(V)

     CONTAINS

     !Función que calcula la integral numérica por el método de 1/3 de Simpson
     REAL(8) FUNCTION simpson13(v)
               REAL(8) v(n)

                simpson13 = h*(v(1)+4*SUM(v(2:n-1:2))+2*SUM(v(3:n-2:2))+v(n))/3.0

     END FUNCTION simpson13

     END PROGRAM EJ3D2
  3. 1
  4. La diferencia entre trapecios y 1/3 de Simpson es: −0,004566698

EJERCICIO 2

---

<!-- Page 67 -->

1) programa para graficar
program parcial

implicit none
REAL(8), PARAMETER :: pi = 3.14159265358979
integer n,i
real(4) h,Xf,X0,f

open(unit= 2,file='parcial.txt', status='replace') !abro archivo para grabar valores
write(*,*) 'Valor inicial' !leo el valor inicial
read(*,*) X0
write(*,*) 'Valor final' !leo el valor final
read(*,*) Xf
write(*,*)'Cantidad de valores que se quieren' !leo la cantidad de valores que quiero dentro
del intervalo
read(*,*) n
h=((Xf-X0)/(n-1)) !Es la diferencia entre el valor anterior y el siguiente del intervalo
         do i=1, n        !hago correr el programa hasta que el valor final del intervalo sea
menor o igual al valor inicial
                  if (X0<=Xf) then
                  f= log(X0**2+1)-cos(pi*X0)*exp(X0/2) !funcion usar X0
                  !log((X0**2)+1)-cos(pi*X0)*exp(0.5*(X0**2))
                  !log((X0**2)+1)-cos(pi*X0)
                  write(2,'(F6.3)', advance='no') X0     !escribo en el texto y abajo en la pantalla
el numero X y el valor f(x) correspondiente
                  write(*,'(F6.3)', advance='no') X0
                  write(*,*) f
                  write(2,*) f
                  X0=X0+h           !X0+h representa el siguiente numero a evaluar dentro del
intervalo
                  end if
         end do
close(2) !cierro el programa
CALL SYSTEM ("gnuplot -persist Script.p") !script del grafico
contains
end program

SCRIPT
set autoscale               # Escala los ejes automáticamente
unset log                  # Quita la escala logarítmica (si la hubiera)
unset label                # Quita los títulos anteriores

---

<!-- Page 68 -->

set xtic auto                    # Establece automáticamente las divisiones del eje x
set ytic auto                    # Establece automáticamente las divisiones del eje y
set grid
set title "Funcione F(x)"
set xlabel "x"
set ylabel "y"                                              # Se puede establecer el rango del eje x y
del eje y

                                                                       # Para más información:
Terminal --> GNUPLOT --> Help

plot "parcial.txt" using 1:2 title 'F(x)' with lines,\




2)PROGRAM biseccionparcial2020
IMPLICIT NONE
REAL(8) a,b,error
REAL(8), PARAMETER :: pi = 3.14159265358979
a=0 !EXTREMO IZQUIERDO
b=1 !EXTREMO DERECHO
error=0.000011 !TOLERANCIA DE ERROR, de aca manejo las iteraciones
CALL Biseccion(a,b,error)

CONTAINS

! Metodo de Biseccion
SUBROUTINE Biseccion(a,b,error)
       INTEGER n, i
       REAL(8) a, b, m, error
       WRITE(*,*) 'iter lim izquierdo lim derecho              error   m       f(m)'
       !Calcula la cantidad máxima de iteraciones
       n = FLOOR((log(abs(b-a)/ error))/log( 2.0 ) + 0.5)
       !Inicializa el contador de iteraciones
       i=0
       DO i = 1, n
                 m = (a+b)/2.0
                 WRITE(*, '(I5, 5F15.10)') i, a, b, b-a, m, f(m)

---

<!-- Page 69 -->

!Calcula el punto medio del sub-intervalo



              !Determina el sub-intervalo que contiene a la raíz
              IF (f(a)*f(m) < 0 ) THEN
                        b=m
              ELSE
                        a=m
              END IF
        END DO

END SUBROUTINE Biseccion

! Función no lineal
FUNCTION f( x )
        REAL(8) f, x
        f=log(x**2+1)-cos(pi*x)*exp(x/2)   !MODIFICAR FUNCION SEGUN EJERCICIO

END FUNCTION
END PROGRAM


intervalo (0;1)
resultados: 16 iteraciones
límites: 0.4525146484 0.4525451660
error 0.0000305176
m: 0.4525299072
f(m): -0.0000052478… cumple con la condición |f(x)|<1.10-5

3) PROGRAM parcialnewtonraphson
IMPLICIT NONE
INTEGER,PARAMETER :: maxiter=50 !CANTIDAD MAXIMA DE ITERACIONES
REAL,PARAMETER :: tol=0.000005 !TOLERANCIA
REAL(8), PARAMETER :: pi = 3.14159265358979
REAL(8) x
x=0.2 !VALOR INICIAL
CALL NewtonRaphson(x)

CONTAINS

SUBROUTINE NewtonRaphson(x)
     !Método de Newton-Raphson
     INTEGER iter
     REAL(8) x, error

        error = 2*tol
        iter = 0
        WRITE(*,*) 'iter       x      f(x)'
        DO WHILE ((error >= tol) .AND. (iter <= maxiter))
                 x = x - f(x) / df(x)
                 WRITE(*, '(I5, 2F15.10)') iter, x, f(x)
                 error = abs(f(x))
                 iter = iter + 1
        END DO

---

<!-- Page 70 -->

END SUBROUTINE NewtonRaphson

!FUNCION NO LINEAL
FUNCTION f(x)
       REAL(8) f,x
       f=log(x**2+1)-cos(pi*x)*exp(x/2)

END FUNCTION f

! Función Derivada de f(x)
FUNCTION df(x)
        REAL(8) df, x

      df = -0.5*cos(pi*x)*exp(x/2)+pi*sin(pi*x)*exp(x/2)+(2*x)/(1+x**2)
END FUNCTION df
END PROGRAM


valor inicial: 0.2
iteraciones: 3
raíz x: 0.4525310602
f(x) 0.0000000023.. cumple con |x-x|<1.10-5



EJERCICIO 3




    1) FALSO.
    2) VERDADERO
    3) FALSA. Para poder aplicar el método de Romberg hace falta tener una
       cantidad de datos igual a 2 siendo N un número natural.
    4) VERDADERO
    5) FALSO. Principalmente ya que el error global por trapecios es mayor que el
       de trapecios compuestos, si el enunciado fuese verdadero, esto sería al
       revés. El error global en trapecios compuestos es en realidad la suma de los
       errores locales de los trapecios que lo componen. A su vez, el error global
       de trapecios es del orden de h, mientras que en trapecios compuestos de h,
       por lo que el error por trapecios compuestos es menor que el de trapecios.

CUESTIONARIO 6. 2020. Grupo 5
EJERCICIO 1

---

<!-- Page 72 -->

PREGUNTAS
  1. Explique las distintas condiciones de control que se pueden presentar
     en los problemas que se modelan con la ecuación de Laplace.
        ● Condición de contorno de Neumann:
            Se utilizan cuando se especifican valores de la derivada direccional
            de u(x,y) en la dirección perpendicular al contorno R
        ● Condición de contorno de Dirichlet:
            En los problemas con condiciones de contorno de Dirichlet, se
            conocen los valores en la frontera de u(x,y), es decir, en la frontera de
            la región R. (el valor superior, inferior, derecho e izquierdo).
        ● Condición de contorno de Mixtas:
            En ciertos problemas las condiciones de contorno pueden ser
            diferentes para cada borde.
  2.

---

<!-- Page 73 -->

VERDADEROS Y FALSOS
  1. El primer valor de la solución de una EDDP Hiperbólica se puede
     calcular siempre que la velocidad inicial sea diferente de cero.
  2. La inestabilidad en la resolución de las EDDP Parabólicas por el método
     de las Diferencias Finitas, es debida a que los términos de error de
     dichas diferencias no son del mismo orden.
  3. Un valor de r=1/6 en el método explícito para resolver EDPP permite
     minimizar el error de truncamiento.
  4. Para resolver una EDDP Hiperbólica es necesario calcular un valor
     anterior al instante inicial.

---

<!-- Page 74 -->

CUESTIONARIO 6. 2022. Grupo 4 Lucas
EJERCICIO 1




Correctas:
   ● (C) Una de las condiciones de convergencia del método de Newton indica
      que debe existir unicidad de la raíz. Precisamente, indica que dentro del
      intervalo de trabajo [a,b], la derivada de f(x) debe ser diferente de cero.
   ● (A) El método de Punto Fijo consiste en llevar a una función f(x) = 0 a la
      forma x = g(x), despejando una de las x de la ecuación, para aplicar el
      siguiente esquema iterativo.
   ● (e) Se debe asegurar que la tangente a la curva en el extremo del intervalo
      [a,b] en el cual f'(x) sea mínima, intersecte al eje x dentro del intervalo [a,b]

---

<!-- Page 75 -->

EJERCICIO 2




Correctas:
   ● (a) Punto fijo sistemático y Newton son similares pero Newton adapta el
      valor de la derivada en cada iteración
   ● ( c) Biseccion es un método simple con menos problemas de convergencia
      que Newton.

---

<!-- Page 76 -->

EJERCICIO 3




Correctas:

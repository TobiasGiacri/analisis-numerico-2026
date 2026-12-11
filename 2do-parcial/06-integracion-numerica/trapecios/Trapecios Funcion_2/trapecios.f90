!################# MODIFICAR DEL PROGRAMA #################
!Método de Trapecios Compuestos
!Si subdividimos el intervalo [a, b] en sub-intervalos, equiespaciados o no, la integral aproximada, 
!será igual a la suma de las áreas de los trapecios correspondientes a cada uno de los sub-intervalos.

!si extendemos esta expresión para calcular la integral aproximada dentro del intervalo [a, b] y
!considerando n puntos equiespaciados, tenemos: 

!((La integral de f(x)dx de a hasta b))=h\2*(y0+2y1+2y2+...+2y(n-1)+yn)
!Error Global= (h**2\12)*(a-b)*f''(e)

!A mayor cantidad de trapecios, mejor estimacion pero mayor propagacion de errores por cantidad de calculos.

PROGRAM Trapecio_para_funciones

  IMPLICIT NONE

integer n
real(8) integral,h,a,b,x


write(*,*) 'ingrese funcion en el programa'
write(*,*) 'ingrese limites de integracion, A y B'
read(*,*) a,b
write(*,*) 'cantidad de trapecios, subintervalos,etc'
read(*,*) n

h=(b-a)/n


n=n+1

integral=0
x=a
do while (x<=b-h)
    integral=integral+area_intervalo(h,x)
    x=x+h
end do


write(*,*) 'La integral vale,',integral
read(*,*)


CONTAINS

function f(x)
real(8) f,x

!f=(sin(x))**(2)*cos(x)
f=(2.718281828**(x/10.)) * ((cos(x)/10.)  - sin(x))

end function f

function area_intervalo(h,x)

real(8) area_intervalo,h,x

area_intervalo=(h/2.) * (f(x+h) + f(x))

end function area_intervalo

END PROGRAM




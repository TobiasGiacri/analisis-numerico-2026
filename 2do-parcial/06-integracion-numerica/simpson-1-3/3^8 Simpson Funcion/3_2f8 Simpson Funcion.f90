!################### MODIFICAR DEL PROGRAMA ####################

!Se subdivide el intervalo [a;b] en un numero multiplo de 3 de subintervalos.
!Es un metodo restrictivo que no permite utilizar cualquier cantidad de puntos.
!Luego se suman las areas encontradas en cada subintervalo y se obtiene:

!((La integral de f(x)dx de x0 hasta x3))=(3h\8)*(yo+3y1+3y2+2y3+3y4+3y5+...+2y(n-2)+3y(n-1)+yn)

!Error global=-( (b-a)/80 )*(h^4)*f'''''(e) 


PROGRAM nombreProg

  IMPLICIT NONE

integer n
real(8) integral,h,a,b,x


write(*,*) 'ingrese funcion en el programa'
write(*,*) 'ingrese limites de integracion, A y B'
read(*,*) a,b
write(*,*) 'cantidad de subintervalos - MULTIPLO DE 3  -'
read(*,*) n

h=(b-a)/n


integral=0
x=a
do while (x<=b-2*h)
    write(*,*)'area del intervalo (',x,',',x+3*h,') = ', area_intervalo(h,x)
    integral = integral + area_intervalo(h,x)
    x= x + 3*h
end do


write(*,*) 'La integral vale,',integral


CONTAINS

function f(x)
real(8) f,x
f=x+4
!f=-19.44+90.99*x+3.91*x**2-26.6*x**2-26.6*x**3+10.33*x**4-1.86*x**5+0.18*x**6-0.01*x**7+0.00029*x**8-0.00000*x**9

end function f

function area_intervalo(h,x)

real(8) area_intervalo,h,x

area_intervalo=(3*h/8.) * (f(x) + 3*f(x+h) + 3*f(x+2*h) + f(x+3*h))

end function area_intervalo

END PROGRAM




!################### MODIFICAR DEL PROGRAMA #####################
!Método de 1/3 de Simpson Compuesto
!Se subdivide el intervalo (a,b) en un numero imoar de puntos equiespaciados (subintervalos multiplos de 3)
!y se aplica la regla de 1/3 de Simpson cada 3 puntos en forma repetida.

!Luego se suman las areas encontradas, obtenemos : 

!((La integral de f(x)dx de a hasta b))=h\3*(y0+4y1+2y2+4y3+...+2y(n-2)+4y(n-1)+yn)

!Error global= -( (b-a)/180 )*(h^4)*f''''(e) 

!  ENTRADA ==>> ++FUNCION ANALITICA en FUNCTION FUNCION
!               ++INTERVALO DE INTEGRACION POR PANTALLA, CORROBORAR
!                  QUE COINCIDAN CON LOS ULTIMOS VALORES DE LOS INTERVALOS
!                   INTERMEDIOS  QUE SE MUESTRAN POR PANTALLA
!               ++ NUMERO PAR DE SUBINTERVALOS
!                ++ CANTIDAD DE SUBINTERVALOS PARA CALCULAR INTEGRAL      
!
!   SALIDA ==>>  -- INTEGRAL POR PANTALLA, 
!                  -- INTEGRAL PARA CADA SUBINTERVALO
PROGRAM nombreProg

  IMPLICIT NONE

integer n
real(8) integral,h,a,b,x


write(*,*) 'ingrese funcion en el programa'
write(*,*) 'ingrese limites de integracion, A y B'
read(*,*) a,b
write(*,*) 'cantidad de trapecios, subintervalos,etc - NUMERO PAR -'
read(*,*) n

h=(b-a)/n

integral=0.0
x=a

do while (x /= (b))
     write(*,*)'area subintervalo(',x,',',x+2*h,')= ',area_intervalo(h,x)
      integral=integral+area_intervalo(h,x)
      x= x + 2.0*h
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

area_intervalo=(h/3.0) * (f(x) + (4.0*f(x+h)) + f(x+2.0*h))

end function area_intervalo

END PROGRAM


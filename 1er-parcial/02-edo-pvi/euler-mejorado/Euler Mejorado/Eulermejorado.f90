PROGRAM eulermejorado

IMPLICIT NONE
INTEGER, PARAMETER:: n=3  !! dimensión del vector (arranca en 0)
REAL :: h,tol, xf
REAL v(0:n), vprima(0:n)

h=0.25      !! paso en x
v(0)=0.0    !! condiciones iniciales en x
v(1)=1.0    !! condiciones iniciales en y
v(2)=0.0
v(3)=0.0
!~ v(4)=0.0


tol=0.0001  !! tolerancia

xf=10.      !! paso final en x

OPEN (unit=2, file='datos.dat', status='Replace')

DO WHILE (v(0)<xf)
    vprima=vp(v)
    WRITE(2,*) v,h
    WRITE(*,*) v,h
    CALL Cambiodepaso(v,h,tol)
    v=EMEJORADO(v,h)
END DO

CLOSE (2)
  
CALL SYSTEM ("gnuplot -persist. 'grafico.p'")

CONTAINS
 
FUNCTION vp(v)
    Real :: v(0:n), vp(0:n) 
    Real(8), parameter:: k1=1.5, k2=1.0

vp(0)=1.
vp(1)=-v(1)*k1
vp(2)=v(1)*k1-k2*v(2)
vp(3)=-k2*v(2)
      
END FUNCTION

FUNCTION vaprox(v,h)
      Real :: v(0:n), vaprox(0:n) 
      Real h
      vaprox=v+h/2*(vp(v))
END FUNCTION
    
FUNCTION EMEJORADO(v,h)
      Real :: v(0:n), EMEJORADO(0:n) 
      Real h
      EMEJORADO=v+h*(vp(vaprox(v,h)))
END FUNCTION  
  
   
SUBROUTINE Cambiodepaso(V,h,tol)
       Real :: v(0:n)
       Real :: v1(0:n), v2(0:n)
       Logical validator
       Real h,tol
       validator= .true.   
       Do while (validator)     
         v1=EMEJORADO(v,h)
         v2=EMEJORADO(v,h/2.0)
         v2=EMEJORADO(v2,h/2.0)
         Write (2,*) maxval(abs(V1-V2))  
         If ((maxval(abs(v1-v2)))>tol) then    
           h=h/2.0   
         else     
           validator=.false.   
         end If   
       end Do  
       !Write (2,*) 'h=', h
    end Subroutine
    
end Program


!k1 , k2 , k3 , k4 son vectores 
!k1 , k2 promedio ponderado de dos estimaciones deltaY
!k1 y k2 estimaciones a las derivadas del desarrollo de taylor cuando x avanza en h
!usan como aproximavion a k1 a euler simple,las otras estimaciones son tomadas con x avanzando alfa veces h, e y avanzando beta veces k1

! yn+1=yn +h.f(xn + h/2 , yn+1/2*)
!yn+1/2*= yn +h/2.y'n                       y'n=f(xn, yn)


!rk de 2do orden
!yn+1= yn +Ak1 +Bk2

!k1=h.y'n
!k2= h.f(xn + alfa.h , yn + beta.k1)

!A=0
!B=1
!alfa=beta=1/2

!derivada evaluada a la mitad del camino, en el pinto medio del intervalo
!grafica. derivada en el pnt inicial y en el pnto medio, luego un promedio de ambas desde el pnto medio

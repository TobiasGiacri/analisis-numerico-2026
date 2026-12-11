Program emypaso
implicit none

real :: h,tol
real v(0:3), vprima(0:3) !vector que modifica euler

h=0.25 !paso de la funcion en x
v(0)=0. !condiciones iniciales en x
v(1)=1.0
v(2)=0. !condiciones iniciales en yv(2)=0
v(3)=0.
tol=0.00001



Open(unit=2, file='datos.dat', status='Replace')   
  Do while (v(0)<10)
    vprima=vp(v)
    write(2,*) v,h
    write(*,*) v,h
    call Cambiodepaso(v,h,tol)   

    v=EM(v,h)       !Cambiar por la funciòn segùn el mètodo a utilizar
    
  end Do
  Close(2)
  
CALL SYSTEM ("gnuplot -persist. 'grafico.p'")

  Contains
 
    Function vp(v)
     Real :: v(0:3), vp(0:3)
     Real(8), parameter:: k11=1.5, k22=1.0

vp(0)=1.
vp(1)=-v(1)*k11
vp(2)=v(1)*k11-k22*v(2)
vp(3)=-k22*v(2)


end function

Function vaprox(v,h)
      Real :: v(0:3), vaprox(0:3)
      Real h
      vaprox=v+h*vp(v)
    end Function
    
Function EM(v,h)
      Real :: v(0:3), EM(0:3)
      Real h
      EM=v+h*(vp(v)+vp(vaprox(v,h)))/2.0
end function  
  
   
Subroutine Cambiodepaso(V,h,tol)  !Cambiar por la funciòn segùn el mètodo a utilizar
       Real :: v(0:3)
       Real ::v1(0:3), v2(0:3)
       Logical validator
       Real h,tol
       validator= .true.   
       Do while (validator)     
         v1=EM(v,h)         !Cambiar por la funciòn segùn el mètodo a utilizar   
         v2=EM(v,h/2.0)     !Cambiar por la funciòn segùn el mètodo a utilizar   
         v2=EM(v2,h/2.0)    !Cambiar por la funciòn segùn el mètodo a utilizar
          
         !Write (2,*) maxval(abs(V1-V2)) 
         
         If ((maxval(abs(v1-v2)))>tol) then    
           h=h/2.0   
         else     
           validator=.false.   
         end If   
       end Do  
       Write (2,*) 'h=', h
              
    End Subroutine
    
End Program

!~ !k1 , k2 , k3 , k4 son vectores 
!~ !k1 , k2 promedio ponderado de dos estimaciones deltaY
!~ !k1 y k2 estimaciones a las derivadas del desarrollo de taylor cuando x avanza en h
!~ !usan como aproximavion a k1 a euler simple,las otras estimaciones son tomadas con x avanzando alfa veces h, e y avanzando beta veces k1


!~ !yn+1*= yn +h.y'n
!~ ! yn+1=yn +h.(y'n+y'n+1)/2

!~ !rk de 2do orden
!~ !yn+1= yn +Ak1 +Bk2

!~ !k1=h.y'n             y'n= f(xn, yn)
!~ !k2= h.f(xn + alfa.h , yn + beta.k1)

!~ !A=B=1/2
!~ !alfa=beta=1

!~ ! eg=O(h**2)
!~ !el=o(h**3)


!~ !compromiso entre exactitud y poder de computo el cual trae aparejado errores en la acumplacion 

!~ ! yn+1=yn + h.yn' + yn''.h**2 /2! + yn'''(E).h**3 /3!
!~ ! sustituimos la derivada segunda por su aproximacion en diferencias yn''=(yn+1' - yn')/h

!~ !predice un valor para yn+1 con euler simple. Luego usa este valor para computar yn+1' generando una estimacion mejor para yn+1

!~ !se utiliza un promedio de las pendientes que pásan por ambos extremos del intervalo ṕara determinar el incremento de la funcoin 

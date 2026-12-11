module funcion
  implicit none 
  contains
     
    FUNCTION fun(x)
         real(8) A,B,fun,x   
           A=0.1
           B=2.0
           fun=A*x+B
   end FUNCTION fun     
     
end module

PROGRAM EJ
  implicit none
  real, ALLOCATABLE::M(:,:)
  integer n,i,j
  real acum
  
  write (*,*)'ingrese n'
  read *,n
  allocate (M(n,n))
     DO i=1,n
       do j=1,n
         write (*,*)'ingrese el elemento M(',i,',',j,')'
         read*, M(i,j)
       end do
     end do
  
  write (*,*)'La matriz es estrictamente diagonalmente dominante'
  write(*,*) fun(n,M,acum)   
  deallocate (M) 
  
     
  CONTAINS
    logical FUNCTION fun(n,M,acum)
         integer i,j,n
         real acum 
         real::M(n,n) 
         logical aux
             aux=.true.
           
                 DO i=1,n
                   acum=0
                   DO j=1,n
                      If (i/=j) then
                          acum=acum+abs(M(i,j))
                      END IF    
                   END DO
                   if  (acum>abs(M(i,i))) then
                     aux=.false.
                   end if      
                 END DO
             
             
         fun=aux   
   end FUNCTION fun  
     
END PROGRAM EJ
     

              
                      
               
 
                 
            
            




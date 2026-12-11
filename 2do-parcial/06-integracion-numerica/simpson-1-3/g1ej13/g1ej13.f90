PROGRAM EJ13
   implicit none
  real, ALLOCATABLE::V(:)
  real, ALLOCATABLE::Mat(:,:)
  integer n,m,i,j
  
  write (*,*)'ingrese tamano del vector'
  read *,n
  allocate (V(n))
     DO i=1,n
         write (*,*)'ingrese el elemento V(',i,')'
         read*, V(i)
     end do 
  write(*,*)'La norma de la matriz es: ',normaVec(n,V)
  deallocate (V) 



  write (*,*)'ingrese rango de la matriz'
  read *,m
  allocate (Mat(m,m))
     DO i=1,m
       do j=1,m
         write (*,*)'ingrese el elemento Mat(',i,',',j,')'
         read*, Mat(i,j)
       end do
     end do  
  write (*,*)'La norma de la matriz es: ',normaMat(n,Mat) 
  deallocate (Mat) 







  CONTAINS
    real FUNCTION normaVec(n,V)
        integer n
        real::V(n)
        normaVec = Maxval(abs(V))
   end FUNCTION normaVec 
  
  
    real FUNCTION normaMat(m,Mat)
         integer m,i
         real::Mat(m,m)   
         real::v2(m)   
            do i=1,m
               v2(i)=sum(abs(Mat))
            end do  
         normaMat=maxval(v2)
   end FUNCTION normaMat  

END PROGRAM EJ13

program norma_M
  
  implicit none
  
  real A(100),nM
  integer n,i
  nM=0
  write (*,*)'ingrese la cant de espacios del vector'
  read *, n
  
    DO i=1,n,1
     write (*,*)'indique el elemento ',i
     read *, A(i)
     if (abs(A(i))>nM) then
      nM=A(i)
     end if 
    END DO
    
  write (*,*)'la norma M del vector es: ',nM
end program norma_M  

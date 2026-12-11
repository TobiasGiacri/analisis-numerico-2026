program normaMM
 
 implicit none
 
  integer n,i,j
  real acum,maxM
  real M(100,100)
  
  write (*,*) 'ingrese la dimension de la matriz cuadrada'
  read *,n
  do i=1,n,1
    do j=1,n,1
      write (*,*) 'ingrese el elemento ',i,',',j
      read *,M(i,j)
    end do
  end do
  
  maxM=0
  do i=1,n,1 
    acum=0
     do j=1,n,1
      acum=acum+abs(M(i,j))
     end do
    if (acum>maxM) then
      maxM=acum
    end if  
  end do
  
  write (*,*) 'la norma M de la matriz es: ',maxM
  
end program       

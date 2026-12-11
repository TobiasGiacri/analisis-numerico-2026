program normaMM
  integer n,i,j
  real A(100,100)
  write (*,*) 'ingrese el orden de la matriz cuadrada'
  read *,n
  do i,n,1
     do j,n,1
        write (*,*)'ingrese el valor del espacio ',i',',j
        read *,A(i,j)
     end do
  end do
  
  
  
  
end program normaMM   

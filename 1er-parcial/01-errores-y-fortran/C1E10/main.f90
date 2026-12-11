Program ej10hilbert
integer,parameter:: n=4
integer mat(n,n),i,j

open(2,file='hilbert.dat',status='replace')
do i=1,n
  do j=1,n
    mat(i,j)=(i+j-1)
    write(2,'(A,i1,A)',advance='no')'1/',mat(i,j),'   '
  end do
  write(2,*) !esto es el salto de linea
end do
close(2,status='keep') 
end program    

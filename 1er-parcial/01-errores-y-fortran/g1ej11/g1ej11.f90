program hilbert2
  implicit none
    integer n,i,j
    real(8),ALLOCATABLE::M(:,:)
    
  write (*,*)'ingrese el orden de la matriz' 
  read *, n
  ALLOCATE(M(n,n))
  CALL valores(n,M)
  
 write (*,*)'La matriz resultante es: '
  do j=1,n
    do i=1,n
      write (*,'(F8.4,X)',ADVANCE='NO') M(i,j)
    end do
    write (*,*)
  end do  
  DEALLOCATE(M)   
  
  
  CONTAINS
  subroutine valores(n,M)
   integer i,j,n
   real(8)::M(n,n)
       DO j=1,n
         DO i=1,n
           M(i,j)=1.0/(i+j-1)
         END DO
       END DO    
  end subroutine valores
 
end program hilbert2


  

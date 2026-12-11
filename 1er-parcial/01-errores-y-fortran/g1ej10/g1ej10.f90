program hilbert
  implicit none
  
  integer n,i,j
  real,dimension (100,100):: M
  
  open(UNIT=2,FILE='hilbert.dat',STATUS='REPLACE')
    write (*,'(A37)',advance='no')'ingrese orden de la matriz cuadrada: '
    read*,n
    do j=1,n,1
      do i=1,n,1
        M(i,j)=1.0/(i+j-1)
        write (2,'(F10.4)',advance='no')M(i,j)  
      end do     
      write (2,*)
    end do
    
    write(*,*)'la matriz resultante es: '
    do j=1,n,1
      do i=1,n,1
        write (*,'(F10.4$)')M(i,j)
      end do     
      write(*,*)  
    end do  
  

  close(2,status='keep')
end program hilbert  

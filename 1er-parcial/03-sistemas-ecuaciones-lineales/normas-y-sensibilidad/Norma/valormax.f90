Program maxvalor
implicit none
integer,parameter :: n=3
integer v(n), mat(n,n)
  v(1)=1; v(2)=-5; v(3)=4;
  write(*,'(A,i2)')'La norma del vector v es: ',maxval(abs(v))
  mat(1,1)=1;mat(1,2)=2;mat(1,3)=2;
  mat(2,1)=1;mat(2,2)=-6;mat(2,3)=3;
  mat(3,1)=5;mat(3,2)=-2;mat(3,3)=1;  
  write(*,*)'La norma de la matriz es: ',normamat(mat)
contains
function normamat(mat)
  integer mat(n,n),normamat,i,j,v(n)
  normamat=0
  do i=1,n
    do j=1,n
      v(j)=abs(mat(i,j))
    end do
    if (sum(v)>normamat) then
      normamat=(abs(sum(v)))
    end if  
  end do
end function  
end program

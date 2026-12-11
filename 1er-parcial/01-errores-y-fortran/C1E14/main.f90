Program catquinc
  integer,parameter:: n=3
  integer op,mat(n,n),v(n)
  write(*,*)'Elegir'
  read(*,*)op
do while  (op/=0)
  select case (op)
  case (1)
    call ingmat(mat,n)
  case (2)
    call imprimirmat(mat)
  case (3)
    call grabarmat(mat)
  case (4)
    call ingresavector(v)
  case (5)
    call imprimevec(v)
  case (6)
    call grabavec(v)      
  end select
  write(*,*)'Elegir'
  read(*,*)op
end do

contains

subroutine ingmat(mat,n)
  integer mat(n,n),i,j
  do i=1,n
    do j=1,n
      read(*,*)mat(i,j)
    end do
  end do
end subroutine  
subroutine imprimirmat(mat)
  integer i,j,mat(n,n)
  do i=1,n
    do j=1,n
      write(*,'(i2)',advance='no')mat(i,j)
    end do
    write(*,*)
  end do
end subroutine
subroutine grabarmat(mat)
  integer mat(n,n) ,i,j 
  open(UNIT=2,FILE='matriz.dat',STATUS='replace')
  do i=1,n
    do j=1,n
      write(2,'(i2)',advance='no')mat(i,j)
    end do
    write(2,*)
  end do
  close(2)
end subroutine
subroutine ingresavector(v)
  integer v(n),i
  do i=1,n
    read(*,*)v(i)
  end do
end subroutine
subroutine imprimevec(v)
  integer v(n),i
  do i=1,n
    write(*,'(i2)',advance='no')v(i)
  end do
  write(*,*)
end subroutine
subroutine grabavec(v)
  integer v(n),i
  open (2,file='vector.dat',status='replace')
  do i=1,n
    write(2,'(i2)',advance='no')v(i)
  end do
  write(*,*)
  close(2)
end subroutine  
end program         

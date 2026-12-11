Program Fibonazi
integer n,i,a1,a2,a3
  write(*,*)'Ingrese n'
  read(*,*) n
  a1=0
  a2=1
  if (n==1) then
      write(*,*)a1
  else
    write(*,*)a1
    write(*,*)a2
    do i=3,n
       a3=a1+a2
       a1=a2
       a2=a3
       write(*,*)a3
    end do
  end if   
end program  
  

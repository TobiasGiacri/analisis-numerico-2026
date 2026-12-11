Program FORN
  integer, parameter:: n=4
  integer mat(n,n)
  
  mat(1,1)=-4; mat(1,2)=0; mat(1,3)=2; mat(1,4)=1
  mat(2,1)=1; mat(2,2)=4; mat(2,3)=0; mat(2,4)=2
  mat(3,1)=1; mat(3,2)=1; mat(3,3)=4; mat(3,4)=1
  mat(4,1)=-2; mat(4,2)=1; mat(4,3)=1; mat(4,4)=6
  
  if (diagon(mat)) then
    write(*,*)'Es diagonalmente dominante'
  else
    write(*,*)'No lo es'
  end if    
contains
function diagon(mat)
  integer mat(n,n),i,j
  logical diagon
  i=1
  diagon=.true.
  do while ((i<=n) .and. (diagon .eqv. .true.))
    j=1
    suma=0
    do while ((j<=n) .and. (diagon .eqv. .true.))
      if (j==i) then
        j=j+1
      else
        suma=suma+abs(mat(i,j))
        j=j+1
      end if
    end do
    diagon=(suma<abs(mat(i,i)))
    i=i+1     
  end do
end function
end program

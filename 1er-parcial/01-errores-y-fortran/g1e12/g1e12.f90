program g1e12
    implicit none
    integer n
    real, allocatable :: mat(:,:)
    write(*,*)'ingrese la dimension de la matriz'
    read(*,*)n
    allocate(mat(n,n))
    call matriz(n,mat)
    if(ddom(n,mat) .eq. 1)then
        write(*,*)'true'
    else
        write(*,*)'false'
    end if
contains
    integer function ddom(n,mat)
        implicit none
        integer i,n,j,cont
        real suma,mat(n,n)
        cont = 0
        do i=1,n,1
            suma=0.0
            do j=1,n,1
                if(i.ne.j)then
                   suma = suma + abs(mat(i,j))
                end if
                if((j.eq.n).and.(suma.lt.abs(mat(i,i)))) then
                    cont = cont+1
                end if
            end do
        end do
        if (cont.eq.n)then
            ddom = 1
        else
            ddom = 0
        end if
    end function
end program 

subroutine matriz(n,mat)
    real mat(n,n)
    integer i,j
    do i=1,n,1
        do j=1,n,1
            if(i.eq.j)then 
                mat(i,j)=5
            else
                mat(i,j)=1
            end if
        end do
    end do
end subroutine 

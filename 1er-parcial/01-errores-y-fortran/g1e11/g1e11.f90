program g1e11
    integer n
    real, allocatable :: H(:,:)
    write(*,*)'escriba la dimension'
    read(*,*)n
    allocate(H(n,n)) 
    call calculahilbert(n,H)
    write(*,*)H
end

subroutine calculahilbert(n,H)
    real H(n,n),comp
    integer i,j
    do i=1,n,1
        do j=1,n,1
            comp=1.0/(i+j-1)
            H(i,j)=comp
        end do
    end do
end subroutine

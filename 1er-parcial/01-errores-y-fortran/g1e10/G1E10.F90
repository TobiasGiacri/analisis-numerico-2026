program g1e10
    implicit none
    integer n,i,j
    real comp
    write(*,*)'Ingrese dimension'
    read(*,*)n
    open(UNIT=1, FILE = 'Hilbert.dat', STATUS ='REPLACE')
    do i=1,n,1
        do j=1,n,1
            comp = 1.0/(i+j-1)
            write(1,'(F10.3)')comp
        end do
    end do   
    close(unit = 1, status = 'keep')
end


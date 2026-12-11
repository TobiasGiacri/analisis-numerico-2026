program g1e16
	
	call system('wgnuplot')
	
end program

subroutine fibonacci
	IMPLICIT NONE
    INTEGER a,b,c,n,i
    a=0
    b=1
    write(*,*)'ingrese n'
    read(*,*)n
    write(*,*)a
    write(*,*)b
    DO i=1,n,1
        c=a+b
        write(*,*)c
        a=b
        b=c
    END DO
end subroutine fibonacci

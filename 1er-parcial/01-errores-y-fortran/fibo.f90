PROGRAM fibonacci

    INTEGER a,b,n,i,aux


    WRITE(*,'(A30)',ADVANCE='NO')"ingrese un número entero:"
    READ(*,*) n
    a=0 
    b=1
    DO i=1,n
        WRITE(*,*)a     
        aux=a
        a=b
        b=b+aux
     END DO
END PROGRAM   

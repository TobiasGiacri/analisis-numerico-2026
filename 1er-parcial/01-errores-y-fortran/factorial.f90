PROGRAM factorial

    INTEGER n,acum,fact,i

    WRITE(*,*) "Ingrese numero: "
    READ(*,*) n
    acum=1
    IF (n==0) THEN
        fact=1
    ELSE
        DO i=1,n
            acum=acum*i
        END DO
        fact=acum
    END IF
    WRITE(*,'(A30)',ADVANCE='NO'), "El factorial de "
    WRITE(*,*) n
    WRITE(*,'(A30)',ADVANCE='NO'), " es: "
    WRITE(*,*) fact
END PROGRAM

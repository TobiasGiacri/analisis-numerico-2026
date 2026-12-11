PROGRAM normav
    INTEGER n, i
    REAL(8), ALLOCATABLE :: A(:),max
    WRITE(*,*) "iNGRESE CANTIDAD DE COMP: "
    READ(*,*),n
    ALLOCATE(A(n))
    max=0
    DO i=1, n
        WRITE(*,*) "COMP. ", i
        READ(*,*) A(i)
        IF(A(i)<0) THEN
            IF (-A(i)>max) THEN
                max=-A(i)
            END IF
        ELSE
            IF (A(i)>max) THEN
                max=A(i)
            END IF
        END IF
    END DO
    WRITE(*,*) max
    END PROGRAM

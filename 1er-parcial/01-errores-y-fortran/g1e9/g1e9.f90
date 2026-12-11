PROGRAM G1E9
IMPLICIT NONE 
    INTEGER a
    REAL(8) x
    OPEN(UNIT = 2,FILE='Datos', ACTION = 'WRITE', STATUS = 'REPLACE')
    a=120
    x=1.0
    WRITE(2,'(I3)',ADVANCE = 'YES')a
    WRITE(2,'(F8.3)',ADVANCE = 'YES')x
    WRITE(2,'(F10.5)',ADVANCE = 'YES')sin(x)
    WRITE(2,'(F10.5)',ADVANCE = 'YES')cos(x)
    WRITE(2,'(F10.5)',ADVANCE = 'YES')tan(x)
    CLOSE(2)
    write(*,*)'LLEGO'
END

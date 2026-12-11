PROGRAM normam
REAL(8), ALLOCATABLE::A(:,:),max,sum
INTEGER i,j,x,b

WRITE(*,*)"INGRESE CANT. DE FILAS:"
READ(*,*) i
WRITE(*,*)"INGREE CANT. DE COLUMNAS:"
READ(*,*) j
ALLOCATE(A(i,j))
 max=0
 DO x=1,i
  sum=0
  DO b=1,j
    WRITE(*,*) "COMPONENTE: ",x,b 
    READ(*,*) A(x,b)
    IF (A(x,b)<0) THEN
     sum= sum-A(x,b)
     ELSE
     sum=sum+A(x,b)
    END IF
  END DO
  IF (sum>max) THEN
   max=sum
  END IF
 END DO
 DEALLOCATE(A)
 WRITE(*,*)"LA NORMA DE LA MATRIZ ES: ", max
END PROGRAM
 

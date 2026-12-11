PROGRAM raices
    IMPLICIT NONE
    REAL :: a, b, c, discriminante, x1, x2
    
    a = 0
    
    DO WHILE(a == 0)                                 ! Ciclo while para que el valor de a nunca sea 0
      WRITE(*,*)"Ingrese el valor de a"
      READ(*,*)a
    END DO 
    WRITE(*,*)"Ingrese los valores de b y c"
    READ(*,*)b,c
    
    discriminante = b**2 - 4.0*a*c                   ! Calcula el discriminante
    
    IF (discriminante >= 0.0) THEN                   ! Verifica que el descriminante  para obtener soluciones reales
        x1 = (-b + SQRT(discriminante)) / (2.0*a)
        x2 = c / (a*x1)                               !Lo calculamos a partir de la primera raiz para evitar la sustraccion catastrofica
        PRINT *, "Las soluciones son:", x1, "y", x2
    ELSE
        PRINT *, "No hay soluciones reales"
    END IF
    
END PROGRAM raices

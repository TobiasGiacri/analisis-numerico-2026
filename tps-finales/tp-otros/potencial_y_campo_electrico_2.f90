PROGRAM TP_final     

  IMPLICIT NONE

  INTEGER, PARAMETER :: m = 100            ! Numero de puntos en x (columnas)
  INTEGER, PARAMETER :: n = 100            ! Numero de puntos en y (filas)
  REAL(8), DIMENSION(n, m) :: V0, Ex, Ey
  REAL(8) h, tol, P1, P2
  INTEGER opcion, r_int, r_ext, max_iter, L1, L2
  
  h = 0.1               ! El paso entre los puntos
  tol = 0.001           ! El valor de tolerancia aceptada para los calculos
  max_iter = 2000       ! El numero maximo de iteraciones permitidas
   
  WRITE(*,*) 'Seleccione la figura a analizar:'
  WRITE(*,*) '1. Placas paralelas'
  WRITE(*,*) '2. Conducto cilindrico dentro de otro cilindro'
  READ(*,*) opcion
  
  IF(opcion==1)THEN
    WRITE(*,*) 'Ingrese longitud de cada placa.'
    READ(*,*) L1, L2
    WRITE(*,*) 'Ingrese potencial de cada placa.'
    READ(*,*) P1, P2
    CALL matriz_placas(V0,L1,L2,P1,P2)
    CALL laplace_placas(V0, tol, max_iter)
    CALL campo_electrico(h, V0, Ex, Ey)
    CALL graficar(h, V0, Ex, Ey, opcion)
  ELSE
    r_int = 20
    r_ext = 40
    WRITE(*,*) 'Ingrese potencial del cilindro interno:'
    READ(*,*) P1
    WRITE(*,*) 'Ingrese potencial del cilindro externo:'
    READ(*,*) P2
    CALL matriz_cilindro(V0, r_int, r_ext, P1, P2)
    CALL laplace_cilindro(V0, r_int, r_ext, tol, max_iter)
    CALL campo_electrico(h, V0, Ex, Ey)
    CALL graficar(h, V0, Ex, Ey, opcion)
  ENDIF
              
  CONTAINS
  
  !Definición de las placas con L como longitud y P como potencial
  SUBROUTINE matriz_placas(V0, L1, L2, P1, P2)
    REAL(8), DIMENSION(n, m) :: V0
    INTEGER :: j, L1, L2, X1, X2
    REAL(8) :: P1,P2
	
    X1 = INT((m-L1)/2)
    X2 = INT((m-L2)/2)
	
    V0 = 0.0
    DO j = X1, X1+L1        ! Placa izquierda
     V0(25, j) = P1   
    END DO
    DO j = X2, X2+L2        ! Placa derecha
     V0(75, j) = P2    
    END DO
 
  END SUBROUTINE
  
  SUBROUTINE matriz_cilindro(V0, r_int, r_ext, p_int, p_ext)
    REAL(8), DIMENSION(n, m) :: V0
    REAL(8) :: radio, p_int, p_ext
    INTEGER :: i, j, r_int, r_ext
    
    V0 = 0.0
    DO i = 1, n
      DO j = 1, m
        radio = sqrt(REAL(i - n/2)**2 + REAL(j - m/2)**2)
!        PRINT *, radio, r_int, r_ext
        IF (INT(radio) < r_int) THEN
          V0(i, j) = p_int  ! Potencial dentro del cilindro interior
        ELSE IF (INT(radio) < r_ext) THEN
!          PRINT *, radio, p_ext
          V0(i, j) = p_ext  ! Potencial dentro del cilindro exterior
        END IF
      END DO
    END DO
  END SUBROUTINE


  SUBROUTINE laplace_placas(V0,tol,max_iter)
    REAL(8), DIMENSION (n,m) :: V0,Vant
    REAL(8) :: error,tol
    INTEGER i, j, iter, max_iter
  
    iter = 0                                      !Número de iteraciones
    error = 1.0
  
  ! potencial de los nodos 
   DO WHILE ((error > tol) .and. (iter < max_iter))    ! Comienza el ciclo iterativo de Gauss-Seidel
     Vant = V0                                 
     DO i = 2, n-1
       DO j = 2, m-1
         IF ((j < 25).or.(j > 75)) THEN      
            V0(i,j) = (V0(i+1,j) + V0(i-1,j) + V0(i,j-1) + V0(i,j+1)) / 4.0
         ELSE IF ((i /= 25).and.(i /= 75)) THEN
            V0(i,j) = (V0(i+1,j) + V0(i-1,j) + V0(i,j-1) + V0(i,j+1)) / 4.0
         END IF
       END DO
     END DO
     error = maxval(abs(V0 - Vant))              !Calcula error 
     iter = iter + 1
   END DO
     
   WRITE(*,*) 'iteraciones= ', iter
  
  END SUBROUTINE
  
  subroutine laplace_cilindro(V0, Rint1, Rint2, tol, max_iter)
    REAL(8), DIMENSION (n,m) :: V0, Vant
    REAL(8) :: error, tol, radio
    INTEGER i, j, iter, max_iter, Rint1, Rint2

    iter = 0
    error = 1.0

    DO WHILE ((error > tol) .and. (iter < max_iter))
        Vant = V0
        DO i = 2, n-1
            DO j = 2, m-1
                radio = sqrt(REAL(i - n/2)**2 + REAL(j - m/2)**2)
                IF (INT(radio) > Rint1 .AND. INT(radio) < Rint2) THEN
                    V0(i, j) = (V0(i+1, j) + V0(i-1, j) + V0(i, j-1) + V0(i, j+1)) / 4.0
                END IF
            END DO
        END DO
        error = maxval(abs(V0 - Vant))
        iter = iter + 1
    END DO

    WRITE(*,*)
    WRITE(*,'(A13,F5.3)') ' tolerancia= ', tol 
    WRITE(*,'(A14,I3)') ' iteraciones= ', iter
END SUBROUTINE
  
  SUBROUTINE campo_electrico(h,V,Ex,Ey)    
    REAL(8), DIMENSION(n,m) :: V,Ex,Ey
    INTEGER i,j
    REAL(8) h
  
  !Campo eléctrico = derivadas centrales del potencial en el punto anterior y el siguiente
    Ex = 0.0
    Ey = 0.0
    DO i = 2, n-1
      DO j = 2, m-1
        Ex(i, j) = -((V(i+1, j) - V(i-1, j)) / (2.0*h))
        Ey(i, j) = -((V(i, j+1) - V(i, j-1)) / (2.0*h))
      END DO
    END DO
      
  END SUBROUTINE
  
  SUBROUTINE graficar(h,V0,Ex,Ey,opcion)
    REAL(8), DIMENSION(n,m) :: V0,Ex,Ey
    REAL(8) h, x, y
    INTEGER i,j,opcion
    
    y = 0.0
    
    IF (opcion == 1) THEN
      OPEN(10, file='datos_placas.txt')
    ELSE
      OPEN(10, file='datos_cilindro.txt')
    END IF
    
    DO j = 1, n
      x = 0.0
      DO i = 1, m
        WRITE(10, *) x, y, V0(i, j),Ex(i,j),Ey(i,j)
        x = x + h
      END DO
      y = y + h
      WRITE(10, *)
    END DO
    
    CLOSE(10)
    
    IF (opcion == 1) THEN
      CALL SYSTEM ('gnuplot -persist script_placas.txt ')
    ELSE
      CALL SYSTEM ('gnuplot -persist script_cilindro.txt ')
    END IF
   
  END SUBROUTINE

END PROGRAM


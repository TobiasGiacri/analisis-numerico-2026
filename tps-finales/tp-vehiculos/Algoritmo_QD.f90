PROGRAM ALGORITMO_QD
    USE Mod_Polinomios
    USE Mod_QD
    USE Mod_Grafico
    IMPLICIT NONE

    REAL(8), ALLOCATABLE, DIMENSION(:) :: coeficientePolinomio, PAux1, PAux2
    COMPLEX(8), ALLOCATABLE, DIMENSION(:) :: Raices
    REAL(8) tol, c
    REAL(8) :: limite_inferior, limite_superior
    INTEGER :: gradoPolinomio
    INTEGER max_iter, opcion, i
    CHARACTER(LEN=100) :: filename, line
    INTEGER :: ios

    ! Abre el archivo Datos.txt
    filename = 'Datos.txt'
    OPEN(UNIT=10, FILE=filename, STATUS='OLD', ACTION='READ', IOSTAT=ios)
    IF (ios /= 0) THEN
        WRITE(*,*) 'Error al abrir el archivo ', TRIM(filename)
        STOP
    END IF

    ! Lee el grado del polinomio
    READ(10, '(A)') line
    READ(line(4:), '(I1)') gradoPolinomio

    ! Lee los coeficientes del polinomio
    ALLOCATE(coeficientePolinomio(0:gradoPolinomio), PAux1(0:gradoPolinomio), Raices(1:gradoPolinomio), PAux2(0:gradoPolinomio))
    READ(10, '(A)') line
    READ(line(4:), *) (coeficientePolinomio(i), i=0, gradoPolinomio)

    ! Lee tol
    READ(10, '(A)') line
    READ(line(6:), '(F8.4)') tol

    ! Lee max_iter
    READ(10, '(A)') line
    READ(line(10:), '(I3)') max_iter

    CLOSE(10)
 
    PAux1 = coeficientePolinomio
    
    
    WRITE(*,*) 'Algoritmo Q-D'
    WRITE(*,'(A)', ADVANCE='NO') 'P(x) = '
    CALL ImprimePolinomio(coeficientePolinomio, gradoPolinomio)
    WRITE(*,*) 'Desea realizar una transformacion sobre la indeterminada al polinomio? 1=SI,2=NO'
    READ(*,*) opcion

    IF (opcion == 1) THEN
        WRITE(*,*) 'Ingrese el factor c para efectuar la traslacion.'
        READ(*,*) c
        DO WHILE (c == 0.0)
            WRITE(*,*) 'Factor invalido. Ingrese el factor c nuevamente.'
            READ(*,*) c
        END DO
        CALL Translacion_x(PAux1, gradoPolinomio, c)
        PAux2 = PAux1
        WRITE(*,'(A)', ADVANCE='NO') 'Q(x) = '
        CALL ImprimePolinomio(PAux1, gradoPolinomio)
    ELSE
        PAux2 = coeficientePolinomio
    END IF
	
    CALL QD(PAux2, Raices, gradoPolinomio, tol, max_iter)
    
    IF (opcion == 1) THEN
    
		limite_inferior = MINVAL(real(Raices)) -0.5!
		limite_superior = MAXVAL(real(Raices)) + 0.5!
		CALL GraficaPolinomio (PAux2,gradoPolinomio,Raices,limite_inferior,limite_superior)
		CALL Muestra_Raices(PAux2, Raices, gradoPolinomio, tol) 
		
		Raices = Raices + c
    END IF
    
	limite_inferior = MINVAL(real(Raices)) -0.5!
	limite_superior = MAXVAL(real(Raices)) + 0.5!
    CALL GraficaPolinomio (coeficientePolinomio,gradoPolinomio,Raices,limite_inferior,limite_superior)
    CALL Muestra_Raices(coeficientePolinomio, Raices, gradoPolinomio, tol)   
    DEALLOCATE(coeficientePolinomio, PAux1, PAux2, Raices)
END PROGRAM ALGORITMO_QD

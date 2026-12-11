PROGRAM prog_polinomio_diferencias

! Programa
INTEGER, PARAMETER :: n = 6
INTEGER i, k
REAL(8) x(n), f(n), ascendente(n), descendente(n), divididas(n)

! Datos
x(1) = 5.1
f(1) = 0.37798
x(2) = 5.2
f(2) = 0.46852
x(3) = 5.3
f(3) = 0.55437
x(4) = 5.4
f(4) = 0.63469
x(5) = 5.5
f(5) = 0.70867
x(6) = 5.6
f(6) = 0.77557

ascendente = f
descendente = f
divididas = f

! Calculo ascendente.
DO i = 1, n - 1
  DO k = n, i + 1, -1
    ascendente(k) = ascendente(k) - ascendente(k - 1)
  END DO
  
  DO k = i + 1, n
    WRITE (*, '(I4 F20.8)'), i, ascendente(k)
  END DO
  
  WRITE (*, *)
END DO

WRITE (*, '("Ascendentes: " F20.8)'), ascendente
WRITE (*, *)

! Calculo descendente.
DO i = 1, n - 1
  DO k = 1, n - i
    descendente(k) = descendente(k + 1) - descendente(k)
  END DO
  
  DO k = 1, n - i
    WRITE (*, '(I4 F20.8)'), i, descendente(k)
  END DO
  
  WRITE (*, *)
END DO

WRITE (*, '("Descendentes (Inverso): " F20.8)'), descendente
WRITE (*, *)

! Calculo divididas.
DO i = 1, n - 1
  DO k = n, i + 1, -1
    divididas(k) = (divididas(k) - divididas(k - 1)) / (x(k) - x(k - i))
  END DO
  
  DO k = i + 1, n
    WRITE (*, '(I4 F20.8)'), i, divididas(k)
  END DO
  
  WRITE (*, *)
END DO

WRITE (*, '("Divididas: " F20.8)'), divididas
WRITE (*, *)

! Escribo polinomio ascendentes.
WRITE (*, '("Siendo S = (x - x0) / h")')
WRITE (*, *)
WRITE (*, '("Ascendentes: P(S) = ")', advance='no')
WRITE (*, '(F8.6)', advance='no'), ascendente(1)
WRITE (*, '(" + s*")', advance='no')
WRITE (*, '("("F8.6")")', advance='no'), ascendente(2)

DO i = 3, n
  WRITE (*, '(" + s*")', advance='no')
  DO k = 1, i - 2
    WRITE (*, '("(s - "I0")*")', advance='no'), k
  END DO
  WRITE (*, '("("(F8.6)")")', advance='no'), ascendente(i)
  WRITE (*, '(" / ("I0")")', advance='no'), fact(i - 1)
END DO

! Escribo polinomio descendentes.
WRITE (*, *)
WRITE (*, *)
WRITE (*, '("Descendentes: P(S) = ")', advance='no')
WRITE (*, '(F8.6)', advance='no'), descendente(n)
WRITE (*, '(" + s*")', advance='no')
WRITE (*, '("("F8.6")")', advance='no'), descendente(n - 1)

DO i = 3, n
  WRITE (*, '(" + s.")', advance='no')
  DO k = 1, i - 2
    WRITE (*, '("(s + "I0")*")', advance='no'), k
  END DO
  WRITE (*, '("("(F8.6)")")', advance='no'), descendente(n - i + 1)
  WRITE (*, '(" / ("I0")")', advance='no'), fact(i - 1)
END DO

! Escribo polinomio divididas.
WRITE (*, *)
WRITE (*, *)
WRITE (*, '("Divididas: P(x) = ")', advance='no')
WRITE (*, '(F8.6)', advance='no'), divididas(1)
DO i = 2, n
  WRITE (*, '(" + ")', advance='no')
  DO k = 1, i - 1
    WRITE (*, '("(x - "F6.4")*")', advance='no'), x(k)
  END DO
  
  WRITE (*, '("("F8.6")")', advance='no'), divididas(i)
END DO


! Subrutinas y funciones
CONTAINS

FUNCTION fact(n)
  INTEGER fact, n, i
  fact = 1
  DO i = 2, n
    fact = fact * i
  END DO
END FUNCTION
  
END PROGRAM

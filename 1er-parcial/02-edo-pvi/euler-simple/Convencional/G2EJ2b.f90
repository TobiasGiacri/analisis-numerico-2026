PROGRAM G2EJ2B

USE MetodosPVI_EDO  !No usa al modulo Derivadas

IMPLICIT NONE

!Declaración de Variables
!INTEGER, PARAMETER :: CantEc = 1

REAL(8), DIMENSION(0:CantEc) :: Vec_i
REAL(8) Ls, h, tol

!Programa Principal
OPEN(UNIT=2, FILE='h=0.01.txt', STATUS='replace')
Vec_i(0) = 0
Vec_i(1) = 5
Ls = 0.09
h = 0.01
tol = 0.005
CALL EulerSimple (Vec_i, CantEc, Ls, h, tol) !La subrutina está implementada en un Módulo aparte
CLOSE(2)
!Voy a hacer el segundo cálculo y luego los plotearé a ambos archivos juntos, para apreciar el error que existe
OPEN(UNIT=2, FILE='h=0.001.txt', STATUS='replace')
Ls = 0.09
h= 0.001
CALL EulerSimple (Vec_i, CantEc, Ls, h, tol) !La subrutina está implementada en un Módulo aparte
CLOSE(2)
CALL SYSTEM ("gnuplot -persist 'Script.p'")

CONTAINS

END PROGRAM


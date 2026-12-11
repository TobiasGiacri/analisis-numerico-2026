!######### MODIFICACIONES EN EL PROGRAMA ########
!	-cant_ec (arranca en cero)
!	-Condiciones inciales en el vector vecx
!	-Escribir la funcion vprima en vecnew
!	-En la funcion ajustedepaso modificar la tolerancia

!######### MODIFICACIONES EN EL SCRIPT #########
!	-Desbloquear la cantidad de variables segun el problema.
!	-Desde plot hasta la anteultima linea, agregar ",\" despues de lines.

Program RUNGEKUTTA4
IMPLICIT NONE
Integer,parameter :: cant_ec=2

OPEN (UNIT=2,FILE='puntos.dat',status='REPLACE') !abre el archivo de puntos

CALL HACERUNGE !aplica el metodo
CLOSE (2, STATUS='KEEP') !cierra el archivo de puntos
call system ("gnuplot -persist. 'GRAFICOS.p'") !llama al gnuplot usando el script


CONTAINS

SUBROUTINE HACERUNGE !aca aplica el metodo
REAL(8) h
REAL(8), DIMENSION (0:cant_ec) :: vecx, k1, k2, k3, k4

h=0.01 !paso en la variable indep   VEC ES V
vecx(0)=0.0 !condiciones iniciales
vecx(1)=0.0
vecx(2)=0.

write(2,*)vecx,h!escribe en archivo

DO while (vecx(0)<=4.)  !ACA PONGO EL X FINAL
 h=ajustapaso(h, vecx) !ajusta el paso de acuerdo a la tolerancia deseada
 k1=h*vecnew(vecx)      !k1, k2,k3 y k4 son distintas estimaciones de la derivada
 k2=h*vecnew(vecx+k1/2.)
 k3=h*vecnew(vecx+k2/2.)
 k4=h*vecnew(vecx+k3)
 vecx=vecx+(k1+2*k2+2*k3+k4)/6. !calcula el siguiente paso
 
 write(2,*)vecx, h !escribe em archivo
 !write(*,*)vecx, h !escribe en pantalla

END DO

END SUBROUTINE


FUNCTION vecnew(vecx) !aca calcula las derivadas
 
REAL(8), DIMENSION (0:cant_ec) :: vecx,vecnew !en la ultima componente de vecnew va la ec dif, en las otras van las anteriores derivadas

 vecnew(0)=1.   !!vecnew es VPRIMA
 vecnew(1)=vecx(2)
 vecnew(2)=(-2963.5+121.7*cos(5*vecx(0))-750.0*vecx(2)-29000.0*vecx(1))/296.35
 
END FUNCTION vecnew


FUNCTION ajustapaso(h, vecx) !aca ajusta el paso. Avanza 2 veces h/2 y 1 vez h, luego calcula la diferencia y compara con una tolerancia
REAL(8) h, tol, ajustapaso 
REAL(8), DIMENSION (0:cant_ec) :: vecx, k1, k2, k3, k4, vec1, vec2

logical ok 
tol=0.0001 !se modifica
ok=.true.
do while (ok)
 k1=h*vecnew(vecx)
 k2=h*vecnew(vecx+k1/2.)
 k3=h*vecnew(vecx+k2/2.)
 k4=h*vecnew(vecx+k3)
 vec1=vecx+(k1+2*k2+2*k3+k4)/6.

 k1=(h/2.)*vecnew(vecx)
 k2=(h/2.)*vecnew(vecx+k1/2.)
 k3=(h/2.)*vecnew(vecx+k2/2.)
 k4=(h/2.)*vecnew(vecx+k3)
 vec2=vecx+(k1+2*k2+2*k3+k4)/6. 


 
 !print*,maxval(abs(vec2-vec1))
 if (maxval(abs(vec2-vec1))>=tol) then !aca compara con la tolerancia
  h=h/2.
  else
  ok=.false.
  end if
end do
ajustapaso=h

END FUNCTION ajustapaso

END PROGRAM

!######################################################################

!Toma los 4 primeros terminos de la serie de Taylor, posee un error 
! local O(h^5) y un error global de O(h^4).

! Es el metodo mas eficiente ya que posee mayor exactitud por unidad de 
! esfuerzo computacional. La exactitud adicional de metodos de orden superior 
! no compensa el esfuerzo computacional involucrado en la misma.

!El metodo de RK esta sujeto a 2 tipos de errores:
! 1) El error de truncamiento: se debe a la discrepancia entre el desarrollo
! de la serie de Taylot y la solucion exacta. 
! 2) El error de instabilidad: Se debe a un efecto acumulado del error 
! local que se obtiene en cada paso h. Este error se va acumulando conforme
! avanzan las iteraciones y nunca decrece. Este fenomeno se puede disminuir 
! utilizando una estrategia para cambiar el paso h.

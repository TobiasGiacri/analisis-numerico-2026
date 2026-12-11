!///////////////////////////////////////////////////////////////////////
!Programa para aproximar funciones por mínimos cuadrados
!Última modificación: 3/7/20

!La subrutina base del código (min_cuad) fue extraida de las diapositivas
!del material de la cátedra, del primer cuatrimestre de 2020.

!INSTRUCCIONES:
!Se puede elegir entre insertar los datos a mano o desde el archivo llamado
!datos.txt . Si elijo la primer opción lo ingresado se guarda en datos.txt
!Si elijo la segunda el programa lo carga directamente.

!Una vez que se hizo el cálculo, la subrutina comparador permite comparar
!las varianzas y errores cuadráticos medios de los polinomios de varios
!grados.
!///////////////////////////////////////////////////////////////////////
program minimoscuadrados
implicit none
REAL(8), ALLOCATABLE :: x(:), y(:)
REAL(8), ALLOCATABLE :: coeficientes(:)
integer n,cant,i,opcion
    
write(*,*)'Elegir una opción'
write(*,*)'1 ---- Ingresar puntos manualmente'
write(*,*)'2 ---- Usar puntos cargados en datos.txt'
          !notar que la opción 1 guarda los puntos en datos.txt, así
          !cuando vuelvo a correr el programa puedo ir directo a la opcion 2
          !o bien, cargo los puntos en datos.txt directamente.
read(*,*) opcion

select case (opcion)
  case(1)
    write(*,*)'Ingresar cantidad de puntos experimentales'
    read(*,*) cant
    allocate (x(cant),y(cant))

    do i=1,cant
       write(0,'(A9,I1,A3,I1,A1)')'ingrese x',i,'e y',i,':'
       read(*,*) x(i),y(i)
    end do   
    
    open(UNIT=1, FILE='datos.txt', STATUS='replace')
       write(1,'(I4)') cant !Por supuesto, acomodar si hay mas de 9999 puntos
       do i=1,cant
           write(1,'(F15.6,F15.6)') x(i),y(i)
       end do     
    close(1)
       
  case(2)
      open(UNIT=1, FILE='datos.txt', ACCESS='sequential', ACTION='read')
       read(1,'(I4)') cant !Por supuesto, acomodar si hay mas de 9999 puntos
       allocate (x(cant),y(cant))
       do i=1,cant
           read(1,'(F15.6,F15.6)') x(i),y(i)
       end do
      close(1)        
end select

write(*,*)'Ingrese grado del polinomio que desea obtener:'
read(*,*) n !GRADO DEL POLINOMIO

!write(*,*)'Ingresar cantidad de puntos experimentales'
!read(*,*) cant
!allocate (x(cant),y(cant))

if (n==(cant-1)) then
    write(*,*)'ATENCION'
    write(*,*)'El grado del polinomio pedido es igual a la cantidad de puntos -1'
    write(*,*)'Se obtendrá un polinomio interpolante'
end if

call min_cuad(x,y,n,coeficientes)
call Escribe_Vector(coeficientes)
!Opcional. Grafica el polinomio obtenido
call Escribe_Puntos(coeficientes,x)
!Opcional. Calcula el ECM y var²
call Estadistica(coeficientes,x,y)
!
!IMPORTANTE
!Opcional. Calcula el valor para varios grados y muestra el resultado
!anda raro con grados grandes, probablemente sea cosa de agrandar el espacio para que entren los coeficientes
call Comparador(x,y,coeficientes)
!///////////////////////////////////////////////////////////////////////
contains
          SUBROUTINE min_cuad(x, y, grado, coef) !SACADA DE LOS POWER
            ! Calculo de coef
            REAL(8) x(:), y(:)
            REAL(8), ALLOCATABLE :: aux(:), diag(:), b(:), ap(:), coef(:)

            INTEGER n, i, j, grado, l, m, c, INFO
            m = SIZE(x)
            n = grado+1
           if (allocated(coef)) then
              deallocate(coef)
           end if 
           ! Calcula la longitud de ap (La matriz A comprimida)
              l = 0
            DO i=1, n
              l=l+i
            ENDDO
            ALLOCATE(aux(m), diag(2*n-1), b(n), coef(n), ap(l))
              diag(1) = m
              aux = 1
            DO i=1, n
              diag(i+1) = DOT_PRODUCT(aux, x)
              b(i) = DOT_PRODUCT(aux,y)
              aux = aux*x
            ENDDO
            DO i=n+1, 2*n-2
              diag(i+1) = DOT_PRODUCT(aux, x)
              aux = aux*x
            ENDDO
            ! Arma la matriz A comprimida
            c=1
            DO i=1, n
              DO j=0, i-1
                ap(c) = diag(j+i)
                c=c+1
              ENDDO
            ENDDO
            CALL DPPSV( 'U', n, 1, ap, b, n, INFO )
            coef = b
            DEALLOCATE(aux, diag, b, ap)
        END SUBROUTINE
!---------------------------------------------------
        subroutine Escribe_Vector(V)
            integer n,i
            real(8), dimension(:) :: V

            n=size(V)
            do i=1, n
                write(*,'(F25.14, A3,I1, A2)', ADVANCE='no') V(i),' x^',(i-1),' +'
            end do
            write(*,*)
        end subroutine Escribe_Vector

!-----------------------------------------------------
        subroutine Escribe_Puntos(V,L) !SUBRUTINA PARA PLOTEAR EL POLINOMIO
            integer n,i,puntos
            real(8), dimension(:) :: V,L
            real(8) valor,fin,inicio,paso,x

            n=size(V)
            !AUTOEXPLICATIVO, CAMBIAR DE SER NECESARIO
            !¿deberia hacer que esto se defina según los puntos dato?
            inicio=L(1)
            fin=L(cant)
            puntos=200
            paso=(fin-inicio)/puntos
            x=inicio
            open(unit=1, file='resultados.dat', status='replace')

           do while (x<(fin+paso)) !le agrego un paso para que agregue el ultimo
            valor=0
            do i=1, n
               valor=valor+V(i)*(x**(i-1))
            end do
            write(1,'(F15.6,F30.5)') x,valor
            x=x+paso

           end do
        close(1)

        call system("gnuplot -persist 'script.p'")   
        end subroutine Escribe_Puntos
!-------------------------------------------------
       subroutine Estadistica(V,x,y)
       integer n,i,j,h
       real(8) aux,aux2,var2,rms,valor
       real(8), dimension(:) :: V,x,y
       n=size(V)
       h=size(x)
       aux=0
       rms=0
       var2=0

           do j=1,h

            valor=0
            do i=1, n
               valor=valor+V(i)*(x(j)**(i-1))
            End do
            aux2=((y(j)-valor)**2)
            aux=aux+aux2
            aux2=0
!            write(*,*) valor,y(j)-valor,(y(j)-valor)**2
           end do           
       !Cálculo de la varianza cuadrada
       var2=(aux)/(h-n-1)

       write(0,'(A27,F15.6)')'La varianza al cuadrado es:',var2 
       !Cálculo del rms
       rms=sqrt(aux/h) 
       write(0,'(A29,F15.6)')'El error cuadratico medio es:',rms
       rms=0                 
       end subroutine Estadistica
!------------------------------------------------------
      subroutine Comparador(x,y,V)

      real(8), dimension(:) :: x,y
      real(8), allocatable :: V(:)
      integer i,j,n
      write(*,*)'ingrese el grado de inicio y de final que desea obtener'
      read(*,*) j,n
      do i=1,n
         write(*,*)'Grado=: ',i
         call min_cuad(x,y,i,V)
         call Estadistica(V,x,y)
      end do   
      end subroutine Comparador
!/////////////////////////////////////////////////////////////////////
end program

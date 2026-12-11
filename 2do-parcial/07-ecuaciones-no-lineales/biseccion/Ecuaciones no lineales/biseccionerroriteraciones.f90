PROGRAM Metododebiseccionerroriteraciones

!! Modificaciones: Grafico, Funcion y error


                             !no es muy rapido, lo que quiero encontrar es la raiz de la funcion 
                             !primero se grafica la funcion, elijo un intervalo que contenga a la raiz 
                             !achico el intervalo hasta encerrar la raiz, 
                             !se toma el centro del intervalo como si fuese la raiz (parto de un ab y llego a a+b/2
                             !evaluo la funcion en esos dos puntos, es facil de programar
                             !si el producto da menor que cero la raiz esta en el intervalo , el intervalo sebe contener una sola raiz,
                             !descarto la parte en la que mo esta la raiz, y empiezo nuevamente.
                             !hay un cierto numero de iteraciones   
                             !error= modulo de la funcion en el punto se esta midiendo en y, o puedo medir el error en x
                             !en x el error es el intervalo dividido 2
                             !el error en x es (b-a)/2**n
                             !poner if si justo la raiz esta en cero
                             !este programa calcula el error segun y
IMPLICIT NONE

REAL a,b,tol,e,x,y   
                             !busco que f(x)=0
                             !cambiar la funcion, numero de raices y tolerancia
                             !todo lo que tenga que ver con el grafico lo modifico desde el script
                             
tol=0.000001 !valor inicial de la tolerancia
e=1000 !valor inicial del error
!el error se debe ir achicando con la iteraciones

!call system ("gnuplot -persist. 'graficos.p'")


!MODIFICAR TODO DESDE EL SCRIPT, LA FUNCION Y LOS RANGES, PARA PODER VER BIEN LA FUNCION

Write(*,*)'Ingrese el valor de a'
Read*,a
Write(*,*)'Ingrese el valor de b'
Read*,b 
x=0.0

!valor inicial desde el que grafico
!modificar funcion en el script, y el intervalo tambien

OPEN (unit=2,file ='datos.dat',status='replace')
y=f(x)

CALL grafica(a,b)
! call biseccion(a,b,tol,e,f)

CLOSE(2)

CONTAINS

FUNCTION f(x)
REAL x,f
  f= sin(x**2) - 2 + cosh(x)
END FUNCTION

SUBROUTINE biseccion(a,b,tol,e,f)

REAL a,b,tol,e,m,f
INTEGER n,i

OPEN (unit=2, file ='raices.dat',status='replace')

n=floor(((log10((b-a)/tol))/(log10(2.0)))+0.5) 
i=0

DO WHILE (i<n) !error mayor a tolerancia
m=(a+b)/2.0
  IF ((f(a)*f(m))<0) THEN  ! si no anda poner f(b)
   e=abs(b-m)    
   b=m
  ELSE
   e=abs(a-m)
   a=m
  END IF
 i=i+1
 WRITE(*,*)'La raiz es:',m
 WRITE(2,*)m,e
 PRINT*

end DO

WRITE(2,*)'la raiz es', m
WRITE(2,*)'el error es', e
WRITE(2,'(A21,f8.5)')'el tamaño del intervalo es:',abs(a-b)
WRITE(2,*)'Iteracion numero' , i 

close (2)

WRITE(*,*)'la raiz es', m
WRITE(*,*)'el error es', e
WRITE(*,'(A21,f8.5)')'el tamaño del intervalo es:',abs(a-b)
WRITE(*,*)'Iteracion numero' , i 

END SUBROUTINE

SUBROUTINE grafica(a,b)
  !Esta subrutina grafica una funcion que se coloca mas abajo.
  REAL :: a,b
  OPEN(UNIT=2,FILE='grafica.p',STATUS='REPLACE')
  
  WRITE(2,*)'set xrange[',a,':',b,' ]'
  WRITE(2,*)'unset log                              # quita la escala logaritmica (si la hubiera)'
  WRITE(2,*)'unset label                            # quita los titulos anteriores'
  WRITE(2,*)'set xtic auto                          # establece automaticamente las divisiones del eje x'
  WRITE(2,*)'set ytic auto                          # establece automaticamente las divisiones del eje y'
  WRITE(2,*)'set grid'
  WRITE(2,*)'set title " Grafico de f(x)=0 para hallar raiz "'
  WRITE(2,*)'set xlabel "x"'
  WRITE(2,*)'set ylabel "y"'
  WRITE(2,'(a)',ADVANCE='NO')'plot '
  !ACÁ AGREGUÉ PARA QUE GRAFIQUE Y=X, LO CANCELO EN CASO  DE NO SER NECESARIO
  WRITE(2,'(a)',ADVANCE='NO')'x'
  WRITE(2,'(a)',ADVANCE='NO')' with lines,\'
  Write(2,'(a)')
  !.......................................................................
  !En el siguiente renglon se escribe la funcion a graficar.
  WRITE(2,'(a)',ADVANCE='NO')'sin(x**2) - 2 + cosh(x)'
  
  !·······································································
  WRITE(2,'(a)',ADVANCE='NO')' with lines'
  CALL SYSTEM ('gnuplot grafica.p')
  
  CLOSE(UNIT=2,STATUS='KEEP')
  END SUBROUTINE grafica

END PROGRAM

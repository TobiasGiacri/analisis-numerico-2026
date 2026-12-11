<!-- Source: apendice_gnuplot.pdf -->

<!-- Page 1 -->

Capítulo 2.   Programación en FORTRAN




PROGRAM t r i D i a g
!   Resuelve   un   sistema   t r i −d i a g o n a l


  IMPLICIT NONE
INTEGER, PARAMETER : : n=3
REAL( 8 ) , DIMENSION( n ) : : lD , dD , uD , x
INTEGER INFO
  CALL ingVec ( lD , " D i a g o n a l I n f e r i o r     ")
  CALL ingVec (dD , " D i a g o n a l P r i n c i p a l " )
  CALL ingVec (uD , " D i a g o n a l S u p e r i o r      ")
  CALL ingVec ( x , " Terminos I n d e p e n d i e n t e s " )
  CALL DGTSV( n , 1 , lD , dD , uD , x , n , INFO )
  PRINT ∗ , "La s o l u c i o n e s : " , x
  CONTAINS
SUBROUTINE ingVec ( vec , t i t l e )
!   Ingresa    vector
REAL( 8 ) vec ( : )
INTEGER i , n
CHARACTER∗ 22 t i t l e
  CALL SYSTEM( " c l e a r " )
  PRINT ∗ , " I n g r e s e " , t i t l e
   n=SIZE ( vec )
  DO i =1, n
     WRITE( ∗ , ' ( A10 , I2 , A4) ' , ADVANCE= 'NO ' ) " Elemento ( " , i , " ) : "
     READ ( ∗ , ∗ ) vec ( i )
  ENDDO
END SUBROUTINE
ENDPROGRAM


2.15. Grácos con Gnuplot
    Frecuentemente en el Análisis Numérico es necesario gracar funciones
o conjuntos de datos con la nalidad de elegir el método de resolución más
adecuado o el intervalo de aplicación del mismo. Gnuplot, es un programa es-
pecializado en visualización de datos cientícos en 2D y 3D, multiplataforma,
cuya copia, distribución, ejecución y/o modicación es totalmente gratuita y
legal.

2.15.1.          Utilización en modo Interactivo

    Para invocar al Gnuplot y trabajar en modo interactivo, simplemente
abrimos una terminal y escribimos gnuplot. Una vez dentro del Gnuplot
se podrán ingresar por teclado, los comandos necesarios para gracar.

Cátedra de Análisis Numérico para Ingeniería - Facultad de Ingeniería                  46

---

<!-- Page 3 -->

Capítulo 2.         Programación en FORTRAN




comandos Gnuplot.
gnuplot >   set grid
gnuplot >   set xrange [ 0 : 6 ]
gnuplot >   plot exp(−x ) ∗ sin ( x ) ∗ ∗ 2 . 0 l s 3 with l i n e s p o i n t s
    Gnuplot no sólo graca funciones, sino que también es posible gracar
curvas a partir de puntos almacenados en un archivo de datos. Por ejemplo,
supongamos que tenemos los valores de 200 puntos correspondientes a dos
experimentos, almacenados de la siguiente forma, la primer columna corre-
sponde a la variable independiente, la segunda columna corresponde al valor
de la función 1 y la tercer columna, corresponde a la función 2. A continua-
cion se muestran a modo de ejemplo algunos de esos valores.
  0.000000       0.000000 1.000000
  0.080000       0.079915 0.899387
  0.160000       0.159318 0.764651
  0.240000       0.237703 0.606295
  0.320000       0.314567 0.434485
  0.400000       0.389418 0.258827
  0.480000       0.461779 0.088124
  0.560000       0 . 5 3 1 1 8 6 − 0.069863
  ........       ........ .........

   Para gracar dichos valores podemos escribir el siguiente comando.

plot   " v a l o r e s . dat "   using 1 : 2 title ' f 1 ( x ) = S i n ( x ) ' with l i n e s , \
       " v a l o r e s . dat "   using 1 : 3 title ' f 2 ( x ) = Cos ( 3 ∗ x ) / ( x+1) ' with l i n e s

2.15.2.          Utilización en modo Batch

    La utilización de Gnuplot en modo interactivo es una alternativa para
obtener grácos sencillos rápidamente, sin embargo, si se desea obtener grá-
cos complejos, de gran calidad, es necesario ajustar varios parámetros por
lo que la cantidad de comandos aumenta notablemente. Para no tener que
ingresar todos esos parámetros cada vez que se desea gracar, lo que se suele
hacer es utilizar Gnuplot en modo Batch, y ejecutar varios comandos juntos
almacenándolos en un script. Un script es un archivo de texto que contiene
todos los comandos necesarios para generar un determinado gráco, es decir,
es como un pequeño programa cuyas instrucciones son interpretadas por el
Gnuplot, línea por línea.


    Por ejemplo, supongamos que queremos gracar los puntos almacenados
en el archivo "valores.dat", como ya hicimos en el modo interactivo, pero
ahora queremos mejorar nuestro gráco, agregando información en los ejes,
agregando una grilla, un título al gráco, etc. Para no tener que escribir
reiteradamente tantos comandos, simplemente los grabamos en un script.

Cátedra de Análisis Numérico para Ingeniería - Facultad de Ingeniería                                      48

---

<!-- Page 4 -->

Capítulo 2.          Programación en FORTRAN




Otra ventaja de utilizar scripts es que podemos ejecutar un script Gnuplot
directamente desde nuestro programa FORTRAN.
set autoscale
u n s e t log
u n s e t label
set x t i c auto
set y t i c auto
set grid
set title " Ejemplo S c r i p t "
set xlabel "x"
set ylabel "y"
plot " v a l o r e s . dat " using 1 : 2 title ' f 1 ( x ) = S i n ( x ) ' with l i n e s , \
          " v a l o r e s . dat " using 1 : 3 title ' f 2 ( x ) = Cos ( 3 ∗ x ) / ( x+1) ' with l i n e s

    Analicemos brevemente algunos de los comandos,
        set autoscale ajusta la escala automáticamente a los datos.

        unset log pasa a una escala no-logarítmica.

        unset label elimina las etiquetas del gráco.

        xtic auto

        set grid agrega una grilla al gráco.

        set title establece un título para el gráco.

        set xlabel establece una etiqueta para el eje x.

        plot "valores.dat"using 1:2 graca los valores que se encuentran en
        el archivo "valores.dat", tomando a los valores de la columna 1 como
        abscisas y a los de la columna 2 como ordenadas.
   Encontrará más información sobre la utilización de los comandos de Gnu-
plot en los siguientes sitios:

        http://www.gnuplot.info/
        http://t16web.lanl.gov/Kawano/gnuplot/index-e.html
        http://www.gnuplot.vt.edu/




Cátedra de Análisis Numérico para Ingeniería - Facultad de Ingeniería                                       49

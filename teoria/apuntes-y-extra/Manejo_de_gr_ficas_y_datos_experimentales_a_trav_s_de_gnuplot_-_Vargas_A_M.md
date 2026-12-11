<!-- Source: Manejo_de_gr_ficas_y_datos_experimentales_a_trav_s_de_gnuplot_-_Vargas_A_M.pdf -->

<!-- Page 1 -->

Manejo de gráficas y datos experimentales a través de
gnuplot
Andrés M. Vargas H.∗

1.    Introducción                                                      2.1.    Instalación en Linux
   La representación gráfica de una función matemá-                       Para realizar la instalación en sistemas
tica permite analizar la dependencia entre las varia-                   GNU/Linux en la terminal se ejecuta el siguiente
bles de una forma más sencilla que la propia expre-                     comando3 :
sión matemática, de manera similar sucede con los
datos experimentales, un conjunto de datos tabula-
dos no provee con sencillez la dependencia entre las                         # aptitude install gnuplot gnuplot-doc
variables, no pasa lo mismo con las gráficas, éstas úl-
                                                                        Con lo que instalará gnuplot y su respectiva docu-
timas permiten realizar de diversas formas el análisis
                                                                        mentación, si desea contribuir al desarrollo de gnuplot
de los resultados, pues se puede observar la forma
                                                                        o acceder al código fuente visite la siguiente página
que adquieren los datos, además, arrojan una idea de
                                                                        web : http://www.gnuplot.info/.
qué expresión matemática puede ser aplicable para
la descripción de los resultados con lo que se puede
realizar una comparación con lo que la teoría prevé.                    2.2.    Instalación en MS-Windows
                                                        A través de su navegador web acceda a:
2.    ¿Qué es gnuplot?                                http://sourceforge.net/projects/gnuplot/
                                                      files/gnuplot allí es posible encontrar la última
  gnuplot es un software 1 diseñado para el manejo de versión del software para éste sistema operati-
gráficas basado en líneas de comando, mediante este vo, una vez realice la descarga, descomprima
software es posible crear gráficas en 2 y 3 dimensio- el archivo zip, el ejecutable se encuentra en:
nes (1 y 2 variables respectivamente), dar formato y .../gnuplot/binary/gnuplot.exe.
exportar imágenes de alta calidad para ser insertadas
en textos académicos y en impresión de gran formato,
                                                      3. Funciones analíticas
en este documento se dará una breve introducción al
                                            2
manejo de las funciones básicas de gnuplot entre las    gnuplot permite realizar gráficas de funciones ana-
cuales se encuentra el manejo de gráficas basadas en líticas, existen básicamente dos modos: el primero
datos experimentales y el método para exportarlas en consiste en definir una función, lo que implica asig-
formato vectorial.                                    nar una etiqueta por ejemplo, f (x), g(x), h(x, y), a
    ∗ Correcciones y sugerencias pueden ser remitidas a la direc-       determinada expresión matemática, a través de es-
ción de correo electrónico: amvargash@correo.udistrital.edu.co          to se guarda la expresión en la memoria con lo que
   1 Los autores definen a gnuplot como freeware acceda a

/usr/share/doc/gnuplot/FAQ.pdf.gz para consultar la infor-                3 Si su equipo se encuentra sin conexión a internet reco-

mación al respecto.                                                     miendo visitar la página web del proyecto keryx: http://www.
   2 Versión utilizada gnuplot 4.4.0                                    keryxproject.org/.


                                                                    1

---

<!-- Page 2 -->

3 Funciones analíticas                                                                                      2



después se puede graficar la función simplemente lla- radianes, para saber esta información se ejecuta el
mándola con la etiqueta que se le ha asignado, gnuplot comando:
distingue entre mayúsculas y minúsculas por lo que
A(x) 6= a(x), el otro modo consiste en graficar sin ha-    gnuplot>show angles
ber definido la función previamente, en este caso es
necesario indicar la expresión matemática luego del Para realizar el cambio a grados, ejecute:
comando, a continuación se describe el proceso.            gnuplot>set angles degrees

3.1.    Funciones en gnuplot                            Para realizar el cambio a radianes, ejecute:

  gnuplot provee al usuario de una serie de funcio-         gnuplot>set angles radians
nes matemáticas, trigonométricas, e hiperbólicas, el
cuadro 1 muestra las funciones definidas en gnuplot. Como lo habrán notado con pocas referencias de in-
                                                       glés las líneas de comando de gnuplot se tornan “in-
                                                       tuitivas”.
  Llamada                     Devuelve
     exp(x)             exponencial de x (ex )         3.2. Definiendo funciones.
     log(x)       logaritmo natural de x (loge (x))
   log10(x)    logaritmo en base 10 de x (log10 (x))      Para definir una función en gnuplot, se debe citar
                                                       una letra de función y sus variables dependientes, por
     abs(x)              valor absoluto de x
                                                       ejemplo, para definir una función armónica sinusoidal
      x**n              potencia n de x (xn )
                                           √           cuyo argumento es la variable x se ejecuta:
    sqrt(x)           Raíz cuadrada de x ( x)
     sin(x)                   seno de x                     gnuplot>g(x)=sin(x)
     cos(x)                  coseno de x
     tan(x)                 tangente de x              Se puede utilizar la suma (+), multiplicación (∗), di-
    asin(x)                 arcoseno de x              visión (/) y evaluación de funciones, por ejemplo, si
    acos(x)                arcocoseno de x             se define otra función
    atan(x)               arcotangente de x
    sinh(x)             seno hiperbólico de x               gnuplot>h(x)=exp(x)
    cosh(x)            coseno hiperbólico de x         Pueden definirse otras funciones compuestas de g(x)
    tanh(x)           tangente hiperbólica de x        y h( x), así:
   asinh(x)           arcoseno hiperbólico de x
  acosh(x)           arcocoseno hiperbólico de x            gnuplot>v(x)=h(x)+g(x)
  atanh(x)          arcotangente hiperbólica de x           gnuplot>a(x)=h(x)/g(x)
                                                            gnuplot>i(x)=h(g(x))
            Tab. 1: Funciones Matemáticas
                                                       De        esta      manera,       v(x)=sin(x)+exp(x),
                                                       a(x)=sin(x)/exp(x) e i(x)=exp(sin(x)), para ver
                                                       las funciones que han sido definidas se utiliza el
  También puede observar todas las funciones defini- comando:
das en gnuplot y su respectiva descripción ejecutando:
                                                            gnuplot>show functions
      gnuplot>help functions
                                                       Hay casos en los que será necesario definir constantes,
Al trabajar con funciones trigonométricas por defecto esto se realiza ejecutando el nombre de la constante
gnuplot asume que los argumentos están dados en seguido de su valor:

---

<!-- Page 3 -->

3 Funciones analíticas                                                                                            3



        gnuplot>w=2.286                                Graficando de ésta manera la función x2 (ver figura
                                                       1).
Se puede ver el listado de constantes definidas ejecu-
                                                         Existen diversos estilos para realizar el trazo de la
tando:
                                                       función, por ejemplo, al ejecutar:
     gnuplot>show variables
                                                           gnuplot>plot x**2 with lines lt 7
La constante π (pi) está definida previamente en gnu-
                                                       Se obtiene el trazo de x2 con líneas (lines) de color
plot con un valor de 3,14159265358979, lo que repre-
                                                       negro (lt 7 ) y no rojo que es el tipo lt 1, también:
senta una gran utilidad al combinarlas con las fun-
ciones, así:                                               gnuplot>plot x**2 with points lt 3
        gnuplot>f(x)=sin(w*pi*x)                       Se obtiene el trazo de x2 con puntos (points) en vez
La función f (x) = sin(2,286 ∗ 3,14159 ∗ x), para es- de líneas (lines) con el estilo lt 3 (puntos de color
tablecer funciones que definen superficies, se utiliza azul), o de manera simultánea:
una letra de función y se especifica su dependencia         gnuplot>plot x**2 w linespoints lt 7
de las variables x e y, así:
                                                       Se obtendrá el trazo de x2 con puntos y líneas, note
     gnuplot>B(x,y)=x*sin(y)                           que gnuplot reconoce la letra w como si fuera with,
                                                       también se puede abreviar lines con l y points con p,
3.3. Graficando                                        una forma alternativa de escribir el anterior comando
                                                       es:
  Las funciones que dependen de una sola variable se
grafican utilizando el comando plot, así:                   gnuplot>plot x**2 w lp lt 7
        gnuplot>plot f(x)                                Puede graficar dos o más funciones en el mismo plano
donde f(x) pudo haber sido definida previamente o        coordenado (ver figura 2) separándolas mediante co-
escribiendo la función justo después del comando así:    mas (,), así:

        gnuplot>plot x**2                                    gnuplot>plot sin(x/2),cos(x/2),x/10
                                        2
                              f(x)=x
       100

        90                                                            1

        80

        70                                                           0.5

        60
                             Función
                                                                                      sin(x/2)
                                                             f(x)




                                                                      0              cos(x/2)
f(x)




        50                          2
                           f(x)=x                                                        x/10
        40
                                                                    -0.5
        30

        20
                                                                      -1
        10                                                              -10     -5           0     5         10
         0                                                                               x [rad]
          -10      -5               0        5      10
                                    x


                Fig. 1: Gráfica f (x) = x2                          Fig. 2: Graficando múltiples funciones

---

<!-- Page 4 -->

4 Datos experimentales                                                                                                                                         4



                                                                                                       gnuplot>set grid polar
                                                                                                       gnuplot>plot f(t)
   Las funciones que dependen de dos variables se gra-
fican utilizando el comando splot, así:                La figura 4 muestra un ejemplo, para continuar tra-
                                                       bajando con coordenadas rectangulares se ejecuta:
     gnuplot>splot h(x,y)

donde h(x,y) pudo haber sido definida previamente o                                                    gnuplot>unset polar
escribiendo la función justo después del comando así:

     gnuplot>splot x*y with pm3d
                                                                                                                               Coordenadas Polares
Graficando de ésta manera la función x ∗ y, mediante                                                             0.8
with pm3d se reemplaza el conjunto de líneas por una                                                             0.6
superficie continua. (ver figura 3).                                                                             0.4

                                                                                                                 0.2

                                                                                                                  0

                                                                                                                 0.2
                                                h(x,y)=x*y
                                                                                                                 0.4
                                                                             h(x,y)
                                                                                                                 0.6
                                                                                          4000                   0.8
       5000                                                                               3500                         0.8 0.6 0.4 0.2   0   0.2 0.4 0.6 0.8
       4000                                                                               3000
                                                                                          2500
       3000
                                                                                          2000                                    f(t)=sin(2t)
   h(x,y)2000                                                                             1500
         1000                                                                             1000
                                                                                          500
           0                                                                              0


            80
                 70
                      60                                                      10
                                                                                      0               Fig. 4: Coordenadas Polares f (t) = sin(2 ∗ t)
                           50                                          20
                                40
                      y              30                           30
                                          20                 40          x
                                               10
                                                    0 50




                                                                                                 4.    Datos experimentales
     Fig. 3: Gráfica de la función h(x, y) = x ∗ y          Cuando se trabaja con datos experimentales se de-
                                                          be crear un archivo de texto plano (archivos con ex-
                                                          tensión .dat o .txt) que contenga en columnas dichos
                                                          datos, puede crear previamente la tabla de resultados
   Hasta el momento todas las gráficas se han realiza- en una hoja de cálculo como la haría normalmente,
do sobre el plano cartesiano, sin embargo es posible luego pegar los datos en un editor de texto plano y
utilizar coordenadas polares, esto se consigue a través guardar el archivo, es importante que este archivo se
de:                                                       encuentre en el directorio en que se ejecuta gnuplot
     gnuplot>set polar                                    (para usuarios de MS-Windows será necesario ubicar
                                                          estos archivos en la carpeta que se encuentra el ejecu-
Donde se usa t (en vez de x) como variable muda, un table gnuplot.exe, para usuarios GNU/Linux bastará
ejemplo para definir las funciones es f (t) = sin(2 ∗ t). con que ejecuten la terminal desde el directorio en el
Para hacer más comprensible la gráfica es necesario cual tienen sus archivos, si se encuentra en gnuplot y
ajustar la cuadrícula a polar lo que se consigue me- desconoce el directorio desde el cual se ejecuta, eje-
diante:                                                   cute gnuplot>pwd), en esta sección se muestra breve-

---

<!-- Page 5 -->

4 Datos experimentales                                                                                                                                  5



mente cómo realizar la gráfica de estos datos y cómo comentarios en los archivos de datos, estos datos es-
ajustarlos a una expresión matemática.                  tán organizados en columnas, gnuplot reconoce las co-
                                                        lumnas con números que aumentan hacia la derecha,
4.1. Gráficas y linealización de datos                  estos datos corresponden a una medición de los valo-
                                                        res que adquiere la iluminación (columna 2) cuando
         experimentales
                                                        se varia la distancia (columna 1), la columna 3 mues-
   Para ajustar datos experimentales a determinado tra la conversión de kilolux klux a lux y la columna
tipo de funciones se utiliza el comando fit que traduce 4 muestra el flujo luminoso calculado a partir de la
ajuste o arreglo, observe un archivo (nombrado ’da- iluminación. Se grafica usando:
tos.dat’) de datos experimentales que ha sido creado
con el fin de exponer el método:                             gnuplot>plot ’datos.dat’ using 1:3
    #file ’datos.dat’
                                                        La opción que se ha agregado es using 1:3, lo que
    #Nominal power (40W)
                                                        hará que se grafique la columna 1 en el eje horizontal
    #COL1:Distance(d ± 0,001)m
                                                        y la columna 3 en el eje vertical (aquí se utilizará
    #COL2:Illumination (i ± 0,01)klux
                                                        únicamente los datos obtenidos para la iluminación
    #COL3:Illumination (i ± 1)lux
                                                        en lux -columna 3- para las diferentes distancias -
    #COL4:Luminous Flux (Lumen)
                                                        columna 1-) , ejecutando esto se obtiene la gráfica
    #----------------------------
                                                        5.
    0.070   3.37     3370     0.028
    0.070   3.29     3290     0.028
    0.070   3.23     3230     0.027                                                                            Iluminación

    0.070   3.31     3310     0.028
                                                                                                                                      Experimental
    0.070   3.23     3230     0.027                                         3000
    0.140   1.25     1250     0.011
    0.140   1.25     1250     0.011                                         2500

    0.140   1.23     1230     0.010
                                                        Iluminación [lux]




                                                                            2000
    0.140   1.25     1250     0.011
    0.140   1.22     1220     0.010
                                                                            1500
    0.210   0.62     620      0.005
    0.210   0.62     620      0.005                                         1000
    0.210   0.64     640      0.005
    0.210   0.65     650      0.005                                          500
    0.210   0.62     620      0.005
    0.280   0.38     380      0.003                                            0
                                                                                   0      0.05   0.1   0.15        0.2         0.25     0.3     0.35   0.4
    0.280   0.38     380      0.003                                                                           Distancia x[m]
    0.280   0.37     370      0.003
    0.280   0.38     380      0.003                                                    Fig. 5: Gráfica del archivo ’datos.dat’
    0.280   0.39     390      0.003
    0.350   0.24     240      0.002
    0.350   0.24     240      0.002
    0.350   0.25     250      0.002
                                                           En la figura 5 es posible observar que los datos
    0.350   0.24     240      0.002
                                                        pueden ajustarse a una función inversa de la forma
    0.350   0.24     240      0.002
                                                        f (x) = a/xb , así se realiza una definición:
Las líneas que comienzan por el símbolo # son igno-
radas por gnuplot por lo que se utilizan para incluir                        gnuplot>f(x)=a/x**b

---

<!-- Page 6 -->

4 Datos experimentales                                                                                                                                             6


                                                                                                                     Iluminación
El comando fit permite hallar la mejor configuración
de f (x) que se ajusta a los datos, ejecutando:                                                                                              Experimental
                                                                                     3000                                                              1.49
                                                                                                                                            62.29 / ( x     )
     gnuplot>fit f(x) ’datos.dat’ \
     using 1:3 via a,b                                                               2500




                                                                 Iluminación [lux]
                                                                                     2000
Esta orden permite hallar los valores de a y de b (via
a,b) que mejor se ajustan a los datos experimentales
                                                                                     1500
que se encuentran en las columnas 1 y 3 (using 1:3 )
del archivo ’datos.dat’ (la barra inclinada \ permite                                1000
seguir introduciendo la orden en la siguiente línea),
es necesario tener cuidado al trabajar con archivos de                                500
múltiples columnas, en cada comando que se llame al
archivo se deberá especificar cuáles columnas serán                                     0
                                                                                            0   0.05   0.1   0.15        0.2         0.25        0.3       0.35   0.4
usadas. En la información que arroja el comando fit                                                                 Distancia x[m]
se encuentra:
                                                                 Fig. 6: Gráfica del archivo ’datos.dat’ y se respectiva
     Final set of parameters
                                                                         linealización.
     =======================
     a               = 62.2868
     b               = 1.4927
     Asymptotic Standard Error                              El comando fit puede utilizarse para las diferentes
     ==========================                          funciones y combinaciones con que gnuplot trabaja,
     +/- 3.047        (4.892 %)                          esta es una de las ventajas que ofrece gnuplot frente
     +/- 0.01919      (1.286 %)                          a las hojas de cálculo que trae un número limitado
                                                         de funciones a las cuales pueden ajustarse los datos
Después de los cálculos usando mínimos cuadrados, la que en ellas se grafica, se hubiera podido tener unos
función f (x) que mejor se ajusta a los datos es aque- datos con la forma f (x) = k exp(−ax)sin(bx) (como
lla en la cual a tiene un valor de 62.28 y b de 1.49, el lo puede ser al trabajar con osciladores amortigua-
comando fit define en gnuplot las variables a y b con dos) y usar fit para hallar los valores de los diferentes
sus respectivos valores así que la función f (x) = a/xb coeficientes k, a, y b.
estará definida como: f (x) = 62,28/x1,49 (comprue-
be esta afirmación ejecutando show variables y show
functions). Para finalizar, se grafican los datos expe-
                                                         4.2. Gráficas con márgenes de
rimentales y su respectiva linealización mediante:               incertidumbre
                                                                    Ninguna medición realizada con instrumentos físi-
                                                                 cos es exacta, a lo sumo se puede establecer un inter-
     gnuplot> plot ’datos.dat’ using 1:3 \
                                                                 valo en el cual se puede garantizar que se encuentra
     title ”Experimento”, f(x) title \
                                                                 la medida, esto gráficamente repercute en que cada
     sprintf(" %.2f / ( x^{ %.2f} )",a,b)
                                                                 dato no puede estar representado por un punto sino
La gráfica de F (x) se rotula a partir de los valores            que debe estar representado por un símbolo que ga-
obtenidos para las variables a y b utilizando sintá-             rantice que existe un intervalo y que debe dar una
xis del lenguaje de programación C4 , Obteniendo la ble a) que es de tipo float con 2 decimales de precisión ( %,2f )
figura 6.                                             luego imprime "/ ( x ^{" e imprime la siguiente variable (en
                                                                 éste caso b) también con dos decimales y finalmente imprime
  4 sprintf(" %.2f / ( x^{ %.2f} )",a,b) : Imprime la primera    "} )", recuerde que la secuencia "x^{n}" es interpretada como
variable que se encuentra después de la primer coma (la varia-   xn .

---

<!-- Page 7 -->

5 Trazando campos vectoriales                                                                                                7



idea de qué tan grande es con respecto a la medición,     eje vertical, la columna 4 se utilizará para modificar
entre mayor sea el intervalo la medida va ser menos       la anchura de Ξ y la columna 2 modificará su altura.
confiable pues significa que la incertidumbre es ma-      El resultado se muestra en la figura 7.
yor, el símbolo + en la figura 5 y 6 es el que gnuplot       gnuplot puede operar con las columnas por ejemplo
toma por defecto y marca un punto, no un intervalo,       si se hubiera requerido graficar los datos anteriores de
a continuación se muestra como ajustar el ancho y         distancia, en metros en lugar de centímetros se hubie-
la altura del símbolo ”Ξ” de tal manera que la gráfi-     ra reemplazado en using 1 por (($1)*10**-2) y 2 por
ca indique directamente el margen de incertidumbre,       (($2)*10**-2) ya que 1cm = 10−2 m, $1 lo que hace
observe un archivo de datos experimentales:               es llamar a cada dato de la columna 1 y con el realiza
                                                          la operación indicada entre los paréntesis externos,
    #inc.dat                                              en este caso lo multiplica por 10−2 . El formato using
    #COL1: Distancia [cm]                                 quedaría:
    #COL2: Incertidumbre en
    #la medida de la distancia [cm]
    #COL3: Tiempo [s]                                              using 3:(($1)*10**-2):4:(($2)*10**-2)
    #COL4: Incertidumbre en
    #la medida del tiempo [s]
    #--------------------------
    20      2       1.2     0.1
                                                                                              Distancia recorrida
    31      3       2.3     0.2                                                  90
    41      2       3.6     0.5                                                                           Experimento
                                                                                 80
    49      1       4.1     0.5                                                  70
                                                                Distancia [cm]




    53      2       5.2     0.3
                                                                                 60
    60      1       6.0     0.1
                                                                                 50
    68      2       7.2     0.8
                                                                                 40
    78      1       8.1     0.1
                                                                                 30
    80      5       9.3     0.1
                                                                                 20
El objetivo es graficar estos datos, en la columna 1 se                          10
                                                                                      0   2     4         6         8   10
muestra la distancia recorrida por un móvil en centí-                                               Tiempo [s]
metros, en la columna 2 se muestra la incertidumbre
para cada medición de distancia, en la columna 3 se
muestra el tiempo que requirió el móvil para recorrer
cada distancia en segundos y la columna 4 muestra la           Fig. 7: Gráfica con márgenes de incertidumbre
incertidumbre en la medida del tiempo. Para lograr
el objetivo propuesto se ejecuta:


    gnuplot>plot ’inc.dat’ using 3:1:4:2                  5.              Trazando campos vectoriales
    with xyerrorbars
                                                            Con gnuplot es posible trazar campos vectoriales,
Primero, ’inc.dat’ es el nombre del archivo de texto      un campo vectorial es la asignación de un vector a ca-
plano, observe que la sección using tiene un formato      da punto del espacio, para ello debe crear un archivo
using x:y:∆x:∆y, (donde ∆x y ∆y son las columnas          de datos que contenga los columnas:
que contienen los datos relativos a la incertidumbre               x
en la medida de x e y respectivamente) así se graficará
la columna 3 en el eje horizontal, la columna 1 en el              y

---

<!-- Page 8 -->

6 Dando formato a las gráficas                                                                                                           8



     Componente horizontal del campo para el punto                                 ción se muestran los comandos necesarios para esta-
     (x, y)                                                                        blecer la información que permita identificar y hacer
                                                                                   legible una gráfica:
     Componente vertical del campo para el punto                                      El título de la gráfica se establece a través del co-
     (x, y)                                                                        mando:
En el ejemplo observado en la figura 8 se obtiene de
un archivo que contiene las columnas:                                                  gnuplot>set title “Título”

                            x          y         Ex          Ey                    Se establece el intervalo del eje horizontal (el domi-
                                                                                   nio) que será mostrado, a través de:
  Para esto se utilza el comando:
                                                                                       gnuplot>set xrange[de:hasta]
     gnuplot>plot "./archivo_de_datos.dat" \                                       y el rango del eje vertical (el rango) con:
     using 1:2:($3*0.1):($4*0.1) \
     with vectors                                                                      gnuplot>set yrange[de:hasta]

                                       Campo Eléctrico                             donde ’de’ y ’hasta’ son los valores del inicio y el fin
            1
                                                                                   del rango respectivamente, se recomienda establecer
           0.9                                                                     el intervalo para el eje horizontal dejando que gnu-
           0.8                                                                     plot adecúe el intervalo mostrado en el eje vertical.
           0.7                                                                     Para observar los cambios que han sido realizados,
           0.6                                                                     se actualiza la información del tablero mediante el
           0.5                                                                     comando:
           0.4
                                                                                       gnuplot>replot
           0.3

           0.2
                                                                                   Por defecto, cuando se grafican datos experimentales
           0.1
                                                                                   la etiqueta de estos datos es el nombre del archivo de
            0
                 0   0.1   0.2   0.3       0.4   0.5   0.6   0.7   0.8   0.9   1
                                                                                   texto plano, para cambiarla basta con ejecutar:

     Fig. 8: Representación de un campo vectorial
                                                                                       gnuplot>plot ’datos.dat’ title ’Nombre’
   Es posible observar que el formato para vectores es
                                                                                   gnuplot genera configuraciones por defecto en cuanto
el siguiente: x:y:Ex :Ey 5 , sin embargo debido a que es
                                                                                   a los intervalos en que se divide cada eje (no confun-
posible que los valores de Ex y Ey sean de un orden
                                                                                   dir con el intervalo mostrado) , pueden cambiarse a
de magnitud elevado lo que se hizo mediante ($3∗0,1)
                                                                                   través de:
y ($4 ∗ 0,1) es graficar el 10 % = 0,1 de ese valor.
                                                                                       gnuplot>set xtics 1
6.    Dando formato a las gráficas
                                                                                   se mostrará en el eje horizontal divisiones de 1.
   Una gráfica sin su respectiva rotulación, es una grá-
fica vacía, son bellas líneas sin contenido, a continua-                               gnuplot>set ytics 0.5
  5 También es posible graficar campos vectoriales en 3 di-

mensiones para ello necesitará un archivo de seis columnas                         se mostrará en el eje vertical divisiones de 0.5.
x:y:z:Ex :Ey :Ez y usará el comando splot en lugar de plot.                          Se etiquetan los ejes, mediante

---

<!-- Page 9 -->

7 Guardando el trabajo en gnuplot                                                                                                  9


                                                                                                           Título
                                                                            10
    gnuplot>set xlabel “Este es mi eje x”                                   9.5                                          Función
                                                                              9
    gnuplot>set ylabel “Este es mi eje y”                                   8.5
                                                                              8
                                                                            7.5
Se muestra la cuadrícula con:                                                 7
                                                                            6.5




                                                         Este es el eje Y
                                                                              6
    gnuplot>set grid                                                        5.5
                                                                              5
                                                                            4.5
Se ubica la etiqueta que muestra los nombres de las                           4
                                                                            3.5
funciones a través de:                                                        3
                                                                            2.5
                                                                              2
    gnuplot>set key center                                                  1.5
                                                                              1
                                                                            0.5
donde center puede ser remplazado left, o right. A                            0
veces resulta conveniente enmarcar ésta etiqueta para                             0          1        2              3     4       5
                                                                                                      Este es el eje X
que no se confunda la representación de la función con
un dato más, esto se logra a través de:
                                                                                       Fig. 9: Gráfica con formato básico.
    gnuplot>set key box

O mejor resulta extraerlo de la gráfica mediante una
de las siguientes opciones:
                                                         7.                   Guardando el trabajo en gnuplot
    gnuplot>set key lmargin center
                                                            Hasta el momento todo lo que se ha realizado se
                                                         encuentra en la memoria RAM del sistema, existen
La ubica en el centro de la izquierda de la gráfica.
                                                         dos formas de guardar la información con gnuplot,
    gnuplot>set key bmargin left                         una de ellas consiste en exportar la imagen que ha
                                                         sido realizada para permitir su posterior inserción en
La ubica abajo de la gráfica hacia la izquierda, puede   documentos, a continuación se explicará cómo obte-
cambiar left por right o center.                         ner una imagen en formato vectorial, una vez lo haya
                                                         logrado, exportarla en formato png o jpg no repre-
    gnuplot>set key rmargin center                       sentará para usted mayor problema, la otra forma de
                                                         guardar el trabajo realizado es crear un archivo de
La ubica en el centro del lado derecho de la gráfica .   texto con el conjunto de comandos que hicieron po-
                                                         sible obtener la gráfica.
    gnuplot>set key tmargin right

La ubica arriba de la gráfica en la esquina derecha,
                                                         7.1.                         Exportando las gráficas
puede cambiar right por left o center.                     Para visualizar los formatos en que pueden ser ex-
                                                         portadas las gráficas realizadas ejecute el comando:

                                                                             gnuplot>set terminal
El formato mínimo requerido para una gráfica se
muestra en la figura 9, todos los comandos que se        Exportaré la imagen en formato ps cuya resolución
han expuesto en esta sección se han usado para dar       puede modificarse sin pérdida de calidad (ya que es
formato a las gráficas del presente texto, en ellas es   una formato vectorial) lo que provee un medio efec-
posible observar el resultado.                           tivo para diseño de gran formato, para visualizar la

---

<!-- Page 10 -->

7 Guardando el trabajo en gnuplot                                                                                 10



imagen que será exportada ejecute el comando plot Con lo que se activa la ventana de gráficos como sa-
seguido de la función o los datos a graficar, seleccione lida. El formato postscript tiene problemas para la
el formato ps ejecutando:                                presentación de caracteres especiales como lo son las
                                                         letras tildadas ya que para ello es necesario escribir-
                                                         las en formato postscript (por ejemplo para que la
     gnuplot>set t postscript color enhanced salida sea una ó - o tildada - se debe escribir ”\363”),
                                                         si utiliza este tipo de caracteres es preferible usar el
Esta linea determina que el formato es postscript y formato SVG, que puede activar mediante:
que la imagen será policromática, note que la letra
t es una abreviación reconocida por gnuplot de ter-           gnulot>set terminal svg
minal, si no se escribe color es posible que la ima-
gen exportada sea monocromática, la opción enhan- Repitiendo los mismos comandos para exportar la
ced habilita el uso de exponentes (en general, habilita imagen.
la codificación para postscript), así toda secuencia de
carácteres entre ^{} serán tomados como exponentes, 7.2. Creando scripts de gnuplot
por ejemplo si tiene:
                                                            Un script es básicamente un archivo de texto que
                                                         tiene una secuencia de comandos, de esta manera es
     gnuplot>set title “x^{1/2}”
                                                         posible realizar una combinación de comandos me-
                                                         diante un editor de texto plano y luego cargarlo para
Aunque en el tablero de gnuplot se muestre x^{1/2}
                                                         que gnuplot ejecute ésta secuencia, se suele usar la
en el archivo postscript se verá x1/26 .
                                                         extensión *.gp para identificar los scripts de gnuplot,
                                                         a continuación presento un script que he nombrado
     gnuplot>set output “archivo.ps”
                                                         ’script.gp’ para que conozca el formato:
Esta última linea de comando crea el archivo ’archi-              # file script.gp
vo.ps’ en el directorio de trabajo, luego ejecutando:             set title "The Gamma Factor"
                                                                  c=3
     gnuplot>replot                                               f(x)=1/sqrt(1-x**2/c**2)
                                                                  set xrange[0:3]
Se envía la información al archivo, el directorio de              set xtics 0.5
trabajo (donde se guardó el archivo) puede ser con-               set xlabel "Speed v [*10^8 m/s]"
sultado a través del comando:                                     set ylabel "Gamma"
                                                                  set yrange[0:7]
     gnuplot>pwd                                                  set key box
                                                                  set key height 1
Una vez ejecutado el comando set terminal postscript,             set key left
la ventana de gráficas de gnuplot (el tablero) no se ac-          set key title "Function"
tualizará, esto se debe a que todas las instrucciones se          set grid
actualizan en al archivo “archivo.ps” utilizando plot             set terminal postscript color enhanced
y replot, si desea regresar nuevamente al trabajo en              set output ’gamma.ps’
el tablero de gnuplot se ejecuta:                                 plot f(x) title "1/(1-v^{2}/c^{2})^{1/2}"
                                                                  set terminal wxt
     gnuplot>set terminal wxt
                                                                  replot
  6 Una vez instalado el paquete gnuplot-doc, puede obtener

más información acerca del formato ps en /usr/share/doc/      Es posible ver que el archivo de texto ’script.gp’ con-
gnuplot-doc/ps_guide.ps.gz                                    tiene un listado de comandos, de igual forma que en

---

<!-- Page 11 -->

8 Licencia de Distribución                                                                                                   11



los archivos de datos, cualquier secuencia de caracte-                    cualquiera posterior publicada por la Free Software
res hasta el final de la línea que se encuentre luego de                  Foundation; sin secciones invariantes ni textos de cu-
# , son ignorados por gnuplot, el archivo que contie-                     bierta delantera o trasera. Puede encontrar el texto
ne la secuencia de comandos debe encontrarse en el                        completo de ésta licencia en: http://www.gnu.org/
directorio desde donde se ejecuta gnuplot (recuerde                       licenses/fdl-1.3.txt. En sistemas debian puede
el comando pwd) para indicarle a gnuplot que cargue                       encontrar una copia de la licencia en:/usr/share/
el script se ejecuta:                                                     common-licenses/GFDL-1.3

            gnuplot>load ’script.gp’                                      Nota final: Aquí se ha abarcado someramente el
                                                                          manejo de gnuplot, utilice la documentación dispo-
                                       El Factor Gamma                    nible para mayor profundidad, este documento se
        7                                                                 realizó utilizando exclusivamente software libre por
                      Función
                                                                          lo que resulta necesario realizar un reconocimiento
        6        1/(1-v2/c2)1/2
                                                                          a las personas que hacen posible la existencia, so-
        5
                                                                          porte y mantenimiento de los proyectos: LYX http:
                                                                          //www.lyx.org/, Inkscape http://www.inkscape.
        4                                                                 org/, GNU/Linux Trisquel http://trisquel.info/
Gamma




                                                                          y tantos otros. Éste y otros recursos del mismo au-
        3
                                                                          tor se encuentran disponibles en: http://licamfis.
        2                                                                 comze.com/.

        1                                                                        ”Vive como si fueras a morir mañana,
                                                                              aprende como si fueras a vivir siempre”
        0                                                                     Gandhi.
            0           0.5       1           1.5           2   2.5   3
                                                    8
                                      Rapidez v [*10 m/s]


                  Fig. 10: El factor Gamma (Lorentz)



  Obteniendo la figura 10. Una vez adquiera la cos-
tumbre de trabajar con scripts en vez de ejecutar co-
mando a comando en gnuplot le resultará de utilidad:

            gnuplot>reset

Con lo que se vuelve a iniciar gnuplot en ceros, bo-
rrando la información de variables, funciones, forma-
tos, etc. úselo cada vez que ejecute un nuevo script.

8.              Licencia de Distribución
   Copyright (C) 2011, Andrés Mateus Vargas Her-
nández. Se garantiza permiso para copiar, distribuir
y/o modificar este documento según los términos de
la GNU Free Documentation License, Versión 1.3 o

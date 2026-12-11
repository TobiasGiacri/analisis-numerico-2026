<!-- Source: Programa.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería                 (2017)

 1. Objetivos de la Asignatura.

La asignatura Análisis Numérico para Ingeniería tiene por objetivo general desarrollar en el estudiante las
competencias necesarias para resolver problemas de diferentes especialidades de Ingeniería utilizando
métodos numéricos de forma apropiada. Para lograr este objetivo se realiza un análisis del funcionamiento
interno y de las ventajas y limitaciones de cada método numérico hasta su implementación en un lenguaje de
programación.

Como objetivos específicos, se desea lograr que el estudiante:

         Conozca el funcionamiento interno de los métodos numéricos propuestos.
         Aplique estos métodos a la solución de problemas de ingeniería de mediana complejidad.
         Adquiera un criterio para el uso adecuado de los métodos numéricos para la resolución de los
          problemas planteados.
         Sea capaz de implementar en un lenguaje de programación de alto nivel los métodos numéricos
          analizados, de forma tal que en su desempeño profesional sea capaz de elegir y utilizar
          adecuadamente las herramientas de software disponibles para resolver numéricamente problemas de
          su especialidad.
         Integre en un Trabajo Final en grupo los temas de Análisis Numérico junto con buenas técnicas de
          programación para resolver un problema de Ingeniería preferentemente de su especialidad.

 2. Contenidos a desarrollar en la Asignatura.
        I. Errores, Propagación y aritmética finita de computadora
        ¿ Qué es el Análisis Numérico ? Error absoluto, relativo y porcentual. Errores numéricos. Aritmética
        Finita. Representación de números en computadora. Norma IEEE-754. Redondeo y truncado de
        números aproximados. Dígitos significativos. Dígitos exactos y cotas de error. Propagación del error en
        los cálculos aritméticos. Errores típicos. Concepto de mal condicionamiento.

        II. Programación para Análisis Numérico
        Introducción al lenguaje FORTRAN90/08. Estructuras de Control de Decisión (IF, IF-ELSE, IF-ELSE-
        IF, SELECT CASE). Estructuras de Repetición (DO, DO-WHILE). DO implícito. Tipos de datos
        intrínsecos (INTEGER, REAL, COMPLEX, LOGICAL). Arreglos (Arrays). Arreglos estáticos y
        dinámicos. Referencias internas. Sub-arreglos. Técnicas avanzadas de programación. Lectura y
        grabación de Archivos externos. Funciones. Procedimientos. Creación y utilización de Módulos.
        Ejecución de programas externos. Utilización de bibliotecas estándar de funciones y procedimientos
        (BLAS, LAPACK, etc). Gráficos y visualización de datos con GNUPlot.

        III. Solución Numérica de Ecuaciones Diferenciales Ordinarias (EDO)
        Problemas de valores iniciales (PVI). Serie de Taylor. Método de Euler Simple. Métodos de Runge-
        Kutta de 2do. Orden. Método de Euler Modificado y Euler Mejorado. Método de Runge-Kutta de 4to.
        Orden. Estabilidad del método de Runge-Kutta de 4to. Orden. Método de Runge-Kutta-Fehlberg. PVI
        de orden n. Transformación en Sistemas de EDO de 1 er. Orden. Extensión de los métodos de Runge-
        Kutta para resolución de Sistemas de EDO de 1 er. Orden. Estabilidad del método de Runge-Kutta de
        4to. Orden. Estrategias de ajuste de paso.

        IV. Solución Numérica de Sistemas de Ecuaciones Lineales
        Métodos directos de resolución de sistemas de ecuaciones lineales. Triangulación de Gauss.
        Diagonalización de Gauss-Jordan. Método de Thomas para sistemas tri-diagonales. Cálculo de la
        Inversa de una Matriz. Factorización LU. Método de Crout. Normas vectoriales y matriciales. Tácticas
        de pivoteo. Análisis de sensibilidad. Métodos indirectos para resolver sistemas de ecuaciones lineales.
        Método de Jacobi. Método de Gauss-Seidel. Análisis de Convergencia. Aceleración de la convergencia.
        Métodos SOR (Succesive Over Relaxation).

---

<!-- Page 2 -->

V. Solución Numérica de Ecuaciones No Lineales
   Método de Bisección. Método de Punto Fijo (aproximaciones sucesivas). Método de Punto Fijo
   Sistemático. Método de Newton-Raphson. Generalización de los Métodos de Punto Fijo y Newton para
   resolver sistemas de ecuaciones no lineales. Métodos de Newton Modificado y Quasi-Newton.

   VI. Solución Numérica de Ecuaciones Diferenciales en Derivadas Parciales (EDDP)
   Ecuaciones Diferenciales en Derivadas Parciales frecuentemente utilizadas para modelar problemas de
   Ingeniería. Problemas de distribución de temperaturas, de flujo de calor, de difusión, de cuerdas
   vibrantes, etc. EDDP Elípticas, Parabólicas e Hiperbólicas. Conceptos generales de los métodos de
   resolución basados en diferencias finitas. Método de Diferencias Finitas para resolver Sistemas de
   Ecuaciones Diferenciales en Derivadas Parciales. Método Explícito. Método implícito o Crank-
   Nicolson.

   VII. Aproximación de Funciones e Integración Numérica
   Aproximación de funciones. Funciones aproximantes. Criterios de aproximación. Aproximación por
   Interpolación. Interpolación polinómica. Error en la interpolación. Polinomio de Lagrange para puntos
   equiespaciados o no. Polinomio interpolante de Newton expresado con diferencias finitas: ascendentes,
   descendentes y divididas. Interpolación segmentada. Polinomios de Splines Cúbicos. Polinomios de
   aproximación mínimo-cuadrática.
   Aproximación a integrales definidas: fórmulas de Newton-Cotes. Método de Trapecios. Métodos de ⅓
   y ⅜ de Simpson. Fórmulas simples y compuestas. Método de Romberg.


3. Descripción de las Actividades de Aprendizaje.

          a) Clases teóricas impartidas mediante el uso de medios audiovisuales y recursos de
             motivación para las diversas especialidades.

          b) Resolución de guías de trabajos prácticos y problemas propuestos.

          c) Programación de los algoritmos y métodos de resolución numérica en un lenguaje de alto
             nivel especialmente diseñado para procesamiento numérico.

             El análisis del comportamiento de los métodos numéricos cobra importancia al resolver
             problemas reales de Ingeniería. La solución de estos problemas requiere generalmente del
             cálculo reiterado de cientos o miles de iteraciones, lo que evidentemente es inviable de
             realizar a mano. Por esta razón, para poder comprender el funcionamiento interno de los
             métodos y comprobar sus ventajas y limitaciones es necesario poseer conocimientos básicos
             de programación en algún lenguaje imperativo de alto nivel.

             En el caso particular de esta asignatura se ha elegido utilizar el lenguaje de programación
             FORTRAN en una de sus versiones más recientes (ISO/IEC 1539-1:2010) por varios
             motivos. En primer lugar porque se trata de un lenguaje especialmente desarrollado para
             realizar cálculos numéricos. Por ejemplo, a diferencia de otros lenguajes de programación
             FORTRAN posee tipos de datos intrínsecos para representar números complejos lo que
             significa que las operaciones sobre estos datos son realizadas por el mismo lenguaje en
             forma totalmente transparente para el usuario/programador. Además se trata de un lenguaje
             optimizado para el procesamiento numérico sobre todo en lo que se refiere a operaciones de
             álgebra lineal y cálculos con vectores y matrices en forma nativa.

             En segundo lugar, dado que la finalidad de esta asignatura no es enseñar a programar, sino
             utilizar la programación como un medio para comprender el funcionamiento interno de los
             algoritmos, se hace necesario aprovechar los conocimientos de programación en lenguaje
             PASCAL adquiridos en asignaturas previas. En este sentido ambos lenguajes responden al
             mismo paradigma de programación y sólo se diferencian en cuestiones sintácticas menores.

---

<!-- Page 3 -->

Por último, ya que se trata de un lenguaje de programación estándar, existen en la actualidad
             múltiples versiones de diferentes fabricantes que pueden utilizarse tanto en computadoras
             personales como en mainframes, ya sea bajo licencia de sistemas privativos o en versiones
             de software libre y gratuito.

             En el caso de esta asignatura en particular se decidió utilizar una versión libre desarrollada
             por el proyecto GNU auspiciado por la Free Software Foundation conocida como
             GNU/Fortran, cuya versión actualmente disponible se corresponde con el estándar ISO/IEC
             1539-1:2010 del lenguaje FORTRAN, en conjunto con librerías especializadas de Álgebra
             Lineal como BLAS y LAPACK, como una forma de brindar a los estudiantes herramientas
             de calidad que pueden obtenerse libremente y en forma legal y gratuita.

          d) Realización de un trabajo final en equipos conformados por tres estudiantes sobre un tema
             propuesto por ellos, preferentemente de su especialidad y aceptado por la cátedra con las
             modificaciones y agregados que se considere convenientes.

             El objetivo de este trabajo es la integración de la implementación en un lenguaje de
             programación de los métodos numéricos y su aplicación para la resolución del problema
             propuesto. Esta metodología, que se comenzó a aplicar en forma experimental a partir de
             año 2004 y que luego fue consolidada a partir del año 2006 ha dado un resultado muy
             satisfactorio, ya que ha permitido la integración de los contenidos de la asignatura junto con
             la problemática proveniente de otras asignaturas correspondientes a cada especialidad.

             En este sentido, se considera que la enseñanza de la asignatura debe estar fuertemente
             centrada en la relación existente entre los problemas reales de Ingeniería, sobre todo
             aquellos que no poseen una solución analítica, y los métodos que permiten su resolución
             numérica.


5. Bibliografía Básica

   Análisis Numérico. Burden, Richard L. - Faires, J. Douglas. Editorial Paraninfo. 9na. Edición. (2011)
   ISBN: 978-607-481-663-1

   Análisis Numérico. Sauer, Timothy. Editorial Pearson. 2da. Edición. (2013) ISBN: 978-607-32-2060-1

   Métodos Numéricos y Computación. Cheney, Ward - Kincaid, David. Editorial Cengage Learning.
   6ta. Edición. ( 2011) ISBN: 978-0-495-11475-8

   Advanced Engineering Mathematics Kreyszig, Erwin. Editorial John Wiley & Son. 10ma. Edición.
   (2011) ISBN: 978-0-470-64613-7

   Numerical Methods for Engineers. Chapra, Steven C. - Canale, Raimond. Editorial McGraw Hill.
   (2010) ISBN: 978–0–07–340106–5

   Análisis Numérico con Aplicaciones. Gerald, Curtis F. - Wheatley, Patrick O. Editorial Prentice Hall.
   6ta. Edición (2000) ISBN: 968-444-393-5

   Métodos Numéricos Aplicados a la Ingeniería. Nieves Hurtado, Antonio - Dominguez, Federico C.
   Editorial CECSA. 2da. Edición (2002) ISBN: 97024-0258-1

   Apunte de Cátedra de Análisis Numérico para Ingeniería Huapaya, C. R. - Lizarralde, F. A.
   Facultad de Ingeniería – U.N.M.d.P. (2017)

---

<!-- Page 4 -->

6. Bibliografía Complementaria

  Numerical Methods for Engineers and Scientists. Hoffman, Joe D. - Frankel, Steven. Editorial
  McGraw Hill. 2da. Edición. (2001) ISBN: 0-8247-0443-6

  Análisis Numérico. González, Hernán. Editorial Nueva Librería. 2da. Edición. (2011) ISBN: 978-987-
  1104-90-1

  Análisis Numérico. Un enfoque práctico. Maron, Melvin J. - López, Robert J. Editorial CECSA. 3ra.
  Edición (2001) ISBN: 978-968-261251-0

  Applied Numerical Methods for Engineers Akay, Terrence Editorial John Wiley & Son. 2da. Edición
  (1999) ISBN: 978-0-471-57523-8

  Métodos Numéricos Aplicados con Software. Nakamura, Soichiro. Editorial Prentice Hall. (1992)
  ISBN: 968-880-263-8

  Modern Fortran: Style and Usage. Clerman, Norman S. - Spector, Walter . Editorial Cambridge
  University Press. (2012). ISBN: 978-0-521-73052-5

  Fortran 95/2003 for Scientists & Engineers. Chapman, Stephen. 3ra. Edición. Editorial McGraw Hill.
  (2007) ISBN: 978-0073191577

  Fortran 90/95 Explained. Metcalf, Michael - Reid, John. Editorial Oxford University Press. 2da.
  Edición (2002) ISBN: 0-19-850558-2

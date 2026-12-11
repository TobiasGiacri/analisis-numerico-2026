<!-- Source: SEL_General.pdf -->

<!-- Page 1 -->

,'.,.




Bolet..tn         de- Matemat.ic.a,.6
               ...-             ..
VoL       XI          (1977),        pag.6.       1-22




           .
          METODOS               ITERATIVOS
                                 .
                                                     PARA LA SOLUCION             DE UN
                        SISTEMA            DE ECUACIONES            LINEALES




                                                     por


                                            Jul io       C. Diaz




Sumario.

En este               articulo         se presenta           una        introducci6n       a los
Mitodos               Iterativospara                 la soluci6n           de   Sistemas      de
Ecuaciones                Lineales.           Se da la descripci6n                 de   los
metodos               de Gauss-Seidel,                   Jacobi     y    S.O.R.    Se prueba
la convergencia                       de    los    metodos         asumiendo      ciertas
propiedades                 de       los    sistemas.        Se comparan          los   distin-
tos metodos                 en su eficiencia                 y en su utilizaci6n               de
memoria.



1.        Introducci6n.

Dado        el sistema                de ecuaciones               lineales      representado

                                                                                                   1

---

<!-- Page 2 -->

AX   = b ,                                (1.1)



donde     A        es una matriz         nxn    y       b     un vector       de n
componentes,          el problema         de encontrar             un vector        X
que satlsfaga          (1.1)' 10 atacaremos                 pormedio        de mi-
todos    iterativos.


Cuando        A     es no singular,         los,metodos             descritos
aqui pueden          adaptarse       para dar algoritmos               para cal-
cular aproximadamente                   A-I, la inver sa de A.                Sin
embargo,          queremos    hacer enfasis             en que en la mayor
parte de las aplicaciones                  el calculo          de     A-I     es
innecesario          y consume       tiempo exageradamente.                  Si se
desea unicamente             la soluci6n        de (1.1) los metodos
expuestos          aqul seran mas rapidos,                  y por 10 tanto
mas baratos,          que primero         calcular           A-I     y luego
formar        A-lb.


El metoda          mas conocido         y estudiado          para la soluci6n
de (1.1) es el metodo                sistematico            de eliminaci6n          de'
Gauss,    ver        ~],     ~].    La eliminaci6n            gaussiana       con-
siste en factorizar                la matriz        A    = LV       en una ma-
triz     L        triangular       inferior     y una matriz            V     tri-
angular       superior.       Sin emhargo,          cuando         los sistemas
lineales          sdn de un orden muy grande,                   las matrices
son en general             dispersas      (cuando muy pocos de los
elementos          no son cero).         Por ejemplo,           la soluci6n
de un problema             de Ecuaciones        Diferenciales           puede
ser aproximada             por medio      de Ecuaciones             de Diferen-

2

---

<!-- Page 3 -->

cias    Finitas    sobre una red de digamos            5.000 puntos.
La matriz    correspondiente            es de 6rden 5.000~S.000;
perc solamente         hay 25.000 de ellos diferentes                a ce-
roo Con este tipo de mQtriz                 laeliminacion      de Gauss
tiene una desventaja            impresionante      pues cambia mu-
chos -de 16s elementos           cero en elementos        que no son
cero. En el ejedplo de arriba,el                  ustiirio de elimi-
naci6n gaussiana         tieneque          contentarse -con reservar
m&s de 100.000 elementos.               En contraste .con la eli-
minaci6n    gaussiana      los m'todos         i~erativos,     como ve-
r~mos,    hacen u~o solamented~               la matriz original,
y entonces       s~ conservan         las propiedades     de la ma-
triz a traves del proceso.


La clase de metodos         que nos interesa          aqu1 se obtie-
ne sepa~and9       0   dividierido la matriz          A     en dos par-
tes como sigue:


                                                                    (1. 2)



donde     M Y N     son matrices           de dimensi6n     nxn.


Definimos    una sucesi6n         de vectores       x(m},     por msdio
de las ecuaciones


                                       m    = 0,1,2, ... ,          (1. 3)



donde     X(o}    debe especificarse            inicialmente.        Usual-
mente se requiere         que     M     tenga una inversa          facil-
mente calculable;         claro esta, si 1a sucesi6n                de
                                                                             3

---

<!-- Page 4 -->

vectores       asi definida     converge,               el limite         ser§ una
solucion       de (1.1).


Los ejemplos         m§s comunes         de separaci6n              son:


(i)      El m~todo      de Jacobi            0 m~todo           de desplazamien-
         to simult§neos,

(ii)     E1 m~todo      de Gauss-Seidel                 0   m~todo       de despla-
         zamientos      sucesivos,

(iii) El m~todo         de sobre relajacion                      sucesiva     0 S.D.
         R. (Succesive         Over Relaxation),


los cuales       se pueden     describir               como sigue:


En el caso del m&todo            de Jacobi,                 D    denota    la ma-
triz diagonal         cuya diagonal              es la de          A     y se toma


                        M   = D ,                                             (1. 4)



                        N   = D -    A       ,



luego,    en este caso, cada paso de la iteracion                                 en
(1.3) solo necesita            la solucion              de un sistema            dia-
gonal de ecuaciones.            Obviamente              una condicion            nece-
saria para que esto funcione                         es que       a .. ~ O.
                                                                   11



En el m~todo         de Gauss-Seidel,                 se escribe
A   = D + E + F        donde     E       y       F     son matrices         trian-
gulares    estrictamente         inferior             y superior          respecti~
vamente    y     0    es la diagonal             mencionada             antes.

4

---

<!-- Page 5 -->

Entonces          se toma


                             M    = D + E ,                                  (1. 5)



                             N    = -    F   ,



en este caso un sistema de matrices                             triangulares     es
todo 10 que hay que resolver                        en cada iteracion.


En el tercer metodo                 introducimos          un parametro       nume-
rico     w,           parametro         de relajacion          como sigue:


                  M   = w1 (D + wE)                                          (1.6)


                  N   = w1 «1      - w) D - wF)


ya que        M       sigue siendo una matriz triangular                     infe-
rior, el sistema que hay que resolver                             en .cada ite-
racion    es un sistema                 triangular.


Observamos            que para el valor              w   = 1     se obtiene    el
metodo de Gauss-Seidel.


2.     Convergencia.

Antes de proseguir                debemos         determinar      condiciones
bajo las cUQ1es              las sucesiones              X(m), dadas por las
separaciones            de    A     descritas        en 1., convergen.         En
general,      de (103) podemos                   observar   que


                                                                                    5

---

<!-- Page 6 -->

m     >-- 0   (2.1)



Definamos


                      (m)
                  e         = X(m) - x ,             m ~ 0        ,       (2.2)


                                                      (m)
donde   X       es una solucion         de (1.1 ) y e     es e1
vector de error asociado               con  X(m) . Dado que



                             MX   =   NX   + d   ,



tenemos:




Si definimos


                              B   = M -1N,

obtenemos


            e
                (m)
                                      - ...-            e
                                                            (0)




Luego 1a sucesion           de vectores          im)            satisface




6

---

<!-- Page 7 -->

1 im        X (rn )       = X    ,
                                     n-+<Xl




si Y solo           s1   ,



                                                                    ° ,

donde     los       limites        son     tornados en cada                componente.
Luegolo            que buscamos            son         condiciones         que    aseguren
que


                                                       (0)
                                                   e            = o ,

                                                       (0)
para     todos       los vectores                  e           ,10 cual     es equiva-
lente     a determinar              cuando



                                                           = °
                                                      m
                                         lim       B
                                         m-+oo



donde      0       es la matriz               nula.


Para     esto      definimos         el       radio            espectral     peA)    de una
matriz         A     como     el mAximo                de los valores            absolutos
de los     valores           propios          de          A,    0    sea
                               I




 p (A)    = max { p\ I             3x#           0,        AX    = AX} = maxlAI
                                                                            AEa(A)
                                                                                             7

---

<!-- Page 8 -->

Con esta definicion                        podemos     enunciar        el siguiente
teorema.


Teorema          I,       Sea        A     una matriz        cuadrada          cua1quiera,
entonces              1 im Ar        = 0,        si y s610     s l,        p(A)      < 1.
                      r-+co


Demostracion.                    (-+).            Asumamos     que         IA I ~ 1           pa-
                                                                                r
ra todo valor propio                            A de A. Entonces               A     ~ 0
puesto          que si          AX       = AX     entonces      ArX        = ArX        (r     =
1,2, .•. ). El cual no tiende                          a cero cuando                 r-+co,


(4==)       :    S1      A      tiene valores           propios        distintos              en-
tonces          existe una matriz                  no singular             P       tal que




El caso en que                   A       no tiene valores             propios         distin-
tos, puede encontrarse                           en Varga     [3).


3.      Teoremas              de Gersgorin.

Los siguientes                  dos teoremas          de gran simplicidad,
que casi nunca                  se incluyen          en cursos         de Algebra              Li-
neal, son muy utiles                        para estimar        el radio espec-
tral de una matriz.


Teorema          2.      (Teorema           del    circulo     de Gersgorin).
Sea     A       = (a ..
                     IJ
                        )        una      matriz     compleja         de       nxn      y     sea

8

---

<!-- Page 9 -->

n
                     A. =
                         J               L      I a .. 1
                                                     1J
                                                                     1 ~     i ~ n
                                        j=l
                                        jjl!i
Entonees,           todos               los valores                 propios       A     de          A       es-
             .
tan en 1a union
                             ...
                                        de los discos.


        D.    = {z liz                  - a .. 1 .~           A.}
         1                                  1J                 J


Demostracion.                       Sea       A E O(A)                Y sea       X     un vector
propio        de     A             correspondiente                    a A. Normalizamos                       X
de forma           tal que                    max Ix.1               = 1.       Luego
                                             l~i~n   J.


                                                 n
         (A         a .. ) x. =
                     J.J    J.                   L        a .. X.
                                                           J.J
                                                                               1 4t    i ~ n            ,
                                              j=l                J
                                              j#i

en particular                      si    Ix r I = 1,                entonces


                                    n                                  n
  IA -            rr I ~ L                                             L
              a                                                                             A
                                                                                                r
                                   j=l                                j=l
                                   jjl!r                              j #r


luego         A ED.                     Ya 'que           A        era arbitrario,              se con-
                      r
cluye        que todos                  los valores                 propios     de      A       estan         en
la union           de los discos.



Antes        de presentar                    el segundo               teorema         de Gersgorin

                                                                                                              9

---

<!-- Page 10 -->

debemos         definir               el concepto                       de irreducibilidad.              De-
cimos     que una matriz                               A   es                :educ i b 1e si existe
una matriz               de permutacion                             P       tal que




donde      Bye                      son matrices                    cuadradas.               Si tal matriz
P     no existe,                    se dice            que la matriz                    es irreducible.
Una matriz               de permutacion                     ,es,una matriz                     que consta
de ceros         y       unos,         con exactamente                             un elemento      no nu-
10    en cada            fila         0    columna.


Teorema         3.           (Segundo              Teorema                  de Gersgorin).          Supon-
gamos     que            A     =     (a .. )
                                          1 J
                                                       es una matriz                    irreducible      y
que    un valor                propio              A       de           A     es un punto         de fron-
                                                                                   n
tera    de la union                       de los discos
                                                                               •
                                                                                U 1 D •• I
                                                                                                Entonces,
                                                                               1=




                 IA          - a ~..) 1         = A.1.

La demostracion                       la puede              encontrar                  el lector    en
Varga     [3J.


Una matriz'se                       dice        de diagonal                   estrictamente         domi-
nante     si

                               n
       I a.·1
          ~J
                     >         I I a.~J·1                       i       = 1,2, •..,n                (3.1)
                             j=l
                             jr/i

10

---

<!-- Page 11 -->

Ahora     podemos           establecer                  las      siguientes         consecuen-
cias    directas            del       teorema            del      clrculo         de Gersgorin
y de esta          definicion.                  Primero           una    proposicion               que
nos    ayudar&       aestablecer                        una      propiedad         suficiente
para    que    los metodos                   de Jacobi             y Gauss-Seidel                  con-
verjan.


Proposici6n.                 Si       A      es una matriz                 compleja           de dia-
gonal     estrictamente                   dom.inante,              entonces             A     es       no
singular       y    los elementos                       diagonales           de     A        no son
cero.


Demostracion.                 Si los            elementos            de la matriz                  A
satisfacen          (3.1), entonces                         por    el teorema               del
c1rculo       de Gersgorin                   los        valores          propios        son       dis-
tintos       de cero.


Y segundo,          un teorema                  que      establece           una    propiedad
suficiente          para          que      el metodo              de Jacobi         converja.


Teorema       4.        Si        A       es de diagonal                  estrictamente                    do-
minante,       el metodo                  de Jacobi              converge.


Demostracion.                 De las            ecuaciones               (1.3), (1.4)                  y
(2.2)     tenemos



                            (k+l)                   -1                       (k)
                        e                 = -       D       (E   + F) e


                        -1
Sea      G   = -    D        (E       + F)      ,       G        (g .. ) •
                                                                    l]
                                                                              Entonces


                                                                                                           11

---

<!-- Page 12 -->

a ..
         g ..
          ~~
             = 0 ,                 g ..
                                     ~J
                                            = - ~a ..                para           i ; j
                                                        ~~

            n
                      a ..
Pero        L         ~       < 1 , puesto                   que         A     es de diagon';ll
          j=l         a ..
                        ~~
          j;i
estrictamente                dominante;               luego



                                            n
                              A.~ =         L     Ig.·1
                                                    ~J
                                                                  < 1 ,
                                          j=l
                                          j;j


entonces             peG)     < 1         por     el     teorema              del       circul0       de
Gersgorin.            Finalmente                con    la ayuda               de la propos i-
cion     establecemos                 el siguiente                 teorema.


Teorema         5.     Si      A       es       de diagonal                  estrictamente             do-
minante.        el metodo              de Gauss-Seidel                        converge.


Demostracion.                De       (1.5)       vemos           que        en este       caso       de-
bemos     probar         que          P(L )       < 1            donde
                                         1




Observamos           que       (D + E)-l                existe           puesto           que
a .. 1 0 para cada    i por                             la Proposicion.                     Tomemos
 ~~
X 1 0 un vector   propio de                                  L      correspondiente                    a
                                                              1
un valor        propio            A   £     a(L ).           Esto       es      L       X = AX    •
                                               1                                    1
Luego,

12

---

<!-- Page 13 -->

· __ [A (D + E)            + F]      X   = 0 •

Asumamos       que    IAI ~ 1,             entonces




ya que     A     es de diagonal                 estrictamente          dominante
y    IAI ~ 1     no es dificil mostrar                        que D + E +    A-IF
tambien    es de diagonal                 estrictamente           dominante;
luego, por la proposicion,                           D + E + A-IF         es no
singular.       Entonces        X        = 0        10 cual es una contra-
diccion.       Entonces        rAI       < 1,         A   E cr(L ).
                                                                 l


40    Comparacion       de los metodos                    de Jacobi y de Gauss
      Seidel.

Mirando    a las ecuaciones                    (1.4) observamos           que el
metodo    de Jacobi,       componente                 por componente,        con-
siste en la iteracion


                                     n                d.
            X~k+l) =                      aij X~k) + __ J             ,
             ~
                           -         L    a .. J     a ..
                                                                 ~~
                                                                             (4.1)
                                j=l            ~~
                                j#i


                               i :::1,2,ooo,n,                k ~ 00



Observamos      que en el metodo de Jacobi uno debe
usar todas las componentes                          del vector        X(k) mien-

                                                                                    13

---

<!-- Page 14 -->

tras calcula      las componentes                 del vector      x(k+l)o
Intuitivamente,      parecer1a                 m&s atractivo    usar los
Gltimos    estimativos         de las, componentes             en todas
lo~    ~~l~ulos    sucesivos,              ~sto da origen al siguien-
te metodo.


                      i-l
                                  -. X(,k+l)
                          L      a ..
                                   ~J
                                           o·

                                           ]
                      j=l
                                                                          (4.2)
                      n                 ( k)
                                                        i=1,2, ••n,       k    ~ 0
                      L         a .. X •
                                 ~J     ]
                                             +d .,
                                                .~
                   j-i+l


Pero el metodo       descrito           en (4.2) no es otro que una
descripcion     componente            por componente        del metodo             de
Gauss-Seidel      dado por (1.5). Luego el metodo                     de
Gauss-Seidel      tiene la ventaja                  sobre el metodo       de
Jacobi    de que no requiere                    que sirnult&neamente se
guarde    en memoria          las dos aproximaciones               X~k)        y
                                                                    ~
X~k+l)     durante    el curso del c~lculo.
 ~

Lo anterior     nos da un criteria                   de cornparacion desde
el punta de vista de economia                       de memoria;    ahora
queremos    comparar          la efectividad           de los metodos
ite~ativos     con respecto             a convergencia         y para esto
introducimos      el concepto              de ~ata     de convergencia
R(H)     para un metodo          cuya rnatriz de iteracion                es H
dado por


                  R(H)        = - log p(H)

14

---

<!-- Page 15 -->

La utilidad            de la rata           de convergencia                proviene            de
que    se puede         demostrar           que    el numero             de iteracio-
nes    necesarias            para     reducir          un error          inicial         por
un factor         prescrito           es inversamente                proporcional                  a
la rata         de convergencia;                 ver    [3J.    Claramente               a me-
nor    radio      espectral           mayor       rata    de convergencia.
Luego,     si      H     depende           de un parametro                 w, este            se
escogera         de tal       forma        que     p{A{w»            se minimice.


En los     casos        de importancia                 practica,          se puede            mos-
trar    que      el metodo           de Gauss-Seidel             converge               mas    ra-
pidamente         que    el metodo             de Jacobi.        Por       ejempl0,
cuando     una matriz              es de diagonal              estrictamente                  do-
minante.         Tambien          se puede        demostrar          que       en ciertos
casos     esos     metodos           son    ambos       convergentes               0 ambos
divergentes.



5.     5.0.R.

El tercero         de los          metodos        descritos          en        1    esta       re-
lacionado         al metodo           de Gauss-Seidel.                   5i definimos
-(k)
X        promedio            de


                        i-I                               n
                                                                           (k)
                                  a. oX~k+l)       _
                         L          1. J J
                                                          L      a   0  oX
                                                                     1. J
                                                                           0


                                                                           J
                                                                                    + do,1.
                        j=l                             j=i+l


                                                                                         ( 5'.1)



                                                 i ': 1,2,. ••. ,n         ,       k 7 0,



y luego       aplicamos            un factor           de relajacion                w     en

                                                                                               15

---

<!-- Page 16 -->

la siguiente         forma:


        X~k+l)=      X~k) + w {X~k+l) _ X~k)} =
            1         1               1  1

                                                                   ( 5 • 2)

                          = (1   - w)X~k) + wX~k+l)
                                          1        1




combinando         (5.1) y (5.2) en una sola ecuacion,                ob-
tenemos:


(0 + wF)X(k+l)         = {(I - w)O - wF} X(k)+ wd,                 ( 5 • 3)


                                                       k ~ 0,



que es el metodo          de sobre relajacion           sucesiva
(S.O.R)         el cual requiere      guardar     en memoria     un so-
lo vector         de aproximacion         en el curso del Calculo.


La ecuacion         (5.3) se puede reescribir            como




donde                     y                       La matriz     de ite-
racion       del metodo       S.O.R   L       esta dada por
                                          w



        L
         w
                = (1 - wL)-l{(l       - w)I + wU}.                 (5.4)




16

---

<!-- Page 17 -->

Notemos            que       w    = 1        da el mitodo                         de Gauss-Seidel,
como         era de         esperarse             a pa~tir                   de    (5.2).


E1 factor               de relajacion                      w        se debe          escoger        de       tal
forma            que    acelere         la convergencia,                            luego        se ha de
escoger            en tal         forma          que       minimice                 p(L)          como       fun-
                                                                                           w
cion         de        w.    El    siguiente                   teorema             nos da una           idea
de donde               buscar      ese minimo.



Teorema            6.       (Kahan) .             Si           Lw           esta    definida        como
en      (5,4),          entonces



                                   p(L
                                         w
                                             )    ~    Iw - 11

con      igualdad            solamente                si       todos          los valores           propios
de       L
             w
                   tienen         modulo          Iw - II.

Demostracion.                     Sea     <POd = det(AI - Lw ), el polino-
mio      caracterlstico                  de   L·
                                               w'
                                                  ya que L   es estricta-
                                                                                    -1
mente            triangular         inferior,                      (I - wL)                    existe    y
d e t I I - wL)             = 1.        Luego



<P(A)        = det(I         - wL)       det(AI                - L )
                                                                        w
                                                                              =

             = det[(1            - wL)       (I - L
                                                               w
                                                                   )J

             = det[(I            - wL)       (I-(I             - wL)-l{(l                - w)I     + wU})]


             = det[A(I            - wL)          - (I - w)I                   - wU]



                                                                                                              17

---

<!-- Page 18 -->

= det [A(I - wL) - (I - w ) I - wU]

               = det[(w + A - I)                      I - w(AL   + U)]


Pero

                                                n
                              4>(1..)       =   n
                                                i=l
                                                      (A - A.)
                                                            ~

luego



4>(0)       = (_l)n   r-r
                      i= 1
                          n
                                   A.
                                        ~
                                            = det«w      - 1) I - wU)       = (w - l)n

de donde




con igua1dad          s01amente                 si todos    los valores          propios
de      L
         w
               tienen         modulo            Iw - 11.   Luego debemos          buscar
el valor optimo                 en el intervalo                 (0,2).


60      Determinacion                   de parametro       optimo        Wopt"

Dada una matriz                   A         de orden n, y un entero m ~ 2,
decimos        que    A         es tridiagonal             de m bloques          si se
puede escribir                como




18

---

<!-- Page 19 -->

donde     los D.' s                son matrices           cuaaradas.       Si las ma-
                    "1
trices         D.        son diagonales              entonces       decimos       que   A
                1
es diagonalmente                       tridiagonal        de m bloques.         Por ul-
timo     se dice    que si existe una matriz de permuta-
cion      P     tal que  PApT   es diagonalmente tridiago-
nal de m bloques,                       entonces      A     tiene     la propiedad
(A) •


Ahora     podemos             enunciar        un teorema        que nos         da el va-
lor optimo          de         W        en un caso        particular.


Teorema        7.        Si        A     tiene     propiedad        (A),    A    = 0 + E
+ F,      G    = l + U                 la matriz     del metodo        de Jacobi        y

l       como    antes,             entonces
 w



                                                      2
                                                                                    (7.1)
                                   Wopt    = 1 + 11 - p{Gr

                                                                                        19

---

<!-- Page 20 -->

P(Lwopt)      = w opt - 1 .                              (7•2)



    En practica,         probab1emente           el factor        mas        importan-
 te del       uso   de    S.O.R.      es hallar         el optimo            parametro.
 Es mejor        sobreestimar          que     quedar     corto     como          10
    ilustra     la figura        1.


                         P(Lw)

                    J

              Wopt - i
                                                              I
                                                              I
                                                              I
                                                              I
                                                              I
                                                              I
                                                              I
                                                              I
                                                              I
                                                              I         •     w
                    o                        1               Wopt       2.



                                      Figura      1



7.      Comparacion         de   los    metodos.

Si una        matriz     cuadrada        A       satisface        la propiedad
 (A)    entonces




y

20

---

<!-- Page 21 -->

R(L         t) ~   2/R(L Y     ,
                        wop               l



pOI'   ejemplo,   en el caso de que              R(L )
                                                    1
                                                           = 10 -4 ,
R(L wop t) ~ 0.2,. esto es 200 veces mas rapido. POI'
10 tanto, en el caso de que A satisfaga la pro-
piedad    (A), el metodo         de S.O.R. es el mas rapido
de todos en convergeI'.



Referencias.


[i}.     Forsythe,      G., Moler C.           Computer     Solucion     of
                   Linear Algebraic             Systems.     Prentice
                   Hall, Englewood             Cliffs, N.J. (1967).

[2J.     St ewart, G.W.         Introd uct ion to l1a tr ix Compu-
                   tation.       Academic       Press,     Inc. New
                   York, N.Y. (1973).

[3J.     Varga, S.R.          Matrix    Iterative        Analysis.     Pren-
                   tice Hall, Englewood              Cliffs, N.Y.
                   (1962).




E.6ta plLe.6entac.£6n ha .6.£do .6u.6tanc.iaimente .in6iuen-
c.iada en 60ILma fj conten.£do POll "ltelLat.£ve Method.6
601L the Soiut.£on 06 Sfj.6tema 06 L.inealL Equat.£on.6".
Nota.6 de cia.6e e.6CIL.£ta~ pOll el VIL. G. Ga.£ILWeathelL
palla io.6 e.6tud.£ante.6 de ia Un.ivelL.6.idad de Kentuckfj.
                                                                         21

---

<!-- Page 22 -->

Vepahtment 06 Mathematic~
Univeh~ity 06 Kentacky
Lexington, Ky 40506




22

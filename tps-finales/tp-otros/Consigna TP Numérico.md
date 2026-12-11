<!-- Source: Consigna TP Numérico.pdf -->

<!-- Page 1 -->

Resolución de un Sistema Isostático de Viga

Resolución de un sistema isostático de viga simplemente apoyada o empotrada , y ecuación de la
elástica de la viga

El problema a resolver es, en primer instancia, la obtención de las reacciones de vinculo en los
apoyos de una viga simplemente apoyada o empotrada (según sea el caso analizado), y la ecuación
del momento aplicado a lo largo de la viga.
Luego se resolverá la ecuación de la elástica, dada por la ecuación diferencial siguiente:

                                     2                2    3 /2
                                    ∂ y Mz         ∂y
                                         =
                                    ∂ x E⋅I z
                                       2
                                              ⋅
                                                [ ( )]
                                                1+
                                                   ∂x

Entre las principales ventajas de resolver el problema numéricamente se encuentra:
- puede analizarse un patrón de momentos (Mz) definido por tramos.
- pueden analizarse vigas con sección variable (Iz)
- el problema puede resolverse sin despreciar el término (dy/dx) 2 lo cual implica que la ecuación
que se encuentra como solución es una aproximación.
Ejemplo:




Los temas que se aplicarán para la resolución del problema son:
• Métodos numéricos para PVI de segundo orden (Runge- Kutta)

Para cualquier consulta enviar mensaje a Francisco Álvarez por medio de la mensajería del
Campus

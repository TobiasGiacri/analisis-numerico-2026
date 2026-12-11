<!-- Source: PaperParalelismo.pdf -->

<!-- Page 1 -->

Analysis of a new Red-Black Ordering for Gauss-Seidel
             Smoothing in Cell-Centred Multigrid
                                         Thor Gjesdal 
                                        November, 1993

                                             Abstract
     Based on numerical experiments with a cell-centred multigrid Poisson solver in one and two
     dimensions, we propose to use Alternating Coarse-Line Zebra ordering as a robust parallel
     smoother for the 2D case. The algorithm is presented based on a heuristic discussion, and
     the convergence rates obtained with di erent smoothers are compared. Local mode analysis
     is used to estimate the smoothing factor and two-level convergence for the method.
     1991 Mathematical Subject Classi cation: 65N22, 65N55, 65Y05

1 Introduction
During the last decade and a half, there has been a steady increase in the interest of using
and developing multigrid methods for the numerical solution of partial di erential equations.
Unlike other iterative methods, multigrid algorithms o er convergence rates that are independent
of the number of grid points. This is achieved by constructing a method that consists of two
complementary components. High frequency errors are eciently reduced by a smoother, often a
traditional relaxation method, while a coarse grid correction that employs a hierarchy of coarser
grids eliminate slow error components.
    There are two ways to construct the sequence of coarse grids that are required by the coarse
grid correction. In nite-di erence discretisations are the dependent variables located in the grid
nodes. Then vertex-centred coarsening is appropriate where a coarse grid is obtained by sampling
the next ner grid at every other point. The cell-centred coarsening strategy, on the other hand,
stems from nite volume discretisations which are cell based approximations of conservation laws.
Here the coarse grid cells are obtained by lumping two-and-two ne grid cells in each direction,
such that a two-dimensional coarse grid cell will be constructed as the union of four ne grid cells.
    Traditionally the cell-centred approach was developed and applied in the eld of computational
  uid dynamics (see for example [1, 2] and [3] for applications to incompressible and compress-
ible Navier-Stokes equations respectively.) Wider interest in the method was however spurred by
Khalil and Wesseling [4, 5, 6] who showed that cell-centred multigrid is an attractive alternative
to the vertex-centred method in problems involving discontinuous di usion coecients. Recently,
Ersland and Teigland [7] applied cell-centred multigrid to simulation of practical reservoir prob-
lems involving discontinuous coecients.
    In this paper we discuss the performance of some traditional relaxation schemes used as
smoothers in a cell-centred multigrid algorithm. First a brief description of the method is given
together with convergence rates from test calculations. For the 2D Poisson equation, the line
Gauss-Seidel smoother performs signi cantly better than the Zebra scheme, something that seems
to contradict the `conventional wisdom' that red-black patterns o er superior smoothing rates.
We propose a new scheme based on red-black ordering of the coarse lines, such that lines are
   Ref. no. CMR-93-A20007. Christian Michelsen Research A/S, P.O. Box 3, N-5036 Fantoft, Norway.
phone:+47-55 57 40 40, fax: +47-55 57 40 41, e-mail: thor@cmr.no

                                                 1

---

<!-- Page 2 -->

grouped two-and-two and a sequential update is made within each coarse line. This seems to be
a robust parallel smoother. Finally, we perform a local mode analysis of a one-dimensional model
problem in order to investigate whether the observed behaviour of the di erent schemes can be
predicted by Fourier analysis.

2 Discretisation
In this section we will write the discrete equations for the two-dimensional Poisson equation
                                         r2 = f(x; y):                                         (1)
The equation is discretised by a nite-volume technique on a non-uniform cartesian grid. If we
integrate the equation over a cell, using Gauss' theorem and approximating rst derivatives with
centred di erences, we can write the equation for the interior cell (i; j) in stencil notation:
                        2                           3
                                   a(0
                                    i;j
                                       ;+1)
                        64 a(?1;0) ?a(0;0) a(+1;0) 75 i;j = xiyj fi;j ;                      (2)
                            i;j        i;j  i;j
                                     (0;?1)
                                    ai;j
where the coecients are
                         (1;0) = 2yj ;
                       ai;j                           (0;1) = 2xi ;
                                                     ai;j
                                   xi +xi1                   yj +yj1                      (3)
                            (0 ;0)   (+1;0)   (?1;0)     (0
                           ai;j = ai;j + ai;j + ai;j + ai;j;+1)   (0;?1):

Boundary conditions are implemented by the use of two boundary condition masks d and p. d has
a value of unity for the Dirichlet boundary conditions and zero otherwise, while p is equal to one
for the periodic boundary condition and zero otherwise. The combinations (d; p) = (1; 0), (0; 0)
and (0; 1) will then correspond to Dirichlet, Neumann and periodic boundaries respectively. The
coecients and the right hand side of the equation will be modi ed at the boundary:
                        2yj ;
    a1(?;j1;0) = p0;j xnx +x1       a(0 ;0)    (+1;0) (?1;0) (0;+1) (0;?1)
                                       1;j = a1;j + a1;j + ai;j + ai;j + d0;j x1 ;
                                                                                     2yj
                                                                                                (4)
                       x1yj f1;j + d0;j 2  yj
                                          x1 0;j + (1 ? d0;j )(1 ? p0;j )x(0;j );
where 0;j and x(0;j ) are the Dirichlet and Neumann boundary values respectively.

3 Multigrid method
The discretised equations are solved by a linear multigrid method (correction scheme), where the
correction equation
                                               Ae = r;                                         (5)
corresponding to the discretised equation A = b, is solved on a sequence of coarser grids. The
right-hand side in (5), r = b ? A, is called the residual.
    We use cell-centred coarsening, i.e. each coarse grid cell is constructed as the union of 2d
  ne grid cells, where d is the number of space dimensions. On the two-dimensional non-uniform
cartesian grid, the restriction and prolongation operators are de ned by area-weighted averaging
and bi-linear interpolation respectively. The coarse-grid operator is discretised according to (2,
3). Because of the nite-volume discretisation, the residuals on the coarse grid can be obtained
by simply adding the ne grid residuals
                                                           
                                 rcoarse = Rr ne = 11 11         r ne;                         (6)
                                                              ne

                                                2

---

<!-- Page 3 -->

                     
                               V3                    V4


                               V1
                                                    V2
                                                          

     Figure 1: Interpolation volume for prolongation from the ne grid to the coarse grid.

where R is the restriction operator, and the elements in the stencil correspond to the four ne-grid
points in the coarse cell. On a cartesian grid can the bilinear prolongation operator P also be
interpreted as an area-weighted interpolation, where the stencil is given by:
                                                                    
                   ne = P coarse = V + V +1 V + V VV2 VV1                 coarse             (7)
                                       1 2 3 4 4 3 coarse
where the Vi are the areas of the interpolation sub-volumes de ned in gure 1. Equation 7 can
also be used if it is necessary to take account of non-uniformity of the grid in the interpolation.
    Gauss-Seidel type line-relaxation schemes are used as smoothers in multigrid sawtooth{ and
V-cycles.

4 Smoothing
Preliminary numerical experiments with di erent smoothers show that in some cases we can obtain
signi cantly better convergence rates if we use the sequential line Gauss-Seidel ordering rather
than the parallel Zebra ordering in the relaxation. This is contrary to what we would expect
based on the smoothing factors that are found in the literature, in the 2D case the smoothing
rates of Alternating Line Gauss-Seidel and Alternating Zebra are given as ALGS = 0:149 and
AZ = 0:048 respectively. Model problem analysis of the Poisson equation on the unit square has
shown that for a vertex-centred method, the two-grid convergence factor is directly related to the
smoothing factor (Stuben and Trottenberg [8]).
    In this section we present a heuristic discussion that leads to the proposal of coarse-cell red-
black ordering as a parallel smoother for the cell-centred multigrid method. Finally we will give
experimental convergence rates for the new scheme compared to the two other schemes in both
one and two dimensions.
4.1 Coarse-cell red-black ordering
Red-black type orderings are very attractive because they o er superior smoothing rates and they
are well suited for vector and parallel computing. The restriction and prolongation operator are
both inherently parallel. Therefore, if we use a smoother with a parallel structure, we can obtain
a degree of parallel eciency in a relatively painless way. By the same argument will a sequential
smoother prove a bottleneck on parallel architectures.
   As we remarked above, the superior smoothing properties of the Zebra relaxation does not
seem to hold for our cell-centred multigrid algorithm. As a heuristic workaround, we propose to
use some other partitioning of the grid that retains a parallel structure, and at the same time
can bene t, at least locally, from the serial Gauss-Seidel ordering which appears to be good for

                                                 3

---

<!-- Page 4 -->

the cell-centered approach. In the context of multigrid methods, a natural choice seems to be to
perform a red-black ordering based on the coarse-grid lines, so that the two neighbouring lines
that make up the coarse grid line are solved in the same sweep. We name this algorithm the
Coarse-line Zebra scheme:
Algorithm 1 (x-Coarse-line zebra)
      for colour = 1; 2
            for j = 5 ? 2  colour; (4); ny ? 2
                  solve x-line # j; j + 1
          repeat
          if  j = ny ? 1; solve x-line # ny ? 1; ny
          else if  j = ny; solve x-line # ny
          fi
     repeat

A variant of this algorithm would be to solve the two adjacent lines that make up a coarse line
simultaneously with a block-version of the tridiagonal line-solver. The results we show below are
obtained by a line-by-line update within each two-line block.
4.2 Numerical experiments
As a test case, we consider the one- and two-dimensional Laplace equation with di erent boundary
conditions on the region = [0; 1]n; n = 1; 2. As smoothers we use:
     Point Gauss-Seidel (PGS), Point Red-Black (PRB) and Coarse-Cell Red-Black (CCRB) in
      the 1D case.
     Alternating line Gauss-Seidel (ALGS), Alternating Zebra (AZ) and Alternating Coarse-line
      Zebra (ACLZ) in the 2D case.
We use line-schemes in two dimensions because they are more robust in cases when a non-uniform
grid is used or with varying coecients.
    The nest grid has 64 points in each direction. The operation count is the same for all the
smoothers in each case. We can therefore compare the average residual reduction factor for the
multigrid iterations in order to get a measure for the eciency of the di erent schemes. The
average residual reduction factor, or contraction number, is:
                                               n 1=n
                                           = kkrr0kk2    ;
                                                     2
where the rn is the residual after n iterations. In all the cases the iteration started o from
random initial values and was carried out until the initial residual was reduced by a factor of
10?12.
    The results are given in tables 1{4. We note that, except for a few cases, the convergence
is slower if we use the point/line red-black ordering compared to the lexicographic and coarse
cell/line red-black orderings. The performance of the red/black and zebra relaxations also seems
to depend strongly on the cycling strategy, while the results of the lexicographic and coarse
cell/line red-black ordering seem to be more robust with respect to this.
    Calculation of test examples involving a stretched grid show the same trends. However, if
grids with rectangular cells are used, the di erence between ALGS and AZ decrease for moderate
to large values of the cell aspect ratio [9].
    To demonstrate the possible speed-up of the method on a parallel system we performed cal-
culations on a concurrent Alliant FX-8 with ve processors. The smoother was parallelised using
the appropriate compiler directives in the source code, while the rest of the program was compiled
`as is' using default optimisation options. The execution time of the program was reduced by a

                                                4

---

<!-- Page 5 -->

Table 1: Average residual reduction.              Table 2: Average residual reduction.
         1D, Dirichlet boundary conditions.                2D, Dirichlet boundary conditions.
                     V(1,0) V(0,1) V(1,1)                             V(1,0) V(0,1) V(1,1)
           PGS       0.316 0.315 0.144                       ALGS 0.070 0.089 0.026
           PRB       0.367 0.241 0.256                       AZ        0.238 0.145 0.134
           CCRB 0.291 0.279 0.108                            ACLZ 0.134 0.128 0.058
         Table 3: Average residual reduction.              Table 4: Average residual reduction.
         2D, Neumann boundary conditions.                  2D, periodic boundary conditions.
                    V(1,0) V(0,1) V(1,1)                              V(1,0) V(0,1) V(1,1)
           ALGS 0.145 0.086 0.025                            ALGS 0.079 0.097 0.030
           AZ        0.211 0.133 0.108                       AZ        0.280 0.149 0.155
           ACLZ 0.134 0.124 0.062                            ACLZ 0.146 0.136 0.074

factor of approximately 2:5 when we ran the ACLZ smoother in parallel compared to scalar exe-
cution. A similar experiment using the AZ smoother showed slightly better speed-up, especially
for small problems. The reason for this is probably that the parallelisation of the Zebra method
gives somewhat ner granularisation and this can give better load balancing on the coarser grid
levels.

5 Local mode analysis
In this section we will perform a local mode Fourier analysis of the method and the di erent
ordering strategies for the smoother. We will rst determine estimates for the smoothing rates
of the di erent relaxation methods. A striking feature of the results of the experiments in the
previous section is the relatively large discrepancy of the results for the point/line red-black
orderings. In these cases we note that there is a large di erence in the contraction numbers
depending on whether pre- or post-smoothing is employed. In order to investigate if these e ects
can also be predicted by the theory, we will perform a two-level analysis of the algorithm with
Gauss-Seidel and red-black ordering.
    The analysis of schemes that use red-black pattern orderings is complicated by the fact that
these operators do not preserve Fourier modes. The red and black steps will however be invariant
in a subspace spanned by a nite number of Fourier modes. For standard red-black and zebra
ordering the dimension of this subspace will be 2d , where d is the dimension of the problem.
    Stuben and Trottenberg [8] have performed a model problem analysis to determine the smooth-
ing properties for two-colour operators, and the convergence of two-grid algorithms that use these
as smoothers. Wesseling [10, 11] gives extensive results and details of a general smoothing analysis
for a large number of relaxation schemes. Jay Kuo and Levy [12] analyse the red-black relaxation
by expanding odd and even points in separate Fourier series. This approach has recently been
used by Yavneh [13] to perform a smoothing analysis for a variety of point and block orderings
applied to n-dimensional elliptical operators without cross-derivatives,
    For the analysis, we will consider the one-dimensional case with point schemes on an in nite
uniform grid with spacing h. We will use the cell-centred discretisation of the one-dimensional
Laplace operator which has the stencil
                                      uxx  h?1 [1; ?2; 1]uh ;                                   (8)
as the model equation.
5.1 Smoothing factors
We will rst consider the local mode smoothing properties for the various relaxation patterns.
In order to do so, we study how the relaxation method operates on the Fourier modes () =
                                                 5

---

<!-- Page 6 -->

exp[?i(j ? 1=2)], where  = h! and ! is the frequency of the mode. For the sequential Gauss-
Seidel method we then obtain the ampli cation factor and the smoothing rate:
                             Sd
                              GS = ei =(e?i ? 2); GS = 5?1=2:

The red-black ordering does not preserve modes as we remarked above. We do however know
that operating the red-black relaxation on the mode () will result in a combination of the two
harmonic modes () and ( ? ). For example will the rst (red) half-step result in
                        SR = 12 [(cos  + 1) () + i(cos  ? 1) ( ? )]:
The factor i of the mode ( ? ) comes from the translation of the grid points by half a mesh-
spacing relative to the vertex-centered grid. We will see that this seemingly minor change has a
profound e ect on the behaviour of the scheme. If we perform a similar black half-step, we nd
the ampli cation matrix:
                                  1 + cos                                
                       d       1
                       S = 2 i cos (1 ? cos )
                        RB                           ?  i cos (1 + cos )   :
                                                            1 ? cos 
The smoothing rate corresponding to this symbol is RB = 1=2. Note that a similar analysis for
a vertex-centered discretisation gives a smoothing factor of RB
                                                              v = 1=8!
    To analyse the smoothing behaviour of the coarse cell red-black ordering, we write the discre-
tised equations in the block form:
           u   0 h?1  u   0 0  u   b 
       Aj u2j2?j 1 + 0 0                  2j ?3
                                         u2j ?2 + h?1 0
                                                                     2j +1        2j ?1
                                                                   u2j +2 = b2j ; (9)
where Aj is the 2  2 matrix                              
                                     Aj = h?1 ?12 ?12 :
The block-j equation (9) can be solved exactly or approximately (by one local Gauss-Seidel
iteration) at each step. Both cases can be described by a splitting of the matrix in Aj = M ? N ,
where we take N = 0 for the exact inversion. The rst half-step of the iteration can then be
written:
             8      "            u 0          u 0#
    u 1=2 >>    1    b2   ? 1      2  ?1          2j ?2
      2j ?1
             <M  ?
                         b
                          j
                          2 j
                                 + N u2j
                                      j    ?h ?1
                                                   u2j +1
                                                          j = 2k
            =>        
      u2j    > u2j 0
             :                                            j = 2k + 1
                          u2j +1
                                                                                             (10)
If we write a Fourier mode of the error as
                                              ei 
                                    () =       1       ei(2j ?1=2);                        (11)
then we nd that the red step (10) couples the modes () and ( ? =2):
                                       i                      i 
             SR () = 21 (G + I ) e1 ei2j + 21 (G ? I ) e1 ei2j(?=2)
                       = 12 (G + I ) () + 21 (G ? I )H ( ? =2)                            (12)
where I is the 2  2 identity matrix, H = exp(i=4)diag(1; i) and G is:
                                                   e?i 0 
                                       ?1
                             G() = M N ? h     ?1                                           (13)
                                                       0 ei
                                                    6

---

<!-- Page 7 -->

Now, we choose  2 [0; =2), and write the error, ", in the four-dimensional subspace spanned by
the Fourier modes ( ? l=2); l = 0; 3:
                                                  X
                                                  3
                                           "j =         cl l :
                                                  l=0
Writing the G-matrices, Gl = G( ? l=2), we obtain the ampli cation matrix for the red half-
step:                 0 G +I                                                 1
                             0              0            0       (G3 ? I )H
              R = 21 B
                      B  (G ? I )H G1 + I
                      @ 00              (G1 ? I )H G2 + I
                                                         0            0
                                                                      0
                                                                             CC
                                                                              A           (14)
                               0            0       (G2 ? I )H G3 + I
The black half-step ampli cation matrix, B , is found by changing the sign of the elements in
the o -diagonal non-zero blocks of (14).
          B (2k + m; 2l + n) = (?1)k+l R(2k + m; 2l + n) k; l = 0 : : :3 m; n = 1; 2          (15)
    The smoothing factor for the method is then given by the spectral radius of the total ampli -
cation matrix, Sb
                  CCRB
                       = B R , projected onto the high frequency modes:
                                                         (                 )
                             = (QS b CCRB    ) = max           sup j()j ;                   (16)
                                                           2[0;=2)

where Q = diag(0; 0; I ; I ) is the projection operator and () are the eigenvalues of QSb
                                                                                              CCRB
                                                                                                     .
We obtain:
                                         CCRB
                                          exact = 1=3;
                                         CCRB
                                          gs    = 3=8;
for the algorithm with exact or approximate inversion of the 2-blocks, respectively.
    Comparing the smoothing factors for the three schemes, we see that we have CCRB < GS <
  RB
 . This con rms that the trends we observed in the calculations can be qualitatively estimated
by the Fourier smoothing analysis.
5.2 Two-level analysis
We will now consider the reduction of residuals and errors by the two-level algorithm given by pre-
smoothing, coarse-grid correction and post-smoothing. The error iteration matrix of the two-grid
algorithm is:
                                M e = Se2 (I h ? PA?H1RA)Se1 ;                               (17)
where S e denotes the error smoothing operator, R and P are the restriction and prolongation
operators, and A; AH are the discrete equations on the ne and coarse grid. 1;2 is the number
of pre- and post-smoothing sweeps respectively. Similarly, we have the residual iteration matrix
                              M r = Sr (I h ? APAH?1R)Sr ;
                                           2                           1
                                                                                                (18)
where the residual smoothing operator is S r = AS e A?1 .
    To facilitate the analysis of the transfer operators, we introduce the elementary restriction and
prolongation operators. The elementary restriction is an injection-like operator that is de ned for
cell-centred coarsening by
                              (R0 uh )((j ? 21 )2h) = uh ((2j ? 21 )h);                         (19)

                                                   7

---

<!-- Page 8 -->

and the elementary prolongation is:
                                               u ((k ? 1 )2h); j = 2k
                    (P 0 u2h)((j ? 21 )h) =      2h         2                                 (20)
                                                0;                     j = 2k + 1
The one-dimensional cell-centred averaging and interpolation operators corresponding to eqs. (6,
7) can then conveniently be written as a combination of these operators and a grid function acting
on the ne grid.
                                  R = R0[1; 1; 0]h;                                           (21)
                                  P = [ 14 ; 43 ; 34 ; 41 ; 0]h P 0:                          (22)
  To nd the Fourier representations of the di erent operators and the two-grid ampli cation
matrix, we de ne the Fourier transform of a discrete function, uh 2 L2h , on the cell-centred grid:
                                     X ?i(j?1=2)h!
                          uch = ph      e             uh ((j ? 1=2)h);                         (23)
                                  2 j
where the frequency can be represented on the h-grid: ! 2 Th = [?=h; =h).
    The matrices corresponding to the discretised equations, AandAH , are both Toeplitz opera-
tors, that is they have both constant stencils, with Fourier symbols:
                                       2                         2
                       Ab () = ? 4 sinh =2 ; AdH () = ? 2 sinh  ;  = h!:             (24)
Using equations (19,20,23), we obtain the Fourier transforms of the elementary transfer opera-
tors (cf. Hemker [14], Molenaar [15]):
                                                         X ?ip=2
                              Rd
                               0uh () = ei=2      e      uch ( ? p);                      (25)
                                              p=0;1
                       Pd
                        0u2h ( ? p) = 12 e?i(?p)=2ud
                                                       2h ():                               (26)
Equation (25) shows that the restriction operation aliases high and low frequencies. In both of
the above equations, we therefore have  2 hT2h = [?=2; =2). Because of the aliasing, we will
write the Fourier transform of a uh -grid-function as a vector with components from the harmonic
modes (;  ? ) where  2 hT2h . From equations (21) and (25), we nd that the Fourier transform
of the restriction can be written as the 1  2 matrix:
                                    b = 2(cos =2; sin=2):
                                    R()                                                    (27)
Similarly, we obtain the symbol for the prolongation written as the 2  1 vector
                                           3=2 + 3 cos =2 
                             bP() = e?i cossin 3=2 ? 3 sin =2 :                         (28)
                                      4
Combining these results with the symbols of the relaxation operators, the two-level ampli cation
matrices are obtained for sequential and red-black smoothing. We consider the spectral radius
and the spectral norm of the two-grid operator M c,
                                                      
                                  c
                                (M ) = max sup j()j
                                        q H2hT h           2

                                 c ks = (M
                                kM         c Mc ):
By evaluating the eigenvalues of the two-level ampli cation matrix, we nd (Me ) = (Mr ).
The spectral radii are given in Table 5. In all the cases are the spectral radii bounded below
                                                     8

---

<!-- Page 9 -->

Table 5: Spectral radius of the residual ampli cation matrix for the two-grid algorithm.
                                       2G(1,0) 2G(0,1) 2G(1,1)
                               PGS 0.48           0.48      0.35
                               PRB 0.59           0.59      0.39

    Table 6: Spectral norm of the residual ampli cation matrix for the two-grid algorithm.
                                     2G(1,0) 2G(0,1) 2G(1,1)
                             PGS 0.70            0.70     0.36
                             PRB 0.80            1.00     0.44


unity so that the convergence of the method is assured. In some cases the spectral norm of the
error ampli cation matrix becomes unbounded when  = 0 and this indicates that some error
components may be blown up in the rst iterations. In practice will however the  = 0-mode
be excluded from the error by boundary conditions or a global constraint on the solution. The
norms of the residual iteration matrices are all bounded (Table 6), and we note that this norm is
somewhat larger for the (1,0)-cycle than for the (0,1)-cycle. Thus may the di erence we noticed
between these cycles in the numerical experiments indeed be predicted, at least in part, by this
analysis.

6 Conclusions
By a local mode analysis we have shown that the proposed coarse cell red-black ordering is
indeed an ecient smoother for the cell-centred multigrid algorithm. The translation of the grid
points relative to the vertex-centred grid changes the Fourier symbol of the standard red-black
ordering and, as a consequence, the smoothing rate of this scheme deteriorates in the cell-centred
algorithm. The results of the two-level analysis is not conclusive, but the norms of the two-grid
operator con rm that Gauss-Seidel relaxation is a more ecient smoother than the red-black
scheme for cell-centred multigrid. Furthermore, the spectral norm of the residual ampli cation
matrix can indicate that post-smoothing is more ecient than pre-smoothing when we use the
red-black relaxation as a smoother. Thus do the results of the analysis agree qualitatively with
the observed behaviour of the algorithm. However, in all the cases does the prediction of the
analysis overestimate the convergence factors of the method.
Acknowledgements
I thank professors Carlo Benocci and Herman Deconinck for their help during the rst part of this work.
Furthermore, professor Pieter W. Hemker for excellent advice and for pointing out the way forward at a
crucial time, and my colleague Dr. Rune Teigland for valuable suggestions and discussions.
This work was supported by the Research Council of Norway through grants no. ST.30.100.221747 (NATO
Science Fellowship) and ST.10.12.222076.

References
 [1] S. P. Vanka. Block-implicit multigrid solution of navier-stokes equations in primitive vari-
     ables. Journal of Computational Physics, 65:138{158, 1985.



                                                  9

---

<!-- Page 10 -->

[2] C. Becker, J. H. Ferziger, M. Peric, and G. Scheurer. Finite volume multigrid solutions
     of the two-dimensional incompressible Navier-Stokes equations. Notes on Numerical Fluid
     Mechanics, 23:37{47, 1988.
 [3] B. Koren. Multigrid and defect correction for the steady Navier-Stokes equations, application
     to aerodynamics, volume 74 of CWI Tracts. CWI, Amsterdam, 1991.
 [4] P. Wesseling. Cell-centered multigrid for interface problems. In S. F. McCormick, editor,
     Multigrid Methods: Theory, applications, and supercomputing., volume 110 of Lecture Notes
     in Pure and Applied Mathematics, pages 631{641. Marcel Dekker Inc., 1988.
 [5] M. Khalil. Analysis of Linear Multigrid Methods for Elliptic Di erential Equations with
     Discontinuous and Anisotropic Coecients. Ph.D. thesis, Delft University of Technology,
     1989.
 [6] M. Khalil and P. Wesseling. Vertex-centered and cell-centered multigrid for interface prob-
     lems. Journal of Computational Physics, 98:1{10, 1992.
 [7] B. G. Ersland and R. Teigland. Comparison of two cell-centered multigrid schemes for prob-
     lems with discontinuous coecients. Numerical Methods for Partial Di erential Equations,
     9:265{283, 1993.
 [8] K. Stuben and U. Trottenberg. Multigrid methods: Fundamental algorithms, model problem
     analysis and applications. In W. Hackbusch and U. Trottenberg, editors, Multigrid Methods,
     number 960 in Lecture Notes in Mathematics, pages 1 { 176. Springer Verlag, 1982.
 [9] T. Gjesdal. Development of a multigrid method for the pressure Poisson equation. Project
     Report PR 1992-18, von Karman Institute for Fluid Dynamics, Rhode Saint Genese, Belgium,
     1992.
[10] P. Wesseling. A survey of Fourier smoothing analysis results. In W. Hackbusch and U. Trot-
     tenberg, editors, Multigrid Methods III, volume 98 of International Series of Numerical Math-
     ematics, pages 105{127. Birkhauser Verlag Basel, 1991.
[11] P. Wesseling. An Introduction to Multigrid Methods. Pure and Applied Mathematics. John
     Wiley & Sons, 1992.
[12] C.-C. Jay Kuo and B. C. Levy. Two-color Fourier analysis of the multigrid method with
     Red-Black Gauss-Seidel smoothing. Applied Mathematics and Computation, 29:69{87, 1989.
[13] I. Yavneh. Multigrid smoothing factors for red-black Gauss-Seidel applied to a class of
     elliptic operators. Submitted to SIAM J. Num. Anal. A preprint of the paper is available by
     anonymous ftp from casper.cs.yale.edu in the subdirectory mgnet/papers/Yavneh, 1993.
[14] P. W. Hemker. Fourier analysis of gridfunctions, prolongations and restrictions. Report NW
     93/80, Dept. of Numerical Mathematics, Mathematical Center, Amsterdam, 1980.
[15] J. Molenaar. A two-grid analysis of the combination of mixed nite elements and Vanka-type
     relaxation. In W. Hackbusch and U. Trottenberg, editors, Multigrid Methods III, volume 98
     of International Series of Numerical Mathematics, pages 313{324, Basel, 1991. Birkhauser.




                                               10

<!-- Source: 03_relaxation.pdf -->

<!-- Page 1 -->

1

Technische Universität München                                                    SS 2006
Institut für Informatik
Dr. Miriam Mehl




                          Scientific Computing II

                                            Exercise 1

Convergence of the Red-Black Gauss-Seidel Method

We have to solve the discretised two-dimensional Poisson equation on a unit square with
homgeneous Dirichlet boundary conditions. The Laplacian is discretised by the known 5-
point-stencil. We use a Gauss-Seidel solver with a particular processing order of the grid
points resulting from a colouring of the grid vertices according to a checkerboard pattern:

1) sweep over the ’red’ points:
(1,1) (3,1) (5,1) (7,1) . . . (N-1,1)
(2,2) (4,2) (6,2) (8,2) . . . (N,2)
(3,1) (3,1) (5,3) (7,3) . . . (N-1,1)
..
 .
(2,M) (4,M) (6,M) (8,M) . . . (N,M)

2) sweep over the ’black’ points:
(2,1) (4,1) (6,1) (8,1) . . . (N,1)
(1,2) (3,2) (5,2) (7,2) . . . (N-1,2)
(2,3) (4,3) (6,3) (8,3) . . . (N,3)
..
 .
(1,M) (3,M) (5,M) (7,M) . . . (N-1,M)

Analyse the convergence factor of this so-called red-black Gauss-Seidel method with the help
of the so-called rigorous Fourier analysis:


  a) Consider the vectors

                                  q m,l = (sin(mπhi) sin(lπhj))i,j=1,...,N .

      Decompose the red-black iteration into two parts:

        1) sweep over the ’red’ points,
        1) sweep over the ’black’ points.

---

<!-- Page 2 -->

2



                                                         22   47   23   48   24   49   25

                                                         43   19   44   20   45   21   46
                                                         15   40   16   41   17   42   18

                                                         36   12   37   13   38   14   39

                                                         8    33   9    34   10   35   11
                                                         29   5    30   6    31   7    32
                                                         1    26   2    27   3    28   4



Abbildung 1: Checkerboard pattern used to define the processing order of grid vertices in
the red-black Gauss-Seidel method. Left: red-(indicated by grey spheres)black colouring of
grid points; right: processing order for the red-black Gauss-Seidel method.

     Determine the effect of the ’red’ phase on the vectors q m,l :
                                    1                         m,l for all ’red’ points
                                     2 (cos(mπh) + cos(lπh)) q
                          
               M red q m,l       =                             m,l
                             i,j                             q     for all ’black’ cells

     Determine the effect of the ’black’ phase on the vectors q m,l :
                                                          . . . q m,l for all ’red’ points
                               
               black m,l
             M      q          =
                           i,j                            . . . q m,l for all ’black’ cells
     Hint: Use the results we achieved for the Jacobi iteration!

  b) The vectors q m,l are no eigenvectors of the operators M red and M black but we can show
     that the two-dimensional spaces spanned by q m,l and q N +1−m,N +1−l are eigenspaces of
     both operators. To do so, transform the formulas found in a) to the closed form
                                 
                      M red q m,l       = ρm,l
                                           diag q
                                                  m,l
                                                      + ρN +1−l,N +1−l N +1−m,N +1−l
                                                         of f diag    q
                                    i,j
                                 
                                           m,l m,l       N +1−l,N +1−l N +1−m,N +1−l
                    M black q m,l       = βdiag q + βof     f diag    q
                                 i,j

     Hints:

       1) Use the functions
              1
                (cos((N + 1)πhi) cos((N + 1)πhj) + 1) (1 at ’red’, 0 at ’black’ vertices),
              2
             1
                (− cos((N + 1)πhi) cos((N + 1)πhj) + 1) (0 at ’red’, 1 at ’black’ vertices)
             2
          to eliminate the case differentiation in the formulas from a).
       2) Remember the formula

                                 cos(a) cos(b) = sin(a) cos(b) − sin(a − b).

---

<!-- Page 3 -->

3


     3) Use the fact that

                    sin((N + 1)πhi) = 0 and sin((N + 1)πhj) = 0 for all i and j.

c) Recombine the two phases of the solver:
                                     
                  M black M red q m,l   = λm,l
                                           diag q
                                                  m,l
                                                      + λm,l
                                                         of f diag q
                                                                     N +1−m,N +1−l
                                                                                   .
                                        i,j


   Hint: Use the formulas

                           cos(a + b) = cos(a) cos(b) − sin(a) sin(b) and

                 sin((N + 1)πhi) = 0 and sin((N + 1)πhj) = 0 for all i and j.

d) Compute the asymtotic convergence rate of the red-black Gauss-Seidel method!
   Hints:

     1) From the computations above, we know that

                         M q m,l = λm,l
                                    diag q
                                           m,l
                                               + λm,l
                                                  of f diag q
                                                              N +1−m,N +1−l


             M q N +1−m,N +1−l = λN +1−m,N +1−l N +1−m,N +1−l
                                  diag         q              + λN +1−m,N +1−l m,l
                                                                 of f diag    q ,

         where M is the iteration matrix M black M red .
     2) Such, the matrix M can be represented as a block diagonal matrix with 2×2 blocks
                                                                      !
                                             m,l            m,l
                                           λ              λ
                         M̂ m,l =            diag           of f diag
                                                                        .
                                    λN +1−m,N +1−l
                                     of f diag       λ N +1−m,N +1−l
                                                       diag


     3) The convergence rate is determined by the maximum of the spectral radii of the
        2 × 2 matrices M̂ m,l .

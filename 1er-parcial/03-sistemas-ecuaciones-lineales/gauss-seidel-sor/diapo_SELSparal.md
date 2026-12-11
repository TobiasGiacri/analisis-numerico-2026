<!-- Source: diapo_SELSparal.pdf -->

<!-- Page 1 -->

Lecture 14:
Iterative Methods and Sparse Linear Algebra

                David Bindel


                10 Mar 2010

---

<!-- Page 2 -->

Reminder: World of Linear Algebra

    I Dense methods
        I Direct representation of matrices with simple data
          structures (no need for indexing data structure)
        I Mostly O(n3 ) factorization algorithms

    I Sparse direct methods
        I Direct representation, keep only the nonzeros
        I Factorization costs depend on problem structure (1D
          cheap; 2D reasonable; 3D gets expensive; not easy to give
          a general rule, and NP hard to order for optimal sparsity)
        I Robust, but hard to scale to large 3D problems

    I Iterative methods
        I Only need y = Ax (maybe y = AT x)
        I Produce successively better (?) approximations
        I Good convergence depends on preconditioning
        I Best preconditioners are often hard to parallelize

---

<!-- Page 3 -->

Linear Algebra Software: MATLAB


  % Dense (LAPACK)
  [L,U] = lu(A);
  x = U\(L\b);

  % Sparse direct (UMFPACK + COLAMD)
  [L,U,P,Q] = lu(A);
  x = Q*(U\(L\(P*b)));

  % Sparse iterative (PCG + incomplete Cholesky)
  tol = 1e-6;
  maxit = 500;
  R = cholinc(A,’0’);
  x = pcg(A,b,tol,maxit,R’,R);

---

<!-- Page 4 -->

Linear Algebra Software: the Wider World


    I Dense: LAPACK, ScaLAPACK, PLAPACK

    I Sparse direct: UMFPACK, TAUCS, SuperLU, MUMPS,
      Pardiso, SPOOLES, ...
    I Sparse iterative: too many!
    I Sparse mega-libraries
        I   PETSc (Argonne, object-oriented C)
        I   Trilinos (Sandia, C++)
    I Good references:
        I Templates for the Solution of Linear Systems (on Netlib)
        I Survey on “Parallel Linear Algebra Software”
          (Eijkhout, Langou, Dongarra – look on Netlib)
        I ACTS collection at NERSC

---

<!-- Page 5 -->

Software Strategies: Dense Case



  Assuming you want to use (vs develop) dense LA code:
    I Learn enough to identify right algorithm
      (e.g. is it symmetric? definite? banded? etc)
    I Learn high-level organizational ideas

    I Make sure you have a good BLAS

    I Call LAPACK/ScaLAPACK!

    I For n large: wait a while

---

<!-- Page 6 -->

Software Strategies: Sparse Direct Case



  Assuming you want to use (vs develop) sparse LA code
    I Identify right algorithm (mainly Cholesky vs LU)
    I Get a good solver (often from list)
        I   You don’t want to roll your own!
    I Order your unknowns for sparsity
        I   Again, good to use someone else’s software!
    I For n large, 3D: get lots of memory and wait

---

<!-- Page 7 -->

Software Strategies: Sparse Iterative Case


   Assuming you want to use (vs develop) sparse LA software...
    I Identify a good algorithm (GMRES? CG?)
    I Pick a good preconditioner
         I   Often helps to know the application
         I   ... and to know how the solvers work!
    I Play with parameters, preconditioner variants, etc...

    I Swear until you get acceptable convergence?

    I Repeat for the next variation on the problem



   Frameworks (e.g. PETSc or Trilinos) speed experimentation.

---

<!-- Page 8 -->

Software Strategies: Stacking Solvers


   (Typical) example from a bone modeling package:
     I Outer load stepping loop

     I Newton method corrector for each load step

     I Preconditioned CG for linear system

     I Multigrid preconditioner

     I Sparse direct solver for coarse-grid solve (UMFPACK)

     I LAPACK/BLAS under that



   First three are high level — I used a scripting language (Lua).

---

<!-- Page 9 -->

Iterative Idea

            x0
                      f                            f
                                        x1
                                                                     x2
     x∗                          x∗                         x∗


     I f is a contraction if kf (x) − f (y )k < kx − y k.

     I f has a unique fixed point x∗ = f (x∗ ).

     I For xk +1 = f (xk ), xk → x∗ .

     I If kf (x) − f (y )k < αkx − y k, α < 1, for all x, y , then


                            kxk − x∗ k < αk kx − x∗ k

     I Looks good if α not too near 1...

---

<!-- Page 10 -->

Stationary Iterations

   Write Ax = b as A = M − K ; get fixed point of

                            Mxk +1 = Kxk + b

   or
                       xk +1 = (M −1 K )xk + M −1 b.


        I Convergence if ρ(M −1 K ) < 1

        I Best case for convergence: M = A

        I Cheapest case: M = I

        I Realistic: choose something between

           Jacobi          M = diag(A)
           Gauss-Seidel    M = tril(A)

---

<!-- Page 11 -->

Reminder: Discretized 2D Poisson Problem


                              −1
                                            j+1

                               4
                     −1                 −1 j



                              −1            j−1

                      i−1      i      i+1


       (Lu)i,j = h−2 4ui,j − ui−1,j − ui+1,j − ui,j−1 − ui,j+1
                                                                 

---

<!-- Page 12 -->

Jacobi on 2D Poisson
  Assuming homogeneous Dirichlet boundary conditions

  for step = 1:nsteps

    for i = 2:n-1
      for j = 2:n-1
        u_next(i,j) = ...
          ( u(i,j+1) + u(i,j-1) + ...
            u(i-1,j) + u(i+1,j) )/4 - ...
          h^2*f(i,j)/4;
      end
    end
    u = u_next;

  end

  Basically do some averaging at each step.

---

<!-- Page 13 -->

Parallel version (5 point stencil)




                   Boundary values:   white
                   Data on P0:        green
                   Ghost cell data:   blue

---

<!-- Page 14 -->

Parallel version (9 point stencil)




                   Boundary values:   white
                   Data on P0:        green
                   Ghost cell data:   blue

---

<!-- Page 15 -->

Parallel version (5 point stencil)




           Communicate ghost cells before each step.

---

<!-- Page 16 -->

Parallel version (9 point stencil)




       Communicate in two phases (EW, NS) to get corners.

---

<!-- Page 17 -->

Gauss-Seidel on 2D Poisson


  for step = 1:nsteps

    for i = 2:n-1
      for j = 2:n-1
        u(i,j) = ...
          ( u(i,j+1) + u(i,j-1) + ...
            u(i-1,j) + u(i+1,j) )/4 - ...
          h^2*f(i,j)/4;
      end
    end

  end

  Bottom values depend on top; how to parallelize?

---

<!-- Page 18 -->

Red-Black Gauss-Seidel




         Red depends only on black, and vice-versa.
            Generalization: multi-color orderings

---

<!-- Page 19 -->

Red black Gauss-Seidel step

    for i = 2:n-1
      for j = 2:n-1
        if mod(i+j,2) == 0
          u(i,j) = ...
        end
      end
    end

    for i = 2:n-1
      for j = 2:n-1
        if mod(i+j,2) == 1,
        u(i,j) = ...
      end
    end

---

<!-- Page 20 -->

Parallel red-black Gauss-Seidel sketch




   At each step
    I Send black ghost cells

    I Update red cells

    I Send red ghost cells

    I Update black ghost cells

---

<!-- Page 21 -->

More Sophistication



    I Successive over-relaxation (SOR): extrapolate
      Gauss-Seidel direction
    I Block Jacobi: let M be a block diagonal matrix from A
        I   Other block variants similar
    I Alternating Direction Implicit (ADI): alternately solve on
      vertical lines and horizontal lines
    I Multigrid

  These are mostly just the opening act for...

---

<!-- Page 22 -->

Krylov Subspace Methods




  What if we only know how to multiply by A?
  About all you can do is keep multiplying!
                             n                            o
             Kk (A, b) = span b, Ab, A2 b, . . . , Ak −1 b .

  Gives surprisingly useful information!

---

<!-- Page 23 -->

Example: Conjugate Gradients



  If A is symmetric and positive definite, Ax = b solves a
  minimization:
                              1 T
                        φ(x) =  x Ax − x T b
                              2
                      ∇φ(x) = Ax − b.

  Idea: Minimize φ(x) over Kk (A, b).
  Basis for the method of conjugate gradients

---

<!-- Page 24 -->

Example: GMRES




  Idea: Minimize kAx − bk2 over Kk (A, b).
  Yields Generalized Minimum RESidual (GMRES) method.

---

<!-- Page 25 -->

Convergence of Krylov Subspace Methods


    I KSPs are not stationary (no constant fixed-point iteration)

    I Convergence is surprisingly subtle!
    I CG convergence upper bound via condition number
        I   Large condition number iff form φ(x) has long narrow bowl
        I   Usually happens for Poisson and related problems
    I Preconditioned problem M −1 Ax = M −1 b converges faster?
    I Whence M?
        I From a stationary method?
        I From a simpler/coarser discretization?
        I From approximate factorization?

---

<!-- Page 26 -->

PCG
 Compute r (0) = b − Ax
 for i = 1, 2, . . .
     solve Mz (i−1) = r (i−1)
     ρi−1 = (r (i−1) )T z (i−1)
     if i == 1                       Parallel work:
          (1)
        p =z      (0)
                                      I Solve with M
     else                             I Product with A
        βi−1 = ρi−1 /ρi−2
                                      I Dot products
        p(i) = z (i−1) + βi−1 p(i−1)
     endif                            I Axpys

     q (i) = Ap(i)                   Overlap comm/comp.
     αi = ρi−1 /(p(i) )T q (i)
     x (i) = x (i−1) + αi p(i)
     r (i) = r (i−1) − αi q (i)
 end

---

<!-- Page 27 -->

PCG bottlenecks


  Key: fast solve with M, product with A
    I Some preconditioners parallelize better!
      (Jacobi vs Gauss-Seidel)
    I Balance speed with performance.
        I   Speed for set up of M?
        I   Speed to apply M after setup?
    I Cheaper to do two multiplies/solves at once...
        I   Can’t exploit in obvious way — lose stability
        I   Variants allow multiple products — Hoemmen’s thesis
    I Lots of fiddling possible with M; what about matvec with A?

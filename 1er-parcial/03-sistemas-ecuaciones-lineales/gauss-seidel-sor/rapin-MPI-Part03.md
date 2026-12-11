<!-- Source: rapin-MPI-Part03.pdf -->

<!-- Page 1 -->

Modelling and implementation of
algorithms in applied mathematics using
                   MPI
Lecture 3: Linear Systems: Simple Iterative Methods
    and their parallelization, Programming MPI


                     G. Rapin



                      Brazil
                    March 2011

---

<!-- Page 2 -->

Outline




   1   Simple Iterative Methods for linear systems


   2   Parallelisation of Iterative Methods


   3   Programming MPI

---

<!-- Page 3 -->

Outline




   1   Simple Iterative Methods for linear systems


   2   Parallelisation of Iterative Methods


   3   Programming MPI

---

<!-- Page 4 -->

Typical Properties of Linear Systems given by
discretization of PDEs


  Definitions
      We want to solve a linear system Ax = b where A is
      non-singular.
      The distance between grid points is h.
      In 3D applications there are O(1/h3 ) grid points.
  Properties
      The matrices are sparse with mostly non-regular patterns.
      The linear systems are huge with millions of unknowns.
      The condition numbers of the matrices are high.

---

<!-- Page 5 -->

Direct Methods


     Direct methods computes the exact solution in a finite
     number of steps; usually a factorization is computed.
     Gauss-elimination is given by

                               A = LR,

     where R is an upper right triangle matrix and L is a lower
     left triangle matrix with ones on the diagonal.
     Linear system Ax = LRx = b can be solved in two steps:
     Ly = b and then Rx = y.
     Approach is inefficient for sparse systems due to fill-in. The
     sparsity pattern of A will in general not be preserved.

---

<!-- Page 6 -->

General Iterative Methods


     We want to solve a linear system Ax = b with A ∈ Rn×n
     and b ∈ Rn .
     Let B ∈ Rn×n a non-singular matrix.
     Using B + (A − B) we can rewrite Ax = b as

                      x = B −1 (B − A)x + B −1 b

     This is a fixed-point equation.
     Typically, one uses a simple iteration for the solution of the
     fixed-point iteration

               xk+1 = B −1 (B − A)xk + B −1 b,     k ∈ N0

     where x0 is an arbitrary initial guess.

---

<!-- Page 7 -->

Splitting matrix B



   Mathematical Conditions for B
       B −1 must exist.
       The sequence (xn )n converges.


   Algorithmic Conditions for B
       Efficient solution of the system Bv = g,
       Fast computation of (B − A)v ,
       Fast convergence of sequence (xn )n .

---

<!-- Page 8 -->

Lipschitz Continuity



  Introducing
                   F (x) := B −1 (B − A)x + B −1 b.
  we get

             kF (x) − F (y )k = kB −1 (B − A)(x − y)k
                              ≤ kB −1 (B − A)kkx − y k
                              = δkx − yk,      x, y ∈ Rn

  with δ := kB −1 (B − A)k.

---

<!-- Page 9 -->

Convergence


  Then, the fixed-point theorem of Banach gives
  Theorem
  Let k · k be a vector norm in Rn and
                               kCxk
                   kCk := sup       , C ∈ Rn×n
                           x∈Rn kxk

  the matrix norm. Assuming δ := kB −1 (B − A)k < 1, then the
  sequence (xn )n converges for all initial values x0 ∈ Rn to the
  solution x ∈ Rn of Ax = b. The error is bounded by

                              δk
              kxk+1 − xk ≤       kx1 − x0 k,    k ∈ N0 .
                             1−δ

---

<!-- Page 10 -->

Remarks to convergence




     We have to ensure that δ < 1.
     The spectral radius ρ(C) of a square matrix C is defined by

                           ρ(C) := max |λi |,
                                      i

     where λi are the eigenvalues of C.
     It can be proved that (xn )n converges if and only if
     ρ(C) < 1.
     An upper bound for the convergence speed is given by δ.

---

<!-- Page 11 -->

Choices for B



  Decompose matrix A = (aij ) into

                  A = Ad + Au + Ao ,             Ad , Au , Ao ∈ Rn×n

  Ad = diag(a11 , . . . , ann ) is a diagonal matrix and
        0                                      0 a               ...         ...          a1n
                                                                                                     
                                                               12
            a21    0                                           0    a23         ...          a2n
            a31   a32       0                                       .           .             .
  Au :=                                       , Ao := 
                                                                     .           .         .
                                                                                                     
             .     .    .         .                                         .           .     .      
             .     .        .         .
             .     .      .         .                                               0       an−1,n
            an1   an2   ···     an,n−1    0                                                   0

---

<!-- Page 12 -->

Jacobi method


  Choose B = Ad !

       Algorithm 1: Jacobi method (general)

      Choose initial vector u 0 ∈ Rn
      For k = 1, 2, . . .
       For i = 1,2, . . . , n        
        uik = a1ii bi − nj=1 aij uik−1 .
                           P
                          j6=i
       end i

---

<!-- Page 13 -->

Jacobi method for Finite-Differences


  Inserting the matrix of the Finite Differences we get

       Algorithm 2: Jacobi method (Poisson Problem)

      Choose initial vector u 0 ∈ Rn
      For k = 1, 2, . . .
       For j = 1, 2, . . . , (N − 1)
        For i = 1, 2, . . . , (N − 1)                           
                     k−1         k −1    k−1      k−1
         uijk = 14 ui,j−1    + ui−1,j + ui,j+1 + ui+1,j + h2 fij
        end i
       end j


   with h = 1/N.

---

<!-- Page 14 -->

Gauss-Seidel method


  Choose B = Ad + Au .
       Algorithm 3: Gauss-Seidel method
       (general)
      Choose initial vector u 0 ∈ Rn
      For k = 1, 2, . . .
       For i = 1,2, . . . , n                                
        uik = a1ii bi − i−1
                           P             k −
                                             Pn           k−1
                               j=1 aij u i    j=i+1 aij ui      .
       end i

---

<!-- Page 15 -->

Gauss-Seidel method applied to the Poisson
Problem


      Algorithm 4: Gauss-Seidel method
      (Poisson Problem)
     Choose initial vector u 0 ∈ Rn
     For k = 1, 2, . . .
      For j = 1, 2, . . . , (N − 1)
       For i = 1, 2, . . . , (N − 1)                           
                                        k−1      k−1
        uijk = 14 ui,j−1
                    k           k
                            + ui−1,j + ui,j+1 + ui+1,j + h2 fij
       end i
      end j

---

<!-- Page 16 -->

M matrices




  Definition
  We call a matrix A = (aij ) ∈ Rn×n a M-matrix if the following
  conditions are fulfilled.
      aij ≤ 0, i, j = 1, . . . n, i 6= j.
      A−1 ≥ 0 exists.

  Remark
  The discretized matrices of the Poisson problem using Finite
  Differences are M-matrices.

---

<!-- Page 17 -->

Convergence Criteria



     If a matrix A = (aij ) ∈ Rn×n is strongly diagonal dominant, i.e.
                                                 n
                                                 X aik
                q∞ := max qi < 1,        qi :=                ,
                        i=1,...,n
                                                 k=1
                                                        aii
                                                 k6=i


     then Gauss-Seidel and Jacobi method converges.
     Let A be a M matrix. Then, Gauss-Seidel and Jacobi
     method converge. The spectral radius of the Gauss-Seidel
     method is smaller than the spectral radius of Jacobi
     method.

---

<!-- Page 18 -->

Convergence Criteria


  Definition
  A matrix A = (aij ) ∈ Rn×n , n > 1 is called indecompasable, if
  there are no permutation matrices P satisfying

                         P t AP = AA21     0
                                              
                                      11
                                          A22


  with quadratic matrices A11 and A22 .

  For indecompasable matrices we can show
  Theorem
  Let A be indecompasable and weakly diagonal dominant, i.e.
                  qi ≤ 1     ∃ j ∈ {1, . . . n} | qj < 1.
  Then, Gauss-Seidel and Jacobi method converges.

---

<!-- Page 19 -->

Eigenvalues of the Poisson Problem

     The matrix of the discretisation of the Poisson problem is

                  1                                      2      2
        A :=       2
                     tridiag(−IN−1 , T , −IN−1 ) ∈ R(N−1) ×(N−1) ,
                 h
       T      := tridiag(−1, 4, −1) ∈ R(N−1)×(N−1) .

     The iteration matrix J := A−1
                                d (Au + Ao ) of Jacobi method is
     given by

              1
       J :=     tridiag(IN−1 , B, IN−1 ) with B = tridiag(1, 0, 1).
              4
     The eigenvalues of J are
                               
       (k,l)    1       kπ        lπ
     µ       :=    cos     + cos      ,          k , l ∈ {1, . . . , N−1}.
                2       N         N

---

<!-- Page 20 -->

Spectral Radius of the Poisson Problem



     Using the taylor expansion of cos(·) at 0 yields

                                  1
                      cos(x) = 1 − x 2 + O(x 4 )
                                  2
     Therefore we get for the spectral radius of J

                                   π                 1
     ρ(J) = max |µ(k,l) | = cos(     ) = cos(πh) = 1− π 2 h2 +O(h4 ).
             k,l                   N                 2

     Thus, the convergence depends on the grid distance h.
     For larger problems it converges slower.

---

<!-- Page 21 -->

SOR method

    The Gauss-Seidel method was given by
                                                     
                            i−1           n
                  1        X             X
           ũik =      bi −     aij uik −   aij uik−1  .
                  aii
                               j=1        j=i+1

    Now we use some relaxation. For ω ∈ R we get the SOR
    method.

    uik   = (1 − ω)uik−1 + ω ũik
                                                                
                                       i−1           n
                           ω          X             X
          = (1 − ω)uik−1 +        bi −     aij uik −   aij uik−1  .
                           aii
                                        j=1         j=i+1

    Using matrix notation we obtain

      (Ad + ωAu )u k = ((1 − ω)Ad − ωAo ) u k−1 + ωb,       ω ∈ R.

---

<!-- Page 22 -->

Convergence Speed

  Assume Λ := ρ(A−1
                 d (Au + Ao )) < 1. Then the spectral radius of

                T (ω) = (Ad + ωAu )−1 [(1 − ω)Ad − ωAo ]

  will be minimized by
                                    2
                         ω0 =      √       >1
                                1 + 1 − Λ2
  with                                     √
                                      1−       1 − Λ2
                       ρ(T (ω0 )) =        √            .
                                      1+       1 − Λ2

         For the Poisson problem we have Λ = 1 − O(h2 ):
         Therefore we obtain

                           ρ(T (ω0 )) = 1 − O(h).

---

<!-- Page 23 -->

Remarks




    The standard Gauss-Seidel method is given by ω = 1.
    The method is called successive over-relaxation method,
    since faster convergence is achieved for ω > 1.
    Let us assume that A is symmetric and positive definite,
    i.e. x T Ax > 0 for all x ∈ Rn \ {0}. Then, one can prove that
    the SOR method converges for ω ∈ (0, 2).

---

<!-- Page 24 -->

Jacobi Relaxation (JOR)


     Relaxation can be used for Jacobi method, too.
     It is defined by

                   u k = (I − ωA−1
                                d A)u
                                      k−1
                                          + ωA−1
                                              d b.

     If the spectrum of J := −A−1
                               d (Au + Ao ) is real, the optimal
     relaxation parameter is

                                      2
                        ω0 =                     .
                               2 − λmin − λmax

     λmin is the minimal eigenvalue of J and λmax is the
     maximal eigenvalue.

---

<!-- Page 25 -->

Outline




   1   Simple Iterative Methods for linear systems


   2   Parallelisation of Iterative Methods


   3   Programming MPI

---

<!-- Page 26 -->

Parallelization of Jacobi and Gauss-Seidel method



     The parallelisation of Jacobi method is quite straight
     forward in contrast to the Gauss-Seidel method.
     Today, Jacobi and Gauss-Seidel method are rarely used as
     linear solvers due to their slow convergence.
     Krylov solvers like the conjugate gradient (CG) method are
     more appropriate.
     But Jacobi and Gauss-Seidel method are often used as
     preconditioners for Krylov methods or smoothers for multi
     grid approaches.

---

<!-- Page 27 -->

Decomposition



     For parallelisation we decompose the matrix A ∈ Rn×n into
     sub-matrices.
     Assume that we have m = p · q processes. The sub
     matrices should have approximately the same size.
     Considering finite differences for each update the values of
     4 neighboring points are needed. This information has to
     be sent.
     Point-to-Point communication is necessary.
     For the stopping criterion a global communication step is
     required.

---

<!-- Page 28 -->

Halo Points




                      *




  Halo Points The used points on the neighboring domains are
  called halo points or ghost points.

---

<!-- Page 29 -->

Parallel Version of Jacobi method


      Algorithm 5: Jacobi method (parallel)

         Set error > TOL
         WHILE error > TOL
         Perform on process i:
          1 Compute all own components of the current
            iteration.
          2 Send all current values on the local boundary to
            the neighboring processes.
          3 Receive the current values on the ghost points
            from the neighboring processes.
         Compute the current residual error = kb − Axk.
         EndWhile

---

<!-- Page 30 -->

Remarks



    Normally, one uses for step 2 and step 3 blocking
    communication.
    The performance can be increased by using non-blocking
    communication. It is possible that on a processes several
    iteration steps are executed without updating the values on
    the ghost points.
    Then, one gets a different iteration sequence.
    This is especially attractive for shared-memory
    architectures because scheduling can be weakened.

---

<!-- Page 31 -->

Parallelisation of Gauss-Seidel method




     Considering our finite differences scheme for the k-th
     approximation at position (i, j), we need the already
                      k
     updated values ui−1,j        k
                           and ui,j−1  .
     Therefore the parallelisation is not obvious.
     The solution is an appropriate sorting and renumbering of
     the unknowns.
     Two methods are proposed: Red-Black Numbering and
     Wavefront Numbering

---

<!-- Page 32 -->

Wavefront Numbering



                    21   26    30   33    35   36

                    15   20   25    29    32   34


                    10   14   19    24    28   31


                    6     9    13   18    23    27


                    3     5    8    12    17   22

                    1    2    4     7    11     16


    Wavefront Numbering for a grid with 36 interior grid points

---

<!-- Page 33 -->

Wavefront Numbering




  Using 36 unknowns and 6 processes we get

    P1 :    1   2   4    7   11   16   22   27   31   34   36
    P2 :        3   5    8   12   17   23   28   32   35
    P3 :            6    9   13   18   24   29   33
    P4 :                10   14   19   25   30
    P5 :                     15   20   26
    P6 :                          21

---

<!-- Page 34 -->

Wavefront Numbering

     The components of the diagonal can be computed in
     parallel.
     Essential disadvantage: the parallelisation is not uniform.
     First, the degree of parallelisation increases and finally
     decreases.
     Using a P × P grid with P processes, 2P − 1 steps are
     necessary for one iteration step.
     The average degree of parallelisation is
                             P      P−1
                                          !
                     1      X        X           P2
                                i+       i =          .
                   2P − 1                      2P − 1
                            i=1    i=1

     Therefore the maximum speedup is ca. p/2 in this case.
     We obtain the same sequence of solutions as in the
     sequential algorithm.

---

<!-- Page 35 -->

Wavefront Numbering

     Now we consider kP × kP grid, k ∈ N, with P processes.
     We split the grid in k stripes.




     In each stripe with kP 2 unknowns, kP + P − 1 steps are
     necessary.
     The average degree of parallelisation is
                       P−1
                                              !
           1           X                              kP 2
                     2     i + ((k − 1)P + 1)P =             .
       kP + P − 1                                 kP + P − 1
                      i=1
     Then, the theoretical speed-up is ca. kP/(k + 1).

---

<!-- Page 36 -->

Red-Black Numbering

  Considering a quadratic grid the grid points are colored with red
  (•) and black () in such a way that neighboring nodes have
  different colors.


                   15        7            16    8


                    5        13       6          14


                    11        3        12        4


                   1          9        2         10

---

<!-- Page 37 -->

Red-Black Numbering


  For the 16 above points we get the linear system
                                         
                               Dr     −C
                       A=
                              −C T Db

  with diagonal matrices Dr := Db := 4I8 . The matrix C is given
  by                 
                        1     1
                                                
                   1 1   1         
                   1   1   1 1     
                                   
                      1   1   1
                C=                 .
                                   
                       1   1   1   
                         1 1 1   1 
                                   
                                     1       1   1
                                         1       1

---

<!-- Page 38 -->

Red-Black Numbering

  Using the Gauss-Seidel method

                   (Ad + Au )u k = −Ao u k−1 + b.

  and the special structure, we get
                  k                k−1      
        Dr     0       ur         0 C    ur       br
                              =                +
       −C T Db         ubk        0 0    ubk−1    bb

  with
                             urk
                                                     
                     k                             br
                   u =                  ,b =                .
                             ubk                   bb
  Therefore we obtain the following two equations:

                           Dr urk       = Cubk−1 + br ,
                 Db ubk − C T urk       = bb .

---

<!-- Page 39 -->

Remarks


    If the ’black’-values ubk−1 are known, the ’red’-values can
    be computed in parallel:
                                             
                        k      −1     k−1
                       ur = Dr      Cub + br .

    Then, the ’black’ points can be computed in parallel:
                                            
                      ubk = Db−1 C T urk + bb .

    Thus, the algorithm scales perfectly.
    Notice, that the renumbering of the matrix A changes the
    iteration scheme.
    But one can prove that our application converges since the
    matrix A is symmetric and positive definite.

---

<!-- Page 40 -->

Parallel Distribution


                 P3                              P4
                           7         16     8
                      15



                      5    13       6       14




                      11   3         12     4



                      1    9        2       10
                 P1                              P2
      Distribution of the nodes of a 4 × 4 grid on 4 processes

---

<!-- Page 41 -->

Parallel Gauss-Seidel method (Red-Black
Numbering)

      Algorithm 6: Parallel Gauss-Seidel method
      (Red-Black Numbering)

         While error > TOL; execute on process i:
             Compute for all values at ’red’-points a new
             approximation.
             Send the ’red’-values at the border of the
             sub-domains to the neighboring processes.
             Receive the new ’red’-values from the processes.
             Compute for all values at ’black’-points a new
             approximation.
             Send the ’black’-values at the border of the
             sub-domains to the neighboring processes.
             Receive the new ’black’-values from the
             processes.
         Compute the residual error = kb − Au k k.
         EndWhile

---

<!-- Page 42 -->

Outline




   1   Simple Iterative Methods for linear systems


   2   Parallelisation of Iterative Methods


   3   Programming MPI

---

<!-- Page 43 -->

Collective Communication



     Up to now we have seen Point-to-Point communication.
     There, only two processes are involved: a sender and a
     receiver.
     Communication patterns, where a group of processes is
     involved, is called collective communication. Usually, the
     number of involved processes is larger than two.
     Different classes of collective commands
         Broadcast routines
         Gather/Scatter routines
         Reduction routines
         Syncronization routines

---

<!-- Page 44 -->

Brodcast


  Broadcast is a collective communication, where one sender
  sends a message to all other processes in the communicator
  group.

               int MPI Bcast( void* message,      int count,
               MPI Datatype datatype, int root,   MPI Comm
               comm)
    IN:
    message    message (only process root)
    count      Length of message
    datatype   datatype of message
    root       process number of sender
    OUT:
    message    message (not process root)

---

<!-- Page 45 -->

Remarks



    Such routines are usually used for distributing data.
    Please observe that the syntax is the same for all
    processes, although the sender provides data and all
    others receive data.
    Defining communicators broadcasts can be just sent to
    subgroups.
    Example
          MPI_Bcast(a_ptr, 1, MPI_FLOAT,
             0, MPI_COMM_WORLD);

---

<!-- Page 46 -->

Reduction Routines

  All processes in a group contributes data to reduction routines.
  The data is combined using binary operations like additions or
  computing maxima or minima.

                int MPI Reduce(void* operand, void* result, int
                count, MPI Datatype datatype, MPI Op operator, int
                root, MPI Comm comm)
     IN:
     operand    (local) operand of operation
     count      Length of the array for operand
     datatype   data type of operand
     operator   binary operator
     root       receiver of result
     comm       communicator
     OUT:
     result     Result of operation

---

<!-- Page 47 -->

Reduction Routines



     All processes in a group have to start MPI_Reduce.
     The process will only continue after finishing the reduction
     routine. The parameters count, datatype, perator and
     root must be identical on all processes.
     Why do all processes have an entry for the result? The
     function call is the same on all processes. Use a ’dummy
     parameter’ for all non-root processes.
     Example
      MPI_Reduce(&integral, &total, 1, MPI_FLOAT,
             MPI_SUM, 0, MPI_COMM_WORLD);

---

<!-- Page 48 -->

Binary Operations

  The binary operation is fixed by the choice of operator. The
  data type of operator is MPI Op.
      MPI - data type   Meaning
      MPI MAX           Maximum
      MPI MIN           Minimum
      MPI SUM           Sum
      MPI PROD          Procukt
      MPI LAND          Logical and
      MPI BAND          Bit-wise and
      MPI LOR           Logical or
      MPI BOR           Bit-wise or
      MPI LXOR          Logical exclusive or
      MPI BXOR          Bit-wise exclusive or
      MPI MAXLOC        Maximum and Location of Maximums
      MPI MINLOC        Minimum and Location of Minimums

---

<!-- Page 49 -->

Reduction Routines

  Very often the result of the reduction routine is required on all
  processes. Then, you can use

                int MPI Allreduce( void* operand, void* result, int
                count, MPI DATATYPE datatype, MPI Op operator,
                MPI Comm comm)
     IN:
     operand    (local) operand of operation
     count      Length of array for operand
     datatype   data type of Operand
     operator   binary Operator
     comm       communicator
     OUT:
     result     result of binary operation

  In contrast to MPI Reduce we do not need have an entry for root.

---

<!-- Page 50 -->

Barrier Function


  All processes can be synchronized using MPI Barrier.

              int MPI Barrier( MPI Comm comm)
     IN:
     comm     communicator
     OUT:



      The call is started on all processes.
      All processes wait until the last process has called the function.
      This command is especially used for time stopping issues.

---

<!-- Page 51 -->

Scatter and Gather Routines


     Now we consider functions for distributing (’scattering’) and
     collecting (’gathering’) data.
     Example: A · b with A ∈ Rn×m and b ∈ Rm .
     This can be rewritten as
                                      
                                    (a1 , b)
                                (a2 , b) 
                          Ab =     ..    
                                    .    
                                    (an , b)

     using the rows ai of A.
         Scatter the matrix A.
         Broadcast b to all processes.
         Compute (ai , b) locally.
         Gather results and send it to process 0.

---

<!-- Page 52 -->

Gather data


                int MPI Gather ( void* send data, int send count,
                MPI Datatype send type, void* recv data, int
                recv count, int recv type, int root, MPI Comm
                comm)
   IN:
   send data    sent data
   send count   array length of sent data
   send type    data type of sent data
   recv count   length of received data from each process
   recv type    data type of received data
   root         process number of receiver
   comm         communicator
   OUT:
   recv data    received message

---

<!-- Page 53 -->

Gather data


     All processes send data send_data of data type
     send_type to process root.
     The data will be combined using the sequence given by
     the process numbers.The result recv_data with data
     type recv_type is returned to root.
     Normally, recv_type and send_type resp.
     recv_count and send_count are equal.
     The total size of the received message recv_data is not
     a parameter.
     Example
     MPI_Gather(local, n/p, MPI_FLOAT,
                global,n/p, MPI_FLOAT,
                0, MPI_COMM_WORLD);

---

<!-- Page 54 -->

Scatter data


                 int MPI Scatter( void* send data, int send count,
                 MPI Datatype send type, void* recv data, int
                 recv count, MPI Datatype recv type, int root,
                 MPI Comm comm)
    IN:
    send data    data
    send count   Length of split data
    send type    data type of sent data
    recv count   length of received message
    recv type    data type of received message
    root         process number of root
    comm         communicator
    OUT:
    recv data    received data

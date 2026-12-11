<!-- Source: PERFORMANCE_ANALYSIS_OF_PARALLEL_JACOBI.pdf -->

<!-- Page 1 -->

P ERFORMANCE ANALYSIS OF PARALLEL JACOBI
   AND G AUSS -S EIDEL M ETHODS FOR SPARSE
    MATRICES USING O PEN MP AND CUDA


                   A PROJECT REPORT

                         Submitted By


       RAMYA SRIRAMAN 312211104081
       SARANYA M                       312211104092


       in partial fulfillment for the award of the degree

                              of


         BACHELOR OF ENGINEERING

                              IN

       COMPUTER SCIENCE AND ENGINEERING



           SSN COLLEGE OF ENGINEERING

                  KALAVAKKAM 603110



     ANNA UNIVERSITY :: CHENNAI - 600025

                          April 2015

---

<!-- Page 2 -->

ANNA UNIVERSITY : CHENNAI 600025


                          BONAFIDE CERTIFICATE

Certified that this project report titled ”PERFORMANCE ANALYSIS OF
PARALLEL JACOBI AND GAUSS-SEIDEL METHODS FOR SPARSE
MATRICES USING OpenMP AND CUDA” is the bonafide work of “Ramya
Sriraman (312211104081), and Saranya .M (312211104092)” who carried out
the project work under my supervision.


Dr. Chitra Babu                                                Dr.VenakataVaraPrasad
Head of Department                                             Supervisor
Professor,                                                     Professor,
Department of CSE,                                             Department of CSE,
SSN College of Engineering,                                    SSN College of Engineering,
Kalavakkam - 603 110                                           Kalavakkam - 603 110



Place:
Date:



Submitted for the examination held on. . . . . . . . . . . .




Internal Examiner                                                      External Examiner

---

<!-- Page 3 -->

ACKNOWLEDGEMENTS


We thank the almighty for giving us strength and knowledge to do this project.

We would like to thank and extend a deep sense of gratitude to Dr.V.BABU,
Professor, Department of Mechanical Engineering, IIT-M firstly for agreeing to
guide us through this project and also for allowing us to utilize the resources at
IIT-M. This project would not have been possible without his constant support
and monitoring.      We also thank our supervisor Dr.D.VENKATA VARA
PRASAD, Professor, Department of Computer Science Engineering for his
continued guidance, patience and support that helped us to shape and refine our
work.

Our sincere thanks to Dr.CHITRA BABU, Professor and Head of the
Department of Computer Science and Engineering, for her words of advice and
encouragement and we would like to thank our project Coordinator
Dr.S.SHEERAZUDIN,Associate Professor, Department of Computer Science
and Engineering for his valuable suggestions throughout this project.

We express our deep respect to the founder Dr.SHIV NADAR, Chairman, SSN
Institutions. We also express our appreciation to our Dr.S.SALIVAHANAN,
Principal, for all the help he has rendered during this course of study.

We would like to extend our sincere thanks to all the teaching and non-teaching
staffs of our department who have contributed directly and indirectly during the
course of our project work. Finally, we would like to thank our parents and
friends for their patience, cooperation and moral support throughout our life.



Ramya Sriraman.                                                        Saranya M.

---

<!-- Page 4 -->

ABSTRACT


      Partial differential equations(PDE) are ubiquitous in the field of Science
and Engineering. The most popular PDE is the Navier-Stokes equation which
governs the field of Computational Fluid Dynamics. In the realm of Computer
Science, PDEs are used in Animation and Scientific Visualization, Computer
Vision etc. The most widely used method to solve a PDE is the Finite Difference
method where the approximate value of a derivative of the function at a point in a
grid is derived from the value of the function in its neighbouring grid points. This
discretization of the PDE leads to Sparse Matrices where a majority of the entries
are zero rendering a structure to the matrix which could be put to use.Existing
numerical methods originally designed to solve the equations are tweaked to
exploit this advantage of the sparse matrices. Jacobi and Gauss-Seidel are popular
numerical methods used to solve a linear system of equations. The standard
representation for a system of equations is Ax = b where A is the coefficient
matrix, x is the solution vector and b is a vector with constants. Both of these
methods belong to the class of Iterative Methods which are mathematical
procedures where an initial approximation of the solution is guessed and the same
set of process is repeated over a number of iterations till the solution reaches a
level of convergence.     Convergence is typically measured by the difference
between the exact solution and the obtained solution.        The major difference
between the two methods is that the Jacobi method updates the solution vector
after each iteration whereas the Gauss-Seidel updates the solution vector
immediately after computing every element of the solution vector within the same
iteration. Due to the immediate update mechanism,the Gauss-Seidel method
converges faster when compared to the the Jacobi method in general.

---

<!-- Page 5 -->

iv

      Jacobi and Gauss-Seidel are fairly simple to implement as sequential C
programs.But the ,time taken to solve a equation with say 1000 variables and
iterate through 1000 iterations of the Jacobi method is in the order of hours. One
way to improve the performance is to parallelize them. The good news is that the
design of many of these methods are suitable for parallelization.With the advent
of multi-core architectures and advanced processors like the Graphics Processing
Unit (GPU), parallalizing the existing algorithms and implementing them on
sophisticated hardware decreases the time taken to solve the equations
exponentially.
      If the co-efficient matrix A is dense, these methods are amenable to
parallelization through domain decompositions. But if the matrix A is sparse, the
methods become ’embarrassingly parallel’.       As explained above,such sparse
matrices result from using the finite difference method for Partial Differential
Equations. The parallel performance of the two methods is analysed through the
time taken for each method to converge till a fixed level of tolerance for a
particular matrix size, number of FLOPS and speedup ratio.
      The overall objective of the project is to implement the parallel version of
these methods on multiple CPUs using OpenMP and on GPU using CUDA to
solve sparse matrices and subsequently establish how the speedup varies with
respect to matrix order and increase in number of cores for each of the methods.

---

<!-- Page 6 -->

TABLE OF CONTENTS




ABSTRACT                                                                             iii

LIST OF TABLES                                                                      viii

LIST OF FIGURES                                                                      ix

1   Introduction                                                                      1
    1.1   Background in Linear Algebra . . . . . . . . . . . . . . . . . . .          1
          1.1.1    Partial Differential Equation: . . . . . . . . . . . . . . . .     1
          1.1.2    Finite Difference Method: . . . . . . . . . . . . . . . . .        1
    1.2   Iterative Methods . . . . . . . . . . . . . . . . . . . . . . . . . .       2
    1.3   Jacobi Method . . . . . . . . . . . . . . . . . . . . . . . . . . . .       3
          1.3.1    Jacobi method for Sparse Linear systems. . . . . . . . . .         4
    1.4   Gauss-Seidel Method . . . . . . . . . . . . . . . . . . . . . . . .         5
    1.5   Iterative methods from a Computational Perspective . . . . . . . .          7
    1.6   Applications of Iterative Methods . . . . . . . . . . . . . . . . .         7

2   Literature Survey and Existing System                                             8

3   Project Design                                                                   10
    3.1   Motivation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .     10
    3.2   Problem Statement . . . . . . . . . . . . . . . . . . . . . . . . .        10
    3.3   Module Diagram . . . . . . . . . . . . . . . . . . . . . . . . . .         11

4   Sequential Implementation of Jacobi and Gauss-Seidel in C                        12
                                           v

---

<!-- Page 7 -->

4.1   Algorithms . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      12
          4.1.1   Plain Jacobi for Sparse Matrices. . . . . . . . . . . . . . .     13
          4.1.2   Improved Jacobi for Sparse Matrices. . . . . . . . . . . .        14
          4.1.3   Gauss-Seidel for Sparse Matrices. . . . . . . . . . . . . .       15
          4.1.4   Gauss-Seidel with Red-Black Ordering for Sparse Matrices 15
    4.2   Results . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .   16
    4.3   Analysis . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .    18

5   Parallel Implementation of Jacobi and Gauss-Seidel in OpenMP                    19
    5.1   Introduction to Parallel-Computing . . . . . . . . . . . . . . . . .      19
          5.1.1   Shared Memory Architecture: . . . . . . . . . . . . . . .         21
          5.1.2   Distributed Memory Architecture: . . . . . . . . . . . . .        21
    5.2   Introduction to OpenMP . . . . . . . . . . . . . . . . . . . . . .        22
    5.3   System Specifications . . . . . . . . . . . . . . . . . . . . . . . .     24
    5.4   Algorithms . . . . . . . . . . . . . . . . . . . . . . . . . . . . .      25
          5.4.1   Parallel Jacobi using OpenMp. . . . . . . . . . . . . . . .       26
          5.4.2   Parallel Jacobi Improved using OpenMp. . . . . . . . . .          27
          5.4.3   Parallel Gauss-Seidel with Red-Black Ordering using
                  OpenMp. . . . . . . . . . . . . . . . . . . . . . . . . . .       28
    5.5   Results . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .   30
    5.6   Analysis . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .    36

6   Parallel Implementation of Jacobi and Gauss-Seidel in CUDA                      37
    6.1   Introduction to GPU Architecture . . . . . . . . . . . . . . . . .        37
    6.2   Introduction to CUDA . . . . . . . . . . . . . . . . . . . . . . .        39
    6.3   System Specifications . . . . . . . . . . . . . . . . . . . . . . . .     42

                                          vi

---

<!-- Page 8 -->

6.4   Algorithm . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .     42
          6.4.1   Jacobi . . . . . . . . . . . . . . . . . . . . . . . . . . . .    42
          6.4.2   Parallel Gauss-Seidel with Red-Black Ordering . . . . . .         45
    6.5   Results . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .   46

7   Performance Studies                                                             49
    7.1   Comparison of Jacobi in C and CUDA with respect to Speedup . .            49
    7.2   Comparison of Jacobi in OpenMp and CUDA with respect to FLOPS 50
    7.3   Comparison of Jacobi and Red-Black Ordering in CUDA with
          respect to Speedup . . . . . . . . . . . . . . . . . . . . . . . . .      51

8   Conclusion and Future work                                                      53




                                          vii

---

<!-- Page 9 -->

LIST OF TABLES


4.1   Sequential Implementation . . . . . . . . . . . . . . . . . . . . .    16
5.1   System Specification . . . . . . . . . . . . . . . . . . . . . . . .   24
5.2   Parallel Implementation of Simple Jacobi . . . . . . . . . . . . .     30
5.3   Parallel Implementation of Improved Jacobi . . . . . . . . . . . .     31
5.4   Parallel Implementation of Red Black Ordering . . . . . . . . . .      32
6.1   System Specification for GPU . . . . . . . . . . . . . . . . . . . 42
6.2   Parallel Implementation of Jacobi and Red-Black Ordering In CUDA 48




                                    viii

---

<!-- Page 10 -->

LIST OF FIGURES


1.1   Four-Point Stencil . . . . . . . . . . . . . . . . . . . . . . . . . .    2
1.2   Red-Black Ordering . . . . . . . . . . . . . . . . . . . . . . . . .      6
3.1   Module Diagram . . . . . . . . . . . . . . . . . . . . . . . . . .       11
4.1   Execution of Sequential Jacobi :1 . . . . . . . . . . . . . . . . . .    17
4.2   Execution of Sequential Jacobi :2 . . . . . . . . . . . . . . . . . .    17
5.1 Serial Problem . . . . . . . . . . . . . . . . . . . . . . . . . . .       19
5.2 Parallel Problem . . . . . . . . . . . . . . . . . . . . . . . . . . .     20
5.3 Shared Memory Architecture . . . . . . . . . . . . . . . . . . . .         21
5.4 Distributed Memory Architecture . . . . . . . . . . . . . . . . . .        22
5.5 Architecture Diagram . . . . . . . . . . . . . . . . . . . . . . . .       25
5.6 Execution of Parallel Jacobi:1 . . . . . . . . . . . . . . . . . . .       33
5.7 Execution of Parallel Jacobi:2 . . . . . . . . . . . . . . . . . . .       33
5.8 Execution of Parallel Jacobi:3 . . . . . . . . . . . . . . . . . . .       34
5.9 Graph for Parallel Simple Jacobi Results. . . . . . . . . . . . . .        34
5.10 Graph for Parallel Improved Jacobi Results. . . . . . . . . . . . .       35
5.11 Graph for Parallel Red Black Ordering Results. . . . . . . . . . .        35
6.1   The Architecture of CPU and GPU. . . . . . . . . . . . . . . . .         38
6.2   The Architecture of CUDA-capable GPU . . . . . . . . . . . . .           38
6.3   Execution of CUDA Programs : 1. . . . . . . . . . . . . . . . . .        47
6.4   Execution of CUDA Programs : 2. . . . . . . . . . . . . . . . . .        47
6.5   Execution of CUDA Programs : 3. . . . . . . . . . . . . . . . . .        48
7.1   Jacobi C vs CUDA. . . . . . . . . . . . . . . . . . . . . . . . . .      50
7.2   Jacobi OpenMp vs CUDA :FLOPS. . . . . . . . . . . . . . . . .            51
7.3   Jacobi vs Red-Black. . . . . . . . . . . . . . . . . . . . . . . . .     52




                                     ix

---

<!-- Page 11 -->

CHAPTER 1

                                 Introduction


1.1       Background in Linear Algebra

1.1.1     Partial Differential Equation:

        A partial differentiation equation (PDE) is a differential equation involving
multiple unknown variables and their derivatives .One of the most popular
equation encountered in various areas of engineering is the Poisson’s equation
which is a classic example of a PDE,

                                    ∂2 u ∂2 u
                                        +     =f
                                    ∂2 x ∂2 y


        A typical way to solve a PDE is to discretize them, i.e.,to approximate them
by equations that involve a finite number of unknowns. The matrices which arise
while solving such PDE’s are sparse i.e most of the entries in the matrix are zero.



1.1.2     Finite Difference Method:

        The simplest method used to discretize a PDE is the finite difference
method.The method is based on local approximations of the partial derivatives in
a PDE. The simplest way to approximate the first derivative of a function u at the


                                          1

---

<!-- Page 12 -->

2

point x is via the formula :

                                du       u(x + h) − u(x)
                                   (x) ≈
                                dx              h


When u is differentiable at x, then the limit of the above ratio when h tends to zero
is the derivative of u at x. Different schemas exist depending on the points chosen
in the mesh. If the value of the function u at points that are immediate neighbours
of x in the 2D grid are used to calculate the derivative of function u at x, then the
schema would look like the below figure 1.1 known as the Four-point stencil.




                               F IGURE 1.1: Four-Point Stencil




1.2     Iterative Methods

      Iterative methods are procedures to solve a problem over several iterations.
They begin with an initial approximation of the solution and progress towards the
exact solution as the number of iterations increases.The partial solution that is
computed after say the kth iteration is used as input to the k+1th iteration. There
are two ways to terminate the process. One way is to fix the number of iterations

---

<!-- Page 13 -->

3

and accept the solution at the end of that many number of iterations as the final
solution. The second way is to iterate until convergence is reached. The method is
said to converge when the obtained solution is extremely close to the exact
solution. Iterations are continued till the difference between the exact solution
and the obtained solution is close to say machine zero or 10 power -6,0.01 etc. A
possible way to measure the efficiency of an iterative method is to measure the
number of iterations it takes to reach the exact solution.
Handling error and stopping criterion in Iterative methods :
One of the most popular ways of calculating the error or the deviation from the
exact solution in an iterative method is as follows -

                         q
           Tolerance =      ∑(ExactSolution − ObtainedSolution)2/N

where N is the order of the matrix.
The error varies widely depending on the size of the matrix.Therefore,it is
normalized by dividing the error value by the matrix order to obtain a tolerance
value. The iteration are stopped once a desired level of tolerance is reached.




1.3     Jacobi Method

      We want to solve a liner system of equations a.k.a simultaneous equations
represented as Ax = b and eventually determine the value of the unknown vector
x.

---

<!-- Page 14 -->

4


                                       1
                              xi =         [bi − ∑ (ai, j ∗ x j )]
                                      ai,i       j6=i



        If we knew all the xi values,we can solve for xi at once. Of course,we don’t
know these values. The Jacobi algorithm starts with a rough estimate of the
elements of x and uses this estimate to come up with a new estimate. It uses
values computed for each variable xi during iteration t to generate new values
during iteration t+1,

                                          1
                         xi (t + 1) =         [bi − ∑ (ai, j ∗ x j (t))]
                                         ai,i       j6=i




1.3.1     Jacobi method for Sparse Linear systems.

        Imagine an experiment where it is required to determine the temperature
at 100 evenly spaced points over a thin hot steel plate. This is an example of
2D steady state temperature distribution problem. The temperature distribution is
represented using a PDE which is reduced to a set of difference equations relating
the values of variables on neighbouring mesh points,


                                  xi−1, j + xi, j−1 + xi+1, j + xi, j+1
                        xi, j =
                                                    4

---

<!-- Page 15 -->

5

      One could construct matrix A and vector b and use normal Jacobi to solve
for x. A is a matrix with 100*100 elements and b a vector with 100 elements. But
matrix A is sparse with only 5 non-zero elements in each row. Therefore we
would waste time executing the entire process.
      A better approach is to use the above equation repeatedly. Compute all
mesh points using the equation once and update the matrix x and use these
updated values to compute the mesh points again using the same equation. Iterate
through this procedure till convergence is achieved.

                                xi−1, j + xi, j−1 + xi+1, j + xi, j+1
                      xi, j =
                                                  4


      In order to parallelize the algorithm, each processor will be responsible for
a subset of the elements of the two-dimensional matrix.




1.4     Gauss-Seidel Method

       The Gauss-Seidel algorithm attempts to increase the rate at which the
values of x converge upon a solution by always using using the most recently
computed value for each element xi .

                              1
              xi (t + 1) =        [bi − ∑ ai, j ∗ x j (t + 1) − ∑ ai, j ∗ x j (t)
                             ai,i       j<i                     j>i



      Gauss-Seidel method for sparse matrices is developed similar to the Jacobi
method for sparse matrices. To compute the value of x at a point, the four

---

<!-- Page 16 -->

6

neighbouring values are required. In Jacobi, all the 4 neighbouring values will be
values determined during the previous iteration. In Gauss-Seidel, 2 of the 4
neighbouring values will be values determined in the current iteration i.e the most
recently computed value of the mesh point because of immediate updation of
matrix x. This explains why the Gauss-Seidel method converges much faster than
the Jacobi.
      Although the immediate updation leads to faster convergence, it renders the
algorithm less parallelizable.   Immediate updation requires frequent memory
access and inter-processor communications making Gauss- Seidel less amenable
to parallelization.   But with the usage of Red-Black ordering it becomes
parallalizable. The nodes are divided into red and black nodes as shown in the
figure 1.2,




                           F IGURE 1.2: Red-Black Ordering



The nodes are marked red and black alternatively like in the case of a
checker-board. All the red points are computed in parallel first followed by all the
black points using the updated red points. The algorithm is not truly parallel but
is better than plain Gauss-Seidel.

---

<!-- Page 17 -->

7

1.5     Iterative        methods          from        a     Computational
        Perspective

      As computer scientists, we are not interested in the numerical aspects of a
method like algorithmically improving the method to reduce the number of
iterations it takes to converge,mathematical superiority,understandability etc.
.The aim is to parallelize the existing methods and analyse how efficiently they
run on different architectures like multi-CPUs and GPU.




1.6     Applications of Iterative Methods

      Jacobi and Gauss-Seidel methods are used in many PDE solvers. Partial
differential equations are ubiquitous in the field of Science and Engineering.
Popular examples include solving the Naiver-strokes equation in fluid
dynamics,heat conduction equations in thermodynamics, solving RC circuits in
electrical engineering , Euler-Bernoulli bending equation in civil engineering etc..
In the realm of Computer Science, PDE’s are used in Animation and Scientific
Visualization, Computer Vision etc..The Jacobi method is used to implement
”Recursive Queries” written to query information from a database .

---

<!-- Page 18 -->

CHAPTER 2

           Literature Survey and Existing System

      Extensive research has been done on Iterative methods from a mathematical
and computational perspective.        We are specifically interested in the
computational perspective. As already mentioned,popular iterative methods for
solving linear system of equations include Jacobi, Gauss Seidel, Successive Over
relaxation (SOR) etc. Although the basic method used remains the same, their
implementation vary depending on whether the coefficient matrix is sparse or
dense.    The methods defined for sparse matrices are more amenable to
parallelization.[2]
      Sparse matrices can be solved better by mapping the non-zero entries to
underlying graphs. One such type of ordering the nodes is Red-Black ordering
where the red and black nodes can be computed in parallel since there exists no
dependency between them. The nodes are marked red and black alternating like
the black and white cells in a checker-board. This method of computing the red
nodes first and then the black nodes using the updated red nodes whin the same
iteration is a kind of hybrid between the simple Jacobi and the Gauss-Seidel
methods.[1]
      Research has been done on parallelizing Jacobi method for dense matrices
and implementing it on GPU using CUDA followed by analyzing how the
speedup increases with matrix order for a float precision and double precision
version. A maximum of 19 times speedup comparing with traditional sequential
program with double precision has been achieved. The drawback is that there is
only focus on Jacobi ignoring other methods and various performance parameters

                                       8

---

<!-- Page 19 -->

9

like number of cores, power consumption etc have not been analysed.[4]
      An interesting approach of a two part matrix ordering technique has also
been developed for Gauss Seidel ; first to partition the matrix into block-diagonal
bordered form using and then to multi color the data in the last diagonal block
using graph coloring techniques. This method has been implemented in C on a
multi processor setup using some RPCs. But implementation on GPU has not
been explored.[3]

---

<!-- Page 20 -->

CHAPTER 3

                              Project Design


3.1     Motivation

      The Ultimate Goal of implementing an efficient numerical method is to to
minimize the product No. of iterations * time taken for each iteration . Extensive
algorithmic development has gone into reducing the no of iterations taken to reach
a specified level of tolerance i.e difference between the obtained solution and exact
solution of the equation. The method is said to ”converge” when this level of
tolerance is achieved.
      OpenMP and CUDA allows us to reduce the time taken for each iteration
because of high computation power available. Some of the questions we try to
answer through this project are,What would happen if we a run low-convergence
simple Jacobi on CUDA ? In this case, the no of itertaions is high but time taken
for each iteration is low.How would it perform in comparison with algorithmically
superior Gauss-seidel with red-black ordering ?In this case, the no of itertaions is
low but time taken for each iteration is high.




3.2     Problem Statement

      To implement parallel Jacobi and Gauss Seidel methods for sparse
matrices using OpenMP and CUDA and analyse how performance, in terms
of Time taken and Speedup,varies with matrix order and number of cores.
                                         10

---

<!-- Page 21 -->

11

Also, to analyse how number of FLOPS varies with OpenMP and CUDA for
each of the two methods.




3.3     Module Diagram

The following diagram depicts the modules of the project in order.



                      Sequential Implementation of Jacobi
                        and Gauss-Seidel Method in C.



                       Parallel implementation of Jacobi
                          and Gauss-seidel method in
                      OpenMP on multi-CPU architecture.



                 Parallel implementation of Jacobi and Gauss-
                 seidel method in CUDA on GPU achitecture.



                     Result analysis through graphs based
                     on experimental data and conclusion.

                           F IGURE 3.1: Module Diagram

---

<!-- Page 22 -->

CHAPTER 4

         Sequential Implementation of Jacobi and
                            Gauss-Seidel in C

      This Chapter deals with the sequential implementation of the
Jacobi,Gauss-Seidel and Red-Black Ordering in C .These implementations were
compiled using level three optimisation(03)flag which instructs the compiler to
automatically perform high level optimisation techniques by turning on various
optimisation flags like,to enable loop nest optimizer which calculates a
loop-structure optimised for data-locality and parallelism, to consider all
functions as inline even if not explicitly declared, to convert all conditional jumps
into branch-less equivalents using conditional execution, to attempt to reorder
instructions to exploit instruction slots that are available after delayed branch
instructions, to interchange the nested loops according to the memory
requirements of the cache and so on. The C programs were run on a machine with
Intel Xeon processor with 96 cores and a clock of 2.4 GHz .



4.1     Algorithms

The crux of the algorithms are as follows

   • The two Matrices tprev and t are initialised with boundary values.

   • The values of t are calculated using the values of tprev in each iterations.

   • t is copied to tprev after each iteration.
                                         12

---

<!-- Page 23 -->

13

4.1.1      Plain Jacobi for Sparse Matrices.

      • Allocate memory for two 2D matrices namely tprev and t each of max
        dimension Ni and Nj.

      • Initialize the tprev matrix with all zeros.

      • Set the boundary points of tprev with the value of the exact solution.


1. Repeat for k=1 to Niterations.
2.      Repeat for j=2 to Nj
3.        Repeat for i=2 to Ni
4.Calculate t(i,j)=0.25*(tprev(i-1,j)+tprev(i+1,j)+tprev(i,j-1)+tprev(i,j+1)-4*h*h)
5.        end.
6.      end
7.      Repeat for j=2 to Nj
8.        Repeat for i=2 to Ni
9.         Copy t to tprev
10.        end
11.      end
12. end
13. Measure the time taken for computation.

Note that the second set of ’for’ loops performs no computation.They are used
merely for data transfer from t to tprev.

---

<!-- Page 24 -->

14

4.1.2      Improved Jacobi for Sparse Matrices.

      • Allocate memory for two 2D matrices namely tprev and t each of max
        dimension Ni and Nj

      • Initialize the tprev matrix with all zeros.

      • Set the boundary points of tprev with the value of the exact solution


1. Repeat for k=1 to Niterations.
2.      Repeat for j=2 to Nj
3.        Repeat for i=2 to Ni
4.Calculate t(i,j)=0.25*(tprev(i-1,j)+tprev(i+1,j)+tprev(i,j-1)+tprev(i,j+1)-4*h*h)
5.        end.
6.      end
7.      Repeat for j=2 to Nj
8.        Repeat for i=2 to Ni
9.Calculate tprev(i,j)=0.25*(t(i-1,j)+ t(i+1,j)+t(i,j-1)+t(i,j+1)-4*h*h)
10.        end
11.      end
12. end
13. Measure the time taken for computation.

Note that the second set of ’for’ loops now perform computation.In this way,we
perform two computations per iteration and also couple data transfer with
computation. This increases the efficiency of the algorithm.

---

<!-- Page 25 -->

15

4.1.3     Gauss-Seidel for Sparse Matrices.

     • Allocate memory for two 2D matrices namely tprev and t each of max
        dimension Ni and Nj.

     • Initialize the tprev matrix with all zeros.

     • Set the boundary points of tprev with the value of the exact solution.


1. Repeat for k=1 to Niterations.
2.     Repeat for j=2 to Nj
3.       Repeat for i=2 to Ni
4.Calculate t(i,j)=0.25*(tprev(i-1,j)+tprev(i+1,j)+tprev(i,j-1)+tprev(i,j+1)-4*h*h)
5.        Copy t to tprev
6.       end
7.     end
8. end
9. Measure the time taken for computation.



4.1.4     Gauss-Seidel with Red-Black Ordering for Sparse
          Matrices

     • Allocate memory for two 2-D matrices namely tprev and t each of max
        dimension Ni and Nj

     • Initialize the tprev matrix with all zeros.

     • Set the boundary points of tprev with the value of the exact solution and set
        count=2

---

<!-- Page 26 -->

16

1. Repeat for k=1 to Niterations.
2.     Repeat for i=2 to Ni-1
3.       Repeat for j=(i%2)+2 to Nj-1
4.Calculate t(i,j)=0.25*(tprev(i-1,j)+tprev(i+1,j)+tprev(i,j-1)+tprev(i,j+1)-4 ∗ h2 )
5.        Copy t to tprev
6.       end
7.      end
8.      Repeat for i=2 to Ni-1
9.       Repeat for j=((i-1)%2)+2 to Nj-1
10.Calculate t(i,j)=0.25*(tprev(i-1,j)+tprev(i+1,j)+tprev(i,j-1)+tprev(i,j+1)-4 ∗ h2 )
11.           Copy t to tprev
12.       end
13.      end
14. end
15. Measure the time taken for computation.




4.2       Results
The Table 4.1 lists the time-taken by various algorithms for different matrix-orders.
                              TABLE 4.1: Sequential Implementation
                       Time Taken to Converge Till the Specified Convergence(secs)
 Matrix Order         Jacobi Improved Jacobi Gauss-Seidel Red-Black Ordering
      128*128          5.3              3.27               7.4            1.11
      256*256         83.96             61.7               99.9           16.5
      512*512         907.3            775.9             1176.1          168.35
     1024*1024      10363.61           6673.5            3042.2          168.35

---

<!-- Page 27 -->

17

The figure 4.1 shows the execution of sequential Jacobi Algorithm for a 256*256
matrix order.




                    F IGURE 4.1: Execution of Sequential Jacobi :1



The figure 4.2 shows the end of the execution of sequential Jacobi Algorithm for
a 256*256 matrix order.




                    F IGURE 4.2: Execution of Sequential Jacobi :2

---

<!-- Page 28 -->

18

4.3       Analysis

      The results obtained for sequential C implementation of Jacobi, Improved
Jacobi, Gauss-Seidel and Gauss-Seidel with Red-black ordering show that the
Jacobi is the slowest. It takes about 3 hrs for 1024*1024 to converge to a
tolerance of 0.01.   The red-black performs the best due to its algorithmic
superiority. Improved Jacobi converges in exactly half the no. of iterations as
Jacobi.

---

<!-- Page 29 -->

CHAPTER 5

 Parallel Implementation of Jacobi and Gauss-Seidel
                                in OpenMP


5.1     Introduction to Parallel-Computing

      In the simplest sense, parallel computing is the simultaneous use of multiple
compute resources to solve a computational problem:


   • A problem is broken into discrete parts that can be solved concurrently.

   • Each part is further broken down to a series of instructions .

   • Instructions from each part execute simultaneously on different processors.

   • An overall control/coordination mechanism is employed.


The figure 5.1 depicts the execution of a problem serially ,




                             F IGURE 5.1: Serial Problem




                                         19

---

<!-- Page 30 -->

20
The figure 5.2 depicts the execution of a problem in parallel,




                             F IGURE 5.2: Parallel Problem



      Using Parallel Computing has many advantages like decrease time,solve
larger and complex problems,provide concurrency,better utilization of resources
etc. .It is extensively used in Science and Engineering as well as Industrial and
Commercial domains.
      The performance of a parallel system can be quantified using a law called
Amdahl’s Law that states that potential program speedup is defined by the
fraction of code (P) that can be parallelized:

                                                  1
                                 speedup =
                                                 1−P


      In the crux of Parallel computing lies the Parallel memory architectures
which play a crucial role in determining the parallel performance. There are two
typed of Parallel memory architectures namely,

---

<!-- Page 31 -->

21

5.1.1     Shared Memory Architecture:

        Shared memory parallel computers vary widely, but generally have in
common the ability for all processors to access all memory as global address
space.Multiple processors can operate independently but share the same memory
resources. Changes in a memory location effected by one processor are visible to
all other processors.The Architecture of a shared memory system is shown below
in figure 5.3




                       F IGURE 5.3: Shared Memory Architecture




5.1.2     Distributed Memory Architecture:

        Like shared memory systems, distributed memory systems vary widely but
share a common characteristic.          Distributed memory systems require a
communication network to connect inter-processor memory. Processors have
their own local memory. Memory addresses in one processor do not map to
another processor, so there is no concept of global address space across all
processors.     Because each processor has its own local memory, it operates
independently. Changes it makes to its local memory have no effect on the

---

<!-- Page 32 -->

22

memory of other processors. Hence, the concept of cache coherency does not
apply. When a processor needs access to data in another processor, it is usually
the task of the programmer to explicitly define how and when data is
communicated.     Synchronization between tasks is likewise the programmer’s
responsibility.[5]The Architecture of a distributed memory system is shown
below in figure 5.4




                      F IGURE 5.4: Distributed Memory Architecture




5.2     Introduction to OpenMP

      OpenMP is a programming API used for parallel programming in a
multi-processing environment.OpenMP is used to direct multi-threaded shared
memory architectures. It comprises of three components- Compiler Directives,
Runtime Library routines and Environment Variables. OpenMP programs achieve
parallelization by allowing the programmer to specify the number of threads. A
thread of execution is the smallest unit of processing that can be scheduled by an
operating system.     The idea of a subroutine that can be scheduled to run
autonomously might help explain what a thread is. Typically, the maximum
number of threads is limited by the number of cores present in the machine. If the
number of threads exceeds the number of cores, the performance degrades.

---

<!-- Page 33 -->

23

      OpenMP compiler directives can be interleaved within sequential
C/FORTRAN code. The region of code to be parallelized is specified using
special constructs and is known as the Parallel region.The basis of OpenMP is the
fork-join model.All OpenMP programs begin as a single process: the master
thread. The master thread executes sequentially until the first parallel region
construct is encountered. On seeing a parallel region,the master thread then
creates a team of parallel threads. This operation is known as FORK. The
statements in the program that are enclosed by the parallel region construct are
then executed in parallel among the various team threads. When the team threads
complete the statements in the parallel region construct, they synchronize and
terminate, leaving only the master thread. This operation is known as JOIN.
      Compiler Directives appear as commands in the program and as is evident
from the name ,they direct the compiler to execute the task in a specified way.
They are used to instruct the compiler about Spawning a parallel region ,Dividing
blocks of code among threads ,Distributing loop iterations between threads
,Serializing sections of code and Synchronization of work among threads. Most
of the specifications expressed using Compiler Directives can also be achieved
through invoking Runtime Library Routines and setting Environment
variables.[6]
General Code Structure for OpenMP:
# include <omp.h>
main () {
int var1, var2, var3;
Serial code
.
Beginning of parallel section. Fork a team of threads. Specify variable scoping.

---

<!-- Page 34 -->

24

# pragma omp parallel private(var1, var2) shared(var3)
{
Parallel section executed by all threads
.
Other OpenMP directives
.
Run-time Library calls
.
All threads join master thread and disband
}
Resume serial code
.
}




5.3     System Specifications

The following are the specifications of the machine that we used to implement our
OpenMp programs.[7]
                           TABLE 5.1: System Specification
                      Processor Number                 E5645
                         Smart Cache                   12MB
                        Instruction Set                64-bit
                       Number of Cores                    6
                     Number of Threads                   12
                  Processor Base Frequency            2.4 GHz
                    Max Turbo Frequency              2.67 GHz
           Max Memory Size(dependent on memory type) 288 GB
                  Max of Memory Channels                  3
                   Max Memory Bandwidth               32 GB/s

---

<!-- Page 35 -->

25
The figure 5.5 depicts the architecture of the Intel Machine on which the OpenMp
Programs were run,




                           F IGURE 5.5: Architecture Diagram



5.4     Algorithms

The crux of the algorithms are as follows


   • The two Matrices tprev and t are initialised with boundary values.

   • The values of t are calculated using the values of tprev in each iterations.

   • t is copied to tprev after each iteration.

   • The above set of steps are executed by a specified number of threads
      parallely.

---

<!-- Page 36 -->

26

5.4.1      Parallel Jacobi using OpenMp.

      • Include <omp.h> to include OpenMp libraries during compilation.

      • Allocate memory for two 2D matrices namely tprev and t each of max
        dimension Ni and Nj.

      • Initialize the tprev matrix with all zeros.

      • Set the boundary points of tprev with the value of the exact solution.

      • Include the OpneMp compiler directive # pragma omp parallel to indicate
        the start of the parallel region.Specify the number of threads use
        set_num_threads().

      • Include the OpneMp compiler directive # pragma omp for to instruct the
        compiler to parallalize the loop


1. Repeat for k=1 to Niterations.
2.      Open the Parallel region.
3.      Repeat for j=2 to Nj
4.        Repeat for i=2 to Ni
5.Calculate t(i,j)=0.25*(tprev(i-1,j)+tprev(i+1,j)+tprev(i,j-1)+tprev(i,j+1)-4*h*h)
6.        end.
7.      end
8.      Close the parallel region
9.      Repeat for j=2 to Nj
10.        Repeat for i=2 to Ni
11.           Copy t to tprev

---

<!-- Page 37 -->

27

12.        end
13.      end
14. end
15. Measure the time taken for computation using omp_get_wtime() timer
functions.

Note that the second set of ’for’ loops performs no computation.They are used
merely for data transfer from t to tprev.



5.4.2      Parallel Jacobi Improved using OpenMp.

      • Include <omp.h> to include OpenMp libraries during compilation.

      • Allocate memory for two 2D matrices namely tprev and t each of max
        dimension Ni and Nj.

      • Initialize the tprev matrix with all zeros.

      • Set the boundary points of tprev with the value of the exact solution.

      • Include the OpneMp compiler directive # pragma omp parallel to indicate
        the start of the parallel region.Specify the number of threads use
        set_num_threads().

      • Include the OpneMp compiler directive # pragma omp for to instruct the
        compiler to parallalize the loop


1. Repeat for k=1 to Niterations.
2.      Open the Parallel region.

---

<!-- Page 38 -->

28

3.      Repeat for j=2 to Nj
4.       Repeat for i=2 to Ni
5. Calculate t(i,j)=0.25*(tprev(i-1,j)+tprev(i+1,j)+tprev(i,j-1)+tprev(i,j+1)-4*h*h)
6.       end.
7.      end
8.      Repeat for j=2 to Nj
9.       Repeat for i=2 to Ni
10. Calculate tprev(i,j)=0.25*(t(i-1,j)+ t(i+1,j)+t(i,j-1)+t(i,j+1)-4*h*h)
11.       end
12.      end
13. end
14.      Close the parallel region
15. Measure the time taken for computation using omp_get_wtime() timer
functions.

Note that the second set of ’for’ loops now perform computation.In this way,we
perform two computations per iteration and also couple data transfer with
computation. This increases the efficiency of the algorithm.



5.4.3      Parallel Gauss-Seidel with Red-Black Ordering using
           OpenMp.

      • Include <omp.h> to include OpenMp libraries during compilation.

      • Allocate memory for two 2D matrices namely tprev and t each of max
        dimension Ni and Nj.

---

<!-- Page 39 -->

29

      • Initialize the tprev matrix with all zeros.

      • Set the boundary points of tprev with the value of the exact solution.

      • Include the OpneMp compiler directive # pragma omp parallel to indicate
        the start of the parallel region.Specify the number of threads use
        set_num_threads().

      • Include the OpneMp compiler directive # pragma omp for to instruct the
        compiler to parallalize the loop


1. Repeat for k=1 to Niterations.
2.      Open the Parallel region.
3.      Repeat for i=2 to Ni-1
4.        Repeat for j=(i%2)+2 to Nj-1
5.Calculate t(i,j)=0.25*(tprev(i-1,j)+tprev(i+1,j)+tprev(i,j-1)+tprev(i,j+1)-4 ∗ h2 )
6.         Copy t to tprev
7.        end.
8.      end
9.      Repeat for i=2 to Ni-1
10.        Repeat for j=(i-1)%2)+2 to Nj-1
11.Calculate t(i,j)=0.25*(tprev(i-1,j)+tprev(i+1,j)+tprev(i,j-1)+tprev(i,j+1)-4 ∗ h2 )
12.           Copy t to tprev
13.        end
14.      end
15.      Close the parallel region
16. end

---

<!-- Page 40 -->

30

17. Measure the time taken for computation using omp_get_wtime() timer
functions.




5.5         Results
   Efficiency is calculated as,
    Efficiency= (Time taken for 1 thread execution/No of threads(n))/ Actual
time taken for n thread execution.
The Table 5.2 lists the time-taken by Simple Jacobi algorithm for different matrix-
orders.
                  TABLE 5.2: Parallel Implementation of Simple Jacobi
Matrix Order No of Threads    Efficiency    Time Taken(secs) Tolerance 103 ∗ Iterations
    128            1                               5.5       0.000001          5
    128            2           0.680693           4.04                         5
    128            4           0.440705           3.12                         5
    128            6           0.316091           2.90                         5
    128            8           0.237068           2.90                         5
    128           10           0.196428           2.80                         5
    128           12           0.127314           3.60                         5
      256          1                             110.75       0.000001        18
      256          2           0.935230           59.21                       18
      256          4           0.817463           33.87                       18
      256          6           0.726992           25.39                       18
      256          8           0.672026           20.60                       18
      256          10          0.542892           20.40                       18
      256          12          0.338436           27.27                       18
      512          1                            1433.25         0.0001        45
      512          2         0.9340906425       767.19                        45
      512          4         0.5973169187       599.87                        45
      512          6         0.5133122744       465.36                        45
      512          8         0.2970885016       603.04                        45
      512          10        0.1191543173        506.1                        45
      512          12        0.1931864133       618.25                        45
    1024           1                            11022.7          0.01         83
    1024           2          1.133376107       4862.79                       83
    1024           4         0.7030920707       3919.38                       83
    1024           6         0.6844645303       2684.03                       83
    1024           8          0.325760352       4229.62                       83
    1024           10        0.4522502267       2437.31                       83
    1024           12        0.4730123828       1941.94                       83

---

<!-- Page 41 -->

31



The Table 5.3 lists the time-taken by Improved Jacobi algorithm for different
matrix-orders.
                 TABLE 5.3: Parallel Implementation of Improved Jacobi
Matrix Order No of Threads     Efficiency    Time Taken(secs) Tolerance 103 ∗ Iterations
    128            1                               3.68       0.000001          3
    128            2         0.814159292           2.26                         3
    128            4         0.5476190476          1.68                         3
    128            6         0.3931623932          1.56                         3
    128            8         0.3407407407          1.35                         3
    128           10         0.2405228758          1.53                         3
    128           12         0.1684981685          1.82                         3
    256           1                               66.96        0.000001         9
    256           2           0.8968657916        37.33                         9
    256           4           0.8416289593        19.89                         9
    256           6           0.7675378267        14.54                         9
    256           8           0.6585365854        12.71                         9
    256           10         0.58736847211        11.4                          9
    256           12          0.3688037013        15.13                         9
    512           1                              997.314        0.0001         23
    512           2          0.8705619249        572.799                       23
    512           4          0.4594392644        542.68                        23
    512           6          0.4397444377        377.99                        23
    512           8          0.4218713516        295.503                       23
    512           10         0.4063371904        245.44                        23
    512           12         0.1889281655         39.9                         23
    1024          1                              6673.55         0.01          42
    1024          2          0.9267712468        3600.43                       42
    1024          4          0.7430941257        2245.19                       42
    1024          6          0.9500472636        1170.74                       42
    1024          8          0.4411459463        1890.97                       42
    1024          10         0.4075525048        1637.47                       42
    1024          12         0.6065022075        916.945                       42

---

<!-- Page 42 -->

32



The Table 5.4 lists the time-taken by Parallel Gauss-Seidel using Red-Black
Ordering for different matrix-orders.
               TABLE 5.4: Parallel Implementation of Red Black Ordering
Matrix Order No of Threads    Efficiency    Time Taken(secs) Tolerance 103 ∗ Iterations
    128            1                              1.5        0.000001          3
    128            2          1.035911602        0.724                         3
    128            4         0.8029978587        0.467                         3
    128            6         0.6142506143        0.407                         3
    128            8         0.5222841226        0.359                         3
    128           10         0.3731343284        0.402                         3
    128           12          0.296912114        0.421                         3
    256           1                             19.972        0.000001         9
    256           2          0.9346686634       10.684                         9
    256           4          0.9678232216        5.159                         9
    256           6           0.941631306        3.535                         9
    256           8          0.9168196842        2.723                         9
    256           10         0.7102418208        2.812                         9
    256           12         0.5035804337        3.305                         9
    512           1                             206.627        0.0001         23
    512           2          0.9062269745       114.004                       23
    512           4          0.8407400475       61.442                        23
    512           6          0.6344713021       54.278                        23
    512           8           0.469408813       55.0232                       23
    512           10         0.4182639658       49.4011                       23
    512           12         0.3679876874       46.7921                       23
    1024          1                            2118.1505        0.01          42
    1024          2           1.136096942       932.205                       42
    1024          4           1.082759532       489.063                       42
    1024          6          0.8477763262       416.413                       42
    1024          8          0.6899045602       383.776                       42
    1024          10         0.5081617989       416.826                       42
    1024          12         0.4042389207       436.654                       42

---

<!-- Page 43 -->

33


The figure 5.6 shows the execution of Jacobi Algorithm with four threads for a
256*256 matrix along with the system monitor,




                     F IGURE 5.6: Execution of Parallel Jacobi:1




The figure 5.7 shows the end of execution of Jacobi Algorithm with four threads
for a 256*256 matrix along with the system monitor,




                     F IGURE 5.7: Execution of Parallel Jacobi:2

---

<!-- Page 44 -->

34


The figure 5.8 shows the execution of Jacobi Algorithm with twelve threads for a
256*256 matrix along with the system monitor,




                      F IGURE 5.8: Execution of Parallel Jacobi:3




The figure 5.9 shows the Graph between Efficiency and number of threads for
Simple Jacobi Algorithm for different matrix orders,




                 F IGURE 5.9: Graph for Parallel Simple Jacobi Results.

---

<!-- Page 45 -->

35


 The figure 5.10 shows the Graph between Efficiency and number of threads for
             Improved Jacobi Algorithm for different matrix orders,




               F IGURE 5.10: Graph for Parallel Improved Jacobi Results.




The figure 5.11 shows the Graph between Efficiency and number of threads for
Gauss-Seidel Algorithm using Red-Black Ordering for different matrix orders,




             F IGURE 5.11: Graph for Parallel Red Black Ordering Results.

---

<!-- Page 46 -->

36

5.6     Analysis

Based on the above results,the following points can be inferred,
1. The overall efficiency is higher for 6 threads because a single cache is shared
between two cores.
2. The efficiency is exemplary for Red-black ordering for all matrix-orders.
3. Generally,the efficiency decreases as the number of threads increases probably
due to cache sharing between cores.

---

<!-- Page 47 -->

CHAPTER 6

 Parallel Implementation of Jacobi and Gauss-Seidel
                                  in CUDA


6.1       Introduction to GPU Architecture

      With the performance of CPU hitting a wall, there was a crushing need for
computer scientists to develop hardware which was much higher in computation
power than CPU. This led to the advent of GPU with multiple cores and multiple
arithmetic and control units, thus increasing the compute capability exponentially.
Although ,GPU’s were used primarily for Graphics related research in the
beginning, their potential effect on many other applications in the field of Data
Analytics,Weather Modelling, Fast Fourier Transforms, Physical Simulations etc.
remained elusive until recently. Current day research on improving the efficiency
of many applications extending beyond the realm of Computer Graphics by
parallelizing the existing algorithms and implementing them on GPU’s has
peaked.     Multi-processor systems are also used to implement data and
computation intensive processes in parallel. Of course, the potential power of
hardware cannot be harnessed without parallel developments in software. This
has led to the invention of languages like OpenMp,CUDA, OpenCL etc which are
used to program Multi CPU’s and GPU’s. A Dual CPU and a GPU working in
unison with a CPU is the basic environment of our project.




                                        37

---

<!-- Page 48 -->

38




                F IGURE 6.1: The Architecture of CPU and GPU.




              F IGURE 6.2: The Architecture of CUDA-capable GPU


• A GPU is organized into an array of highly threaded Streaming
  Multiprocessors (SMs)(as shown in figure above).

• Each SM has a number of streaming processors (SPs) that share control logic
  and instruction cache.

• A good CUDA application consists of >5000 THREADS organized into
  BLOCKS further grouped into a GRID. Each GPU currently comes with

---

<!-- Page 49 -->

39

      multiple gigabytes of DRAM, referred to as Global Memory. In addition,
      each block has access to some shared memory.

   • A CUDA application can transfer data from the system memory to the global
      memory at 4 GB/S, and at the same time upload data back to the system
      memory at 4 GB/S.




6.2     Introduction to CUDA

      Now that we have established that GPU is a high performance hardware
used for intensive computations, it is safe to state that they will not perform well
on some tasks on which CPUs are designed to perform well. Therefore, we need
an environment where a CPU and GPU are coupled, executing the sequential
parts on the CPU and numerically intensive parts on the GPUs.                   The
CUDA(Compute Unified Device Architecture) programming model, introduced
by NVIDIA in 2007, is designed to support joint CPU/GPU execution of an
application. Some common CUDA terminology include,
Host :: CPU .
Device :: GPU .
Kernel Function :: That part of the CUDA Program which gets executed in the
GPU a.k.a device code. It is written in ANSI C with extended keyword global .
Threads :: Launching a kernel function typically generates a large number of
threads .
Warp :: The basic execution unit in CUDA. Generally consists of 32 threads. All
threads in a warp execute the same code. A single warp is assigned to a single
Streaming Multiprocessor.

---

<!-- Page 50 -->

40

Block :: Organization of threads into a group. Can be of one, two or three
dimension.     Each block has an in-built identifier referred by blockIdx.x
,blockIdx.y etc.    and each thread in a block is identified by threadIdx.x
,threadIdx.y etc.. The dimension of a block is given by blockDim.x ,blockDim.y
etc.
Grid :: Organization of blocks into a group. Can be of one, two or three
dimension. The dimension of the grid is given by gridDim.c,gridDim.y etc. .
Global Memory :: The memory that resides in the device and is accessible from
the host through dynamic allocation only. It is available to all threads in the
device.
Shared Memory :: The memory that is private to every thread block. Threads
belonging to another thread block cannot access this memory.Static allocation is
allowed. Faster than global memory.
Kernel Launch Parameters :: The dimensions of the grid (in terms of blocks)
and the dimensions of the block (in terms of threads) need to specified at the time
of launch of a kernel.
Row major Layout :: A 2D array is converted to a 1D array in CUDA by
aligning the elements in linearly row after row. This implies that two adjacent
elements in the same row will also be adjacent in the 1D array. Two adjacent
elements in the same column, say an element at (1,2) and (2,2),will be ”width”
elements apart, where width is the max no of columns in the matrix.
Tiling :: An optimization technique where a subset of the input is transferred to
the shared memory and computations are carried out using the contents of the
shared memory by the threads in the block. At the end, the output from the shared
memory is copied back to the global memory.

---

<!-- Page 51 -->

41


List of CUDA API used in the project ,


   • cudaMalloc() :: Linear memory is allocated in device using cudaMalloc()
     and freed using cudaFree(). The pointer to the allocated memory and size of
     the memory in bytes is taken as parameters for cudaMalloc().

   • cudaMemcpy() :: Data transfer between host memory and device memory
     are done using this function call. The parameters are Destination memory
     address pointer,Destination memory address pointer,Size of the memory in
     bytes and direction. The direction is either cudaMemcpyHostToDevice or
     cudaMemcpyDeviceToHost.

   • cudaMallocHost():: Allocates pinned memory in host. The pinned memory
     is a page-locked memory. These parts of the memory will not be swapped
     out to the disk as a result of any page replacement algorithms implemented
     automatically by the OS is the background. Using this function instead of
     malloc() improves performance. But the downside is that, large chunks of
     memory cannot be pinned. The upper limit to pinned memory is about 4KB.

   • cudaEvent t,cudaEventCreate(),cudaEventRecord(),
     cudaEventSynchronize(),cudaEventElapsedTime() :: Timer constructs.
     Used to declare a cuda event and create it. The event can be recorded from
     a speicifc point is the program and could be synchronized at the end. The
     elapsed time between the start and end can be measure.[8]

---

<!-- Page 52 -->

42

6.3       System Specifications

The following are the specifications of the machine that we used to implement our
CUDA programs.[9]
                        TABLE 6.1: System Specification for GPU

                         System Name               LIBRA
                              CPU                Intel Xeon
                           CPU Clock              2.4 GHz
                           CPU Cores                  96
                             GPU’s            24(Telsa m2070)
                   No of cores in Tesla m2070        448
                            Memory                 24GB
                       Peak Performance           6 TFlops
                     Linpack Performance          6 TFlops
                          Interconnect         Gig/Infiniband
                         Storage Shared            10 TB




6.4       Algorithm

6.4.1     Jacobi

        The basic idea of the algorithm is to launch that many number of threads as
the number of elements present in the matrix.            Each thread will be made
responsible to compute and update the value of a single element during an
iteration. The kernel function is defined to execute the set of tasks which that
constitute a single iteration in the serial plain Jacobi method. To iterate say 1000
times, the kernel is launched 1000 times. The program consists of two parts, the

---

<!-- Page 53 -->

43

kernel function and the main function.




6.4.1.1   Defining the Kernel Function


1. Declare local variables for threadIdx.x , threadIdx.y, blockIdx.x and blockIdx.y.
2. Declare
2.1 i= blockIdx.x * blockDim.x + threadIdx.x;
2.2 j= blockIdx.y * blockDim.y + threadIdx.y;
The value of i and j give the row and column index of the element that each thread
is responsible for.
3. Declare a shared memory 2D array of size THREADS PER BLOCK Y +2 *
THREADS PER BLOCK X +2 This tile will accommodate the square subsection
of the original matrix that is going to be updated by threads belonging to the block
plus one-row/one-column extra on the 4 sides because in order to compute the
boundary elements we require the one extra row/column adjacent to the boundary.
4. Offset the threadIdx.x and threadIdx.y values by 1 to accommodate the addition
of the extra row/column around the boundary.
5. Declare variables to hold the indices of the top,bottom,left and right of the
element in the shared memory array.
6. Define index=i*Nj+j which indexes the (i,j)th element of the matrix in the 1D
input array transferred to the global memory from the host. Since, 2D arrays can’t
to be transferred directly into global memory in CUDA,they are converted to ID
array using the row-major layout and then transferred.
7. Assign each thread to transfer the element that it is responsible for updating into
the shared memory using the index value.

---

<!-- Page 54 -->

44

8. Use the threads in the boundary’s to load the extra row/column apart from the
element that the thread is responsible for.
9.Calculate the output element using the indices defined in step 5 to reference the
neighbouring points. Use the same formula as in serial plain Jacobi.
10. Write the output element back to the output array in the global memory using
the index value.



6.4.1.2   Defining the Main function


1. Allocate pinned memory in the host for two matrices named t prev and t curr
of size Ni*Nj each using cudaMallocHost()
2.Allocate memory in device or two matrices named d t prev and d t curr of size
Ni*Nj each using cudaMalloc()
3. Initialise the boundary conditions of the host matrices.
4. Copy the two matrices to the device using cudaMemcpy()
5. Initialise the block and grid dimensions
6.Create a cudaEvent and start the record
7. Launch the kernel using the launch parameters for N iterations
8. Stop the cudaEvent and calculate the time elapsed
9. Calculate the error similar to the serial plain Jacobi and iterate for N more
iterations if necessary
10. Print the total time taken

---

<!-- Page 55 -->

45

6.4.2     Parallel Gauss-Seidel with Red-Black Ordering

        The basic idea of the algorithm is to launch that many number of threads as
the number of elements present in the matrix.         Each thread will be made
responsible to compute and update the value of a single element during an
iteration. The kernel function is defined to execute the set of tasks which that
constitute a single iteration in the serial Red-Black method. To iterate say 1000
times, the kernel is launched 1000 times. The program consists of two parts, the
kernel function and the main function.




6.4.2.1    Defining the Kernel Function


1. Declare local variables for threadIdx.x , threadIdx.y, blockIdx.x and blockIdx.y.
2. Declare
2.1 i= blockIdx.x * blockDim.x + threadIdx.x;
2.2 j= blockIdx.y * blockDim.y + threadIdx.y;
The value of i and j give the row and column index of the element that each thread
is responsible for.
3. Declare a shared memory 2D array of size THREADS PER BLOCK Y +2 *
THREADS PER BLOCK X +2 This tile will accommodate the square subsection
of the original matrix that is going to be updated by threads belonging to the block
plus one-row/one-column extra on the 4 sides because in order to compute the
boundary elements we require the one extra row/column adjacent to the boundary.
4. Offset the threadIdx.x and threadIdx.y values by 1 to accommodate the addition
of the extra row/column around the boundary.

---

<!-- Page 56 -->

46

5. Declare variables to hold the indices of the top,bottom,left and right of the
element in the shared memory array.
6. Define index=i*Nj+j which indexes the (i,j)th element of the matrix in the 1D
input array transferred to the global memory from the host. Since, 2D arrays can’t
to be transferred directly into global memory in CUDA,they are converted to ID
array using the row-major layout and then transferred.
7. Assign each thread to transfer the element that it is responsible for updating into
the shared memory using the index value.
8. Use the threads in the boundary’s to load the extra row/column apart from the
element that the thread is responsible for.
9.Calculate the output element for red nodes first and then the black nodes
using the indices defined in step 5 to reference the neighbouring points. Use
the same formula as in serial plain Jacobi.
10. Write the output element back to the output array in the global memory using
the index value.



6.4.2.2   Defining the Main function


Define the Main function exactly the same as Jacobi in CUDA.Refer section 6.4.2.




6.5       Results

---

<!-- Page 57 -->

47

The figure 6.3 shows the CUDA program for Jacobi Method,




                   F IGURE 6.3: Execution of CUDA Programs : 1.



The figure 6.4 shows the execution of the CUDA program for a 512*512 Matrix,




                   F IGURE 6.4: Execution of CUDA Programs : 2.

---

<!-- Page 58 -->

48

The figure 6.5 shows the end of execution of the CUDA program for a 512*512
Matrix,




                          F IGURE 6.5: Execution of CUDA Programs : 3.



Each Iteration run has 10000 Iterations.
The table 6.2 lists the time taken by Jacobi and Red-Black Ordering Method for
different matrix orders,

        TABLE 6.2: Parallel Implementation of Jacobi and Red-Black Ordering In CUDA
Matrix Order       Time Taken for Iterations runs for Time Taken for Red- Iterations runs for
                   Jacobi(secs)   Jacobi              Black Ordering      Red-Black Ordering
128                0.91                5                 0.361             3
256                4.07                18                3.903             10
512                34.56               45                32.47             24
1024               239.17              82                225.950           44

---

<!-- Page 59 -->

CHAPTER 7

                          Performance Studies


7.1     Comparison of Jacobi in C and CUDA with
        respect to Speedup

This graph plots the speedup versus matrix order for Jacobi in C and CUDA.
The formula to calculate speedup is,
Speedup = Time taken in CPU / Time taken in GPU
The time taken values are obtained on an equal footing for both CPU and GPU. It
is the time taken for a particular order of matrix, for the same number of iterations
till the same tolerance value.
We can see from the graph that the speedup varies from 5 to 50. A typical CUDA
application is expected to be about 10-100 faster depending on the nature of the
application when compared to the serial implementation.
The most important feature of the graph is that it is almost linear i.e the speedup
increases as the matrix order increases.        This because of a factor called
”occupancy”.
Occupancy is defined as the number of threads currently executing in a device
divided by the maximum possible number of threads that can be launched. It is a
sense a measure of how occupied the GPU is with executing computations or a
measure of how well the hardware is being utilized.
Higher the matrix order, higher the occupancy and higher the performance !



                                         49

---

<!-- Page 60 -->

50
    The Figure 7.1 shows the graph of comparison between the C and CUDA
             versions of Jacobi Algorithm with respect to speedup,




                           F IGURE 7.1: Jacobi C vs CUDA.


7.2      Comparison of Jacobi in OpenMp and CUDA
         with respect to FLOPS

This graph plots the GFLOPS of Jacobi in both OpenMP and CUDA for different
matrix orders.
GFLOPS- Giga floating point operations per second is a measure of number of
floating point operations performed by the hardware in a second.
It is calculates as,
GFLOPS = (Opcount / Time taken) / 109
OPCOUNT = 5 ∗ (Ni − 2)2 ∗ Noo f iterations ∗ 10000
During each iteration of the program 10*N-2*N-2 floating operations are
performed.     No.of iterations * 10000 is the total number of iterations.   So
multiplying the two gives the total opcount.
The opcount is divided by the time taken to arrive at FLOPS. To make the

---

<!-- Page 61 -->

51

numbers more readable it is expressed as GFLOPS.
To calculate GLOPS for OpenMP, the least time taken for execution is chosen
among the set of time taken for execution with 2,4,6,8,10 or 12 threads.
Since the GPU is a much sophisticated hardware as compared to multiple CPU,
the GLOPS in cuda is much higher than OpenMP for all matrix orders.
           The Figure 7.2 shows the graph of comparison between
the OpenMp version and CUDA version of Jacobi Algorithm in-terms of GFLOPS,




                    F IGURE 7.2: Jacobi OpenMp vs CUDA :FLOPS.




7.3     Comparison of Jacobi and Red-Black Ordering
        in CUDA with respect to Speedup

This graph plots the speedup of Jacobi vs Red-black.
The formula to calculate speedup is,
Speedup = Time taken in CPU / Time taken in GPU
The speedup is much higher for Jacobi than Red-black because Jacobi is more
amenable to parallelization. This proves our initial suspicion that Jacobi might
scale much better on a parallel platform due to its sheer simplicity. Gauss-Seidel

---

<!-- Page 62 -->

52

with red-black ordering on the other hand does not scale well on GPU due to the
inter-process communications that are required to achieve immediate update of
solution after computation.


The Figure 7.3 shows the graph of comparison between Jacobi and Gauss-Seidel
         using Red-Black Ordering with respect to speedup,




                          F IGURE 7.3: Jacobi vs Red-Black.

---

<!-- Page 63 -->

CHAPTER 8

                   Conclusion and Future work

During the course of this project we have established the following ideas,


1. The serial implementation of Jacobi for higher order matrices is a very long
process and therefore cannot be accepted as the best way.          Since Jacobi is
parallalizable we can improve performance by implementing it parallely.


2. Gauss-Seidel with Red-black ordering performed several times better than
Jacobi in serial implementation on a CPU.


3. The parallel performance of OpenMP degrades as the number of threads
increases due to the influence of the underlying architecture leading to increase in
inter-processor communication and cache sharing etc.


4. The performance of Jacobi is increased about 10-50 fold by implementing on
GPU using CUDA.


5.   Although the Gauss-Seidel with Red-black ordering performed strikingly
better than Jacobi serially,the same stark difference was not observed in CUDA.
The reason for this is that although Jacobi is a slow method, it is simple and
’embarrassingly parallel’ whereas Gauss-Seidel with Red-black is a more
sophisticated algorithm and does not parallelize as much as Jacobi does. When it
comes to implementing numerical methods on GPU, Jacobi is as good as
Gauss-Seidel with Red-black if not better.


 The project can be extended to analyse the parallel performance of other
numerical methods to solve equations such as SOR ,Monte-Carlo etc. Solving
                                        53

---

<!-- Page 64 -->

54

differential equations has been the bottleneck of many crucial scientific and
engineering research. The computer science community could effectively solve
this problem by parallelizing the algorithm and implementing it on sophisticated
hardware.   Also, GPU could be more prevalent in coming times when the
hardware becomes more affordable. Soon, mobile phone devices could have
embedded GPU. Therefore, research about how to harness GPU’s computing
power to solve problems is the need of the hour.

---

<!-- Page 65 -->

REFERENCES




1. Iterative methods for sparse linear systems by Yousef Saad.

2. Parallel Computing : Theory and Practice by Michael J. Quinn.

3. D.P. Koester, S. Ranka, and G. C. Fox(1994),A Parallel Gauss Seidel
   Algorithm for Sparse Power System Matrices,School of Computer and
   Information Science and The Northeast Parallel Architectures Center (NPAC)
   Syracuse University.

4. Zhihui Zhang, Qinghai Miao, Ying Wang(2009),CUDA :Based Jacobis
   Iterative Method,International Forum on Computer Science Technology and
   Applications.

5. https://computing.llnl.gov/tutorials/parallel comp/

6. https://computing.llnl.gov/tutorials/openMP/

7. http://ark.intel.com/products/48768/Intel-Xeon-Processor-E5645-12M-
   Cache-2 40-GHz-5 86-GTs-Intel-QPI

8. http://docs.nvidia.com/cuda/cuda-c-programming-guide/

9. https://cc.iitm.ac.in/node/23




                                      55

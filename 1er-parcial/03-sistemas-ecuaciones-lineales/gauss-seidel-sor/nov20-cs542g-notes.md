<!-- Source: nov20-cs542g-notes.pdf -->

<!-- Page 1 -->

Notes for CS542G (Iterative Solvers for Linear Systems)

                                                         Robert Bridson

                                                      November 20, 2007


1    The Basics

We’re now looking at efficient ways to solve the linear system of equations
                                                              Ax = b
where in this course, we are particularly interested in the case where A is sparse and SPD (symmetric positive-definite). This is
the case for the linear systems we have derived for solving the Poisson equation either from finite differences or the Galerkin
Finite Element Method.
         In the one dimensional case, we saw that A was just tridiagonal for second-order accurate finite differences, or piecewise
linear finite elements. This is a very special class of matrices, which we can solve using Cholesky in the optimal O(n) time—in
fact, LAPACK provides a fast routine for us.
        However, in two or higher dimensions, A has a much more complicated structure and cannot be so easily factored with
Cholesky: the resulting lower triangular factor L must (as has been proven) have significantly more nonzeros than A. Making
this work efficiently is nontrivial, and has some fairly severe theoretical limits on time and space efficiency for some problems
(in particular, solving PDE’s on 3D meshes).
        An alternative is to look at iterative methods. Here we’ll take an initial guess at the solution of the linear system, usually
x0 = 0, and in each iteration improve on it to get a sequence of guesses, or iterates, xk which hopefully will converge to the
correct answer.
       Before getting to methods of constructing these iterates, we need to have an idea of when to stop: how to measure
convergence. Compared to general nonlinear optimization, where it’s hard to say in general if a method has converged or not,
we have it pretty easy here. Define the residual r = b − Ax for a guess x; we have the exact solution if and only if r = 0.
More to the point, looking at the norm of r is a fairly reliable way of determining if we are close to a solution. In fact, going
back to our earlier error analysis of linear systems, the relative error in the solution can be bounded in terms of the residual:
                                                    kx − xexact k        krk
                                                                  ≤ κ(A)
                                                      kxexact k          kbk
where κ(A) is the condition number of the matrix. Assuming that the person who set up the linear system is confident κ(A)
isn’t too large (otherwise, no numerical method can reasonably hope to get an accurate solution!) then it should be fine to say
we are converged when krk is small enough. Typically the condition is something like krk ≤ 10−9 kbk.
       Another look at the SPD problem, which will be useful later, is that the linear system is equivalent to minimizing the
following quadratic:
                                                           1
                                                      min xT Ax − xT b
                                                        x 2
Taking the gradient of this with respect to x gives us the negative residual −r in fact, and so the solution (where r = 0) is a
minimum of the quadratic. This of course relies crucially on A being positive definite, as otherwise it might not have a unique
minimum.


                                                                  1

---

<!-- Page 2 -->

Another question we’ll put to rest now is the question of the initial guess, x0 . One of the possible attractions for iterative
methods is that if for some reason you have a good initial guess, you should be able to save a lot of work. However, it’s usually
convenient for all these methods to be able to assume that the initial guess is all zero: x0 = 0. In fact, if we do have a nonzero
initial guess, we can change the linear system to solve for the ∆x we need to add to that first guess:

                                             Ax = b          ⇔             A(x0 + ∆x) = b
                                                             ⇔             A∆x = b − Ax0
                                                             ⇔             A∆x = r0

So now we’ve reduced it to a new linear system for which the initial guess is ∆x0 = 0, and the right-hand side is actually the
initial residual from the original system. Therefore, we’ll from now on assume that the initial guess is zero.



2     Stationary Methods

The first class of iterative methods we’ll look at for solving linear systems are called stationary. This technically means the
iterative procedure is actually a linear operator: the function which maps the right hand side b to the k’th guess xk is linear.


2.1    Jacobi

Jacobi’s method can be understood by considering the equations one at a time. The i’th equation—i.e. the i’th row from
Ax = b—is this:
                                  Ai1 x1 + Ai2 x2 + . . . + Aii xi + . . . + Ain xn = bi
(Here I’ve switched to using subscripts for indices into a vector, not labelling which iteration we’re on.) If we already have a
reasonable guess for the solution, we can improve it by solving this equation for an improved new xi :

                       Ai1 xold
                            1   + Ai2 xold
                                       2   + . . . + Aii xnew
                                                          i   + . . . + Ain xold
                                                                             n            = bi
                                                                                               bi −
                                                                                                      P         old
                                                                                                      j6=i Aij xj
                                                                       ⇒         xnew
                                                                                  i       =
                                                                                                          Aii
We can simplify the formula a little if we throw in the old value for xi too:

                                                            bi −
                                                                   P        old + A xold
                                                                   j Aij xj             ii i
                                             xnew
                                              i       =
                                                                           Aii
                                                               bi −
                                                                           P         old
                                                                              j Aij xj
                                                      = xold
                                                         i   +
                                                                             Aii
                                                                1
                                                      = xold
                                                         i   +     ri
                                                               Aii
That’s the residual popping up in the last formula. In fact, we can use this now to write the iteration for the whole vector. Let
D = diag(A) be the diagonal part of A: a diagonal matrix with A11 , . . . , Ann down the diagonal. Then Jacobi iteration is:

                                                       xnew = xold + D−1 r

Or, now using subscripts for the iteration again,

                                                          xk+1 = xk + D−1 rk




                                                                   2

---

<!-- Page 3 -->

The big question that looms over this is: does this converge? Do we get closer to the solution as we iterate? Let’s take
a look at what happens to the residual:

                                                rk+1    = b − Axk+1
                                                        = b − A(xk + D−1 rk )
                                                        = b − Axk − AD−1 rk
                                                        = rk − AD−1 rk
                                                        =   (I − AD−1 )rk

Aha—we now see the k’th residual is just (I − AD−1 )k b, which converges to zero only if all the eigenvalues of the iteration
matrix I − AD−1 have magnitude less than one. Unfortunately, this is not always guaranteed to hold—and in general, it’s
harder to check if this condition holds (which might require finding eigenvalues) that just to run Jacobi and see if it works.
       To get a better feel for what Jacobi might be doing, let’s take a look at a model problem, our 2nd order finite difference
method for solving the Poisson equation, in one dimension. Assuming Dirichlet boundary conditions, and after rescaling by
∆x2 , we end up with the following linear system:
                                                                                  
                                            2 −1                       x1           b1
                                         −1 2 −1                   x2   b2 
                                                                    ..  =  .. 
                                                                                  
                                               . .   . .   . .
                                                   .     .     .  .   . 
                                                      −1 2             xn           bn
Entering this into MATLAB for a reasonably large n, and taking a look at the eigenvectors it finds, we can make the guess that
the eigenvectors are sine waves, i.e. guess that the j’th eigenvector has entry i equal to sin(πij/(n + 1)), where both i and j
range over 1 to n. Sure enough, if we plug this into the eigen equation Au = λu

         −1 (sin(π(i − 1)j/(n + 1))) + 2 (sin(πij/(n + 1))) − 1 (sin(π(i + 1)j/(n + 1))) = λj sin(πij/(n + 1))

and use some handy trigonometric formulas, we find it does indeed work, and the eigenvalue is:

                                                  λj = 2 − 2 cos(πj/(n + 1))

In particular, the eigenvalues range strictly between 0 and 4. The minimum eigenvalue corresponds to the lowest frequency
sine wave; the maximum eigenvalue corresponds to the highest frequency. As an aside, something we’ll come back to later, it’s
not too hard to see that the smallest eigenvalue is O(1/n2 ), from the Taylor series expansion of cosine, and since the largest
eigenaluve of O(1) the condition number of A is κ(A) = O(n2 ).
       (As another aside: the trig formulas can be a royal pain to work with. One convenient shortcut
                                                                                                  √     which gets us most of
the way there is to forget about boundary conditions, and just guess the complex exponential exp( −1ωi) for some frequency
ω. Exponentials are much simpler to work with, and of course, sine and cosine really are just linear comobinations of complex
exponentials.)
       Back to Jacobi: for this model problem D is just 2I, twice the identity. So the iteration matrix is just I − 12 A, which
must have eigenvalues strictly between -1 and 1. Thus Jacobi converges! Moreover, we can see that the eigencomponents of the
residual decay at different rates: for medium frequency components, where λ ≈ 2, Jacobi is extremely efficient. But for low
frequency components, where λ ≈ 0, Jacobi hardly changes things at all, and for high frequency components, where λ ≈ 4,
Jacobi essentially just flips the sign back and forth also with very slow decay. Referring back to n, the low and high freqency
components are multiplied by ±1 − O(1/n2 ), necessitating O(n2 ) iterations to converge.


2.2   Gauss-Seidel

One of the obvious criticisms that could be made of Jacobi is that when we derived the new guess at the i’th entry of the solution,
we just used old values for all the other entries. If we’re computing them one after the other (as opposed to independently in


                                                                3

---

<!-- Page 4 -->

parallel), why not use updated solution values as they become available? This gives Gauss-Seidel, a considerably more powerful
iterative method.
       The Gauss-Seidel update can be written as a loop over i, from 1 up to n, solving the i’th equation for the i’th unknown:

             Ai1 xnew
                  1   + Ai2 xnew
                             2   + . . . + Aii xnew
                                                i   + . . . + Ain xold
                                                                   n     = bi
                                                                             bi −
                                                                                    P         new − P j > iA xold
                                                                                     j<i Aij xj             ij j
                                                        ⇒       xnew
                                                                 i       =
                                                                                                  Aii
Compare this with Jacobi to see the difference. Just like with Jacobi we can write it in vector form, by also introducing the
strictly lower triangular part of A, labelled L, and the strictly upper triangular of A, labelled U . Note that A = L + D + U .
Rearranging the solution formula gives:

                           Ai1 xnew
                                1   + Ai2 xnew
                                           2   + . . . + Aii xnew
                                                              i   = b − Aii+1 xold
                                                                               i   − . . . − Ain xold
                                                                                                  n

or simply:
                                                   (L + D)xnew = b − U xold
and thus Gauss-Seidel iteration is:

                                xnew     =   (L + D)−1 (b − U xold )
                                         = (L + D)−1 (b − (L + D + U )xold + (L + D)xold )
                                         = xold + (L + D)−1 (b − Axold )
                                         = xold + (L + D)−1 r

One way to view this is to first observe that the “perfect” (though impractical) iteration xnew = xold + A−1 r would instantly
solve the problem; Jacobi approximated A−1 with D−1 ; Gauss-Seidel uses a better approximation (L + D)−1 .
       Indeed, while we won’t prove it in this course, it can be shown that Gauss-Seidel always works for SPD matrices A,
making it much more robust than Jacobi. For problems where both converge Gauss-Seidel is usually, though not necessarily
always, faster too. For the PDE problem we examined, it turns out to be roughly twice as fast—asymptotically still taking
O(n2 ) iterations though.
        Incidentally, one of the downsides to Gauss-Seidel is that it is apparently inherently sequential, whereas Jacobi was nice
and parallel. However, if A is sparse, it may be possible to use some artful graph theory to expose parallelism in Gauss-Seidel.
View the nonzero pattern of A as the adjacency matrix of a graph on n nodes, i.e. a graph where there is an edge between nodes
i and j if and only if Aij 6= 0. An independent set of nodes is a set where there are no edges between nodes in the set: you
should be able to convince yourself that in Gauss-Seidel we can update an independent set in parallel. If we then colour the
nodes of the graph so that each colour induces an independent set (i.e. the usual notion of graph colouring), we see we can
solve each colour in parallel. For the finite difference discretization of the Poisson problem, it turns out you only need two
colours, alternating as on a chessboard. This is called the “red-black” version of Gauss-Seidel. For reasons we won’t get to in
this course, red-black Gauss-Seidel can be significantly more effective, in some contexts, than regular Gauss-Seidel even when
running in a single thread of execution.


2.3   Successive Over-Relaxation (SOR)

Recall from the preamble that, when we look at the linear system as a quadratic minimization problem, the residual was exactly
the negative gradient. We can interpret both Jacobi and Gauss-Seidel as approximations to Newton’s method:

                                                   xk+1     = xk − H −1 g
                                                            = xk − A−1 (−r)


                                                                4

---

<!-- Page 5 -->

where H = A is the Hessian and g = −r is the gradient. In Jacobi the Hessian is approximated with just its diagonal part, and
in Gauss-Seidel is approximating with the lower triangular part. In both cases we use the natural Newton step length of α = 1.
        However, we saw that Newton can be made a bit more robust or powerful by allowing more general step lengths. This
gives us the idea behind Successive Over-Relaxation, SOR for short. (This peculiar name goes back to a tradition of calling
iterative methods for linear systems “relaxation” methods, probably due to a physical interpretation in terms of underlying PDE
problems, and the notion that Gauss-Seidel successively “relaxes” each equation.) Here we figure if the Gauss-Seidel step takes
us towards the answer, going aggressively a little further might get us there faster:

                                                xk+1 = xk + ω(L + D)−1 rk

Here ω is a parameter; ω = 1 corresponds to plain Gauss-Seidel. Usually faster convergence is possible for well-chosen
1 < ω < 2, but the actual range in which a significant improvement can be had is typically very small and hard to find in
general. That said, for some PDE problems people have worked out optimal parameters, which lead to asymptotically faster
convergence (i.e. more than just a constant factor improvement in the number of iterations).
       We’ll end stationary methods here, though I should point out there are plenty more that people have derived and can be
extremely useful in practice. For example, there is a method called MultiGrid which, for the Poisson problem we’ve studied,
gives an optimal solution (converging in O(1) iterations, independent of n, with O(n) work per iteration). However, MultiGrid
and similarly powerful methods are rather more complicated than we have time for.




                                                              5

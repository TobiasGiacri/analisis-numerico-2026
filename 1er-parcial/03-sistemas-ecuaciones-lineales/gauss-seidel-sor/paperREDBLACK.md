<!-- Source: paperREDBLACK.pdf -->

<!-- Page 1 -->

PAMM · Proc. Appl. Math. Mech. 5, 831–832 (2005) / DOI 10.1002/pamm.200510387




             Performance Optimization for the Parallel Gauss–Seidel Smoother
             Jens Gräbel1 , Bruno Lang2 , and Peer Ueberholz1
             1
                 Department of Computer Science, Niederrhein University of Applied Sciences, Krefeld, Germany
             2
                 Applied Computer Science and Scientific Computing Group, University of Wuppertal, Germany


             Simulation, e.g., in the field of computational fluid dynamics, accounts for a major part of the computing time on high-
             performance systems. Many simulation packages still rely on Gauss–Seidel iteration, either as the main linear solver or
             as a smoother for multigrid schemes. Straight-forward implementations of this solver have efficiency problems on today’s
             most common high-performance computers, i.e., multiprocessor clusters with pronounced memory hierarchies. In this work
             we present two simple techniques for improving the performance of the parallel Gauss–Seidel method for the 3D Poisson
             equation by optimizing cache usage as well as reducing the number of communication steps.

                                                                                             © 2005 WILEY-VCH Verlag GmbH & Co. KGaA, Weinheim




             1      Improving cache usage
We will present our ideas with a well-known model example, namely the standard finite differences approximation to the 3D
Poisson equation ∆φ = f on a box Ω with Dirichlet boundary conditions φ = x on ∂Ω. Recent work [1, 2] shows that the
single-processor performance of the Gauss–Seidel iteration can be improved significantly by a suitable storage scheme for
the grid points. In this section we will introduce an alternative storage scheme that is aimed at improving cache usage. Our
scheme is compatible with the standard parallelization approach (subdivision in one, two, or three directions). It also can be
complemented with a technique for reducing the number of communication steps, which will be described in Section 2.
   The first step in parallelizing the Gauss–Seidel method is to introduce a red–black (or even–odd) ordering of the points.
Since each red point depends only on black points and vice versa, with this ordering all the red points can be updated simul-
taneously in a first half-step, and similarly for the black points in the second half-step. In a distributed memory environment,
parallelization can be achieved by subdividing the grid along one or more axes into subgrids of similar size.
   If all the points of the local grid are stored in a single array then memory accesses will lead to cache lines containing both
red and black points. Since only points of one color are needed in the update, the cache is not used efficiently with this storage
scheme. The diagonal and blocked orderings discussed in [1, 2] lead to a significant improvement, but are much harder to
parallelize. There are several other ways to arrange the points in memory; here we will discuss two of them. The simpler
one (“standard”), which is used in most implementations, is to create two separate arrays for the red and black points; see left
picture in Figure 1. In this case all neighbors of an updated point are located in the other array. Thus one cache line contains
only points of one color, but the accesses to the two arrays are not balanced; see Table 1. For updating a point of one array
one needs 6 accesses to the other array. The second way (“balanced”) is to store the points in two arrays again, but this time
the red and black points are stored separately only within one plane, and the color of points is alternated between the different
planes (right picture in Figure 1). This new storage scheme results in a more balanced distribution of the memory accesses.


                                                                        Table 1 Number of memory accesses (reads, writes)

                                                                        storage scheme                     standard         balanced
                                                                                                          red–black        red–black
                                                                        point to compute                    1r, 1w           1r, 1w
                                                                        neighbors in the same array           —                2r
                                                                        neighbors in the other array          6r               4r
      Fig. 1 Layout of the points in arrays                             ratio of the accesses                2:6              4:4



             2      Reduction of the number of communication steps
In each iteration of the parallel Gauss–Seidel method the whole border of the local grid must be exchanged with the neighbors.
Usually the communication with a neighbor is done in two steps. The red border points are exchanged after the first half-step,
and the second half-step is followed by an exchange of the black border points. Thus the communication time for exchanging
the points along one direction can be approximated by
                                   number of points on the border
             Tcomm = 2 · Ts +                                     ,                                                                      (1)
                                           transfer rate
                                                                                             © 2005 WILEY-VCH Verlag GmbH & Co. KGaA, Weinheim

---

<!-- Page 2 -->

Section 25                                                                                                                                                832


because two communication steps are needed, each with half of the local border. Ts is the startup time of the communication,
which is quite high especially if the points are not stored consecutively in the memory.
   The number of communication steps (but not the volume of data to be exchanged) can be halved by replacing the straight
borders of the standard subdivision with “jagged” borders; see Figure 2. This leads to each border containing only points of
one color, and therefore all points of a border are communicated in one step now, resulting in
                                                                      number of points on the border
                                                    Tcomm = Ts +                                     .
                                                                              transfer rate


                                                                                                    1.4
                                                                                                    1.2
                                                                                                      1




                                                                                          GFLOPs
                                                                                                    0.8
                                                                                                                                      jagged border
                                                                                                    0.6                             standard border
                                                                                                    0.4                                   difference

                                                                                                    0.2
                                                                                                      0
                                                                                                          0   50   100   150 200 250         300   350    400
      Fig. 2 Communication for standard and jagged border
                                                                                                                          lattice size N

                                                                                                   Fig. 3 Performance for standard and jagged border



                          3         Numerical experiments
The experiments were performed on a cluster with two 1.8 GHz Opteron processors per node and a Gigabit Ethernet intercon-
nect. In Figure 3 the parallel performance with standard and jagged borders is compared. The data were obtained on 4 nodes
using standard red–black ordering and one-dimensional subdivision of the grid along the x direction only. The jagged borders
lead to significant improvement of the performance, in particular for small grids which occur frequently if the Gauss–Seidel
method is used as a smoother in deeper levels of a multigrid scheme.
   To assess the effect of the “balanced” memory layout introduced in Section 1, we measured the performance on up to 8
processors with a fixed global grid size. On a single node, the best performance is obtained with the balanced red–black
allocation, which is about 1.5 times faster than the “standard” red–black allocation; see Table 2. Note that with the balanced
layout the performance per processor is better for smaller grids. This effect even dominates the communication cost and leads
to an efficiency larger than one: solving a grid of fixed size on both processors of the node takes less than half the time as
compared to a single-processor run. The superiority of the balanced scheme is also visible if multiple dual-processor nodes
of the cluster are used. While for standard red–black allocation the performance drops from 360 MFlops to 275 MFlops per
processor, when both processors on the dual nodes are used, our balanced red–black allocation is not only faster, but also
scales very nicely; see Figure 4.
                          0.8
                                                          red-black
                          0.7                    balanced red-black
       GFLOPs/Processor




                                                                                   Table 2 Performance in GFlops for different orderings
                          0.6
                          0.5                                                                                      one processor         two processors
                          0.4
                                                                                    grid size                      1293 2573             1293    2573
                          0.3
                          0.2
                                                                                    not optimized                  0.30    0.28          0.50    0.47
                          0.1                                                       standard red–black             0.39    0.36          0.72    0.63
                            0                                                       balanced red–black             0.59    0.54          1.27    1.07
                                0       2      4        6         8       10
                                               Processors

      Fig. 4 Efficiency on a dual Opteron cluster

   In the future we will generalize our reordering ideas to other algorithms and will look at optimized hybrid parallelization
schemes.

                          References
[1] M. Kowarschik, U. Rüde, C. Wei and W. Karl, Cache-aware multigrid methods for solving Poisson’s equation in two dimensions,
    Computing 64(4), 381-399 (2000)
[2] M. Silva, Cache aware data laying for the Gauss–Seidel smoother, Electronic Transactions on Numerical Analysis 15, 66-77 (2003)

                                                                                                              © 2005 WILEY-VCH Verlag GmbH & Co. KGaA, Weinheim

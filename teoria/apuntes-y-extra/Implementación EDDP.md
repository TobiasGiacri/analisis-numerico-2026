<!-- Source: Implementación EDDP.pdf -->

<!-- Page 1 -->

Ejemplo de EDDP – Discretización y Elípticas



Discretización


                  2
                 ∂ U U i−1−2⋅U i +U i +1
                    2
                      →
                 ∂x        Δ x2

---

<!-- Page 2 -->

Ejemplo de EDDP – Discretización y Elípticas



     Elípticas


 2          2
∂ U ∂ U      U i−1 , j−2⋅U i, j +U i+1 , j U i, j−1−2⋅U i, j +U i , j+1
   2
     + 2
         =0→               2
                                          +             2
                                                                        =0
∂x ∂ y                  Δx                           Δy


                                 1,1     2,1




                                 1,2     2,2

---

<!-- Page 3 -->

Ejemplo de EDDP – Discretización y Elípticas

       U i−1, j −2⋅U i , j +U i+1 , j U i , j−1 −2⋅U i , j +U i , j+1
                     2
                                     +               2
                                                                      =0
                  Δx                              Δy
Si los deltas son iguales, los sacamos como factor común

        U i−1 , j−2⋅U i, j +U i+1 , j +U i , j−1 −2⋅U i , j +U i , j+1=0
Reagrupamos

             U i−1 , j +U i+ 1, j +U i, j−1 +U i, j+1 −4⋅U i , j=0
Despejamos Ui,j

                  U i−1, j +U i+1 , j +U i , j−1 +U i , j +1
                                                             =U i, j
                                      4
         Cada nodo es el promedio de los cuatro nodos adyacentes !

---

<!-- Page 4 -->

Ejemplo de EDDP – Discretización y Elípticas


Una forma de implemetar:
        a=0
        b=0
        do i=1,n
            a(i,i)=-4
            if (mod(i,nc)/=0) then
               a(i,i+1)=1
            else
               b(i)=b(i)-fder(i/nc)
            end if
            if (mod(i,nc)/=1) then                       1,1        2,1
               a(i,i-1)=1
            else
               b(i)=b(i)-fizq(i/nc+1)
            end if
            if (i>nc) then                               1,2        2,2
               a(i,i-nc)=1
            else
               b(i)=b(i)-fsup(i)
            end if
            if (i<=(n-nc)) then
               a(i,i+nc)=1
            else
              b(i)=b(i)-finf(i-n+nc)
            end if
        end do

---

<!-- Page 5 -->

Ejemplo de EDDP – Discretización y Elípticas

Otra forma de implemetar:
         M=0.0
         M(0,:)= !los bordes
         do i=1,n-1
           do j=1,n-1
             M(i,j)=( M(i-1,j) + M(i+1,j) + M(i,j-1) + M(i,j+1) ) / 4.0
           end do
         end do




                                1,1      2,1




                                1,2      2,2




         M(0:n,0:n)
         n=3

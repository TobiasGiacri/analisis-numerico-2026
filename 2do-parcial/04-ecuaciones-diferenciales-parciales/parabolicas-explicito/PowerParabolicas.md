<!-- Source: PowerParabolicas.pdf -->

<!-- Page 1 -->

Parabólicas

       2
∂U    ∂ U
    =α 2
 dt   dx

---

<!-- Page 2 -->

Parabólicas, explícito
            j +1         j
 ∂U T −T    i           i
     =                                  j indica tiempo

  dt   dt                               i indica espacio


    2           j            j    j
 ∂ U T          i−1   −2 T +Ti   i +1
    2
      =                   2
 dx                    dx
     j+1    j            j          j   j
T   i  −T  i   T −2T +T i−1        i    i+1
           =α                     2
      dt            dx
  j +1   j dt α  j       j   j
T i =T i + 2 (T i−1 −2T i +T i+1 )
            dx

---

<!-- Page 3 -->

Parabólicas, explícito

    j +1      jdt α j         j   j
T   i      =T + 2 (T i−1 −2T i +T i+1 )
              i
               dx
                                      r


                 j +1          j               j       j
             T   i      =r T   i−1   +(1−2 r )T +rT
                                              i       i +1

---

<!-- Page 4 -->

Parabólicas, explícito

    j +1          j               j       j
T   i      =r T   i−1   +(1−2 r )T +rT
                                 i       i +1

---

<!-- Page 5 -->

Parabólicas, explícito
                 j +1         j                    j   j
              T i =r T i−1 +(1−2 r )T i +rT i +1           Estable para r<1/2




tf=0
do while (tf.lt.30.)
  tant=t
  do i=2,nx-1
    t(i)=r*(tant(i-1)+tant(i+1))+(1-2*r)*tant(i)
  end do
  tf=tf+Dt
end do

---

<!-- Page 6 -->

Parabólicas, implícito

      j +1                 j +1         j +1           j             j        j
−rT   i−1    +( 2+2 r )T   i      −rT   i+1    =r T   i−1   +(2−2r ) T +rT
                                                                     i       i +1




-Estable para cualquier valor de r.

-Mas difícil de implementar (resuelvo un sistema
de ecuaciones por cada paso de tiempo).

---

<!-- Page 7 -->

Parabólicas, implícito
      j +1                 j +1         j +1           j             j        j
−rT   i−1    +( 2+2 r )T   i      −rT   i+1    =r T   i−1   +(2−2r ) T +rT
                                                                     i       i +1

---

<!-- Page 8 -->

Parabólicas, implícito
          j +1                 j +1         j +1           j             j        j
   −rT    i−1    +( 2+2 r )T   i      −rT   i+1    =r T   i−1   +(2−2r ) T +rT
                                                                         i       i +1




do while(time.lt.30)
 error=2*tol
 Tant=T !semilla
 do while (error>tol)
   Terr=T
   do i=2,nx-1
    C=r*Tant(i-1)+(2.-2.*r)*Tant(i)+r*Tant(i+1)
    T(i)=(1./(2.+2.*r))*(C+r*(T(i-1)+T(i+1)))
   enddo
   error=maxval(abs(T-Terr))
 enddo
 time=time+Dt
enddo

---

<!-- Page 9 -->

Parabólicas, borde adiabático




     j +1           j +1    j +1    j               j    j
−rT i−1 +( 2+2 r )T i −rT i+1 =r T i−1 +(2−2r ) T i +rT i +1

                                        r=1

---

<!-- Page 10 -->

Parabólicas, borde con convección

---

<!-- Page 11 -->

Hiperbólicas

---

<!-- Page 12 -->

Hiperbólicas




         MRU, solo en el
         primer paso

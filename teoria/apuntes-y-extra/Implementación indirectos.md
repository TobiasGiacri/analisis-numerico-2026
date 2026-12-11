<!-- Source: Implementación indirectos.pdf -->

<!-- Page 1 -->

Ejemplo de método indirecto - Sistema de Ecuaciones Lineales




El problema que vamos a resolver es:



                  A11*x1+A12*x2+A13*x3=b1
                  A21*x1+A22*x2+A23*x3=b2
                  A31*x1+A32*x2+A33*x3=b3

                                   A es una matriz con los coeficientes de las
                                   ecuaciones (A11, A12,…, A21, A22,…, Ann)


      A*x=b                        x es el vector incógnita (x1, x2,…, xn)

                                   b es el vector de términos independientes
                                   (b1, b2,…, bn)

---

<!-- Page 2 -->

Ejemplo de método indirecto - Sistema de Ecuaciones Lineales



               x1=(b1 – A12*x2 – A13*x3) / A11
               x2=(b2 – A21*x1 – A23*x3) / A22
               x3=(b3 - A31*x1 – A32*x2) / A33


Jacobi: Si x es el vector de la iteración k



      Gauss-Seidel: Si uso los valores k+1 cuando los tengo
                                                disponibles

---

<!-- Page 3 -->

Ejemplo de método indirecto - Sistema de Ecuaciones Lineales

Implementación:

               Jacobi                               Gauss-Seidel
do t=1 , iteraciones                   do t=1 , iteraciones
   do i=1, n                               do i=1, n
      do j=1, n                                do j=1, n
          if (i/=j) then                           if (i/=j) then
            suma=suma + a(i,j)*x(j)                   suma=suma + a(i,j)*x(j)
          end if                                   end if
      end do                                   end do
      xn(i)= (b(i)-suma)/a(i,i)                x(i)= (b(i)-suma)/a(i,i)
   end do                                  end do
   x=xn                                    x=x
end do                                 end do

---

<!-- Page 4 -->

Ejemplo de método indirecto - Sistema de Ecuaciones Lineales

Iteraciones ???

1) fijamos la cantidad de iteraciones con un valor

2) Error en el campo de la incógnita ( |xn – xn-1|<tolerancia )

3) Error en el campo del vector resultado ( |A*xn – b|<tolerancia )


             Se pueden usar 1, 2 o 3 condiciones simultáneamente

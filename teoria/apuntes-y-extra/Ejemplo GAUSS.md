<!-- Source: Ejemplo GAUSS.pdf -->

<!-- Page 1 -->

Ejemplo de método directo - Sistema de Ecuaciones Lineales




El problema que vamos a resolver es:



                  A11*x1+A12*x2+A13*x3=b1
                  A21*x1+A22*x2+A23*x3=b2
                  A31*x1+A32*x2+A33*x3=b3

                                  A es una matriz con los coeficientes de las
                                  ecuaciones (A11, A12,…, A21, A22,…, Ann)


      A*x=b                       x es el vector incógnita (x1, x2,…, xn)

                                  b es el vector de términos independientes
                                  (b1, b2,…, bn)

---

<!-- Page 2 -->

Ejemplo de método directo - Sistema de Ecuaciones Lineales

      5,3*x1 – 3,1*x2 + 2,8*x3 = 5
      6,7*x1 + 7,9*x2 – 7,8*x3 = -3
     – 3,1*x1 + 3,7*x2 + 2,3*x3 = 3

  1,0*x1 – 0,585*x2 + 0,528*x3 = 0,943
      6,7*x1 + 7,9*x2 – 7,8*x3 = -3                        F1=F1/5,3
     – 3,1*x1 + 3,7*x2 + 2,3*x3 = 3

  1,0*x1 – 0,585*x2 + 0,528*x3 = 0,943
0,0*x1 + 11,819*x2 – 11,337*x3 = −9,318                F2=F2 – F1*6,7
     – 3,1*x1 + 3,7*x2 + 2,3*x3 = 3

  1,0*x1 – 0,585*x2 + 0,528*x3 = 0,943
0,0*x1 + 11,819*x2 – 11,337*x3 = −9,318                F3=F3 – F1*-3,1
  0,0*x1 + 1,886*x2 + 3,937*x3 = 5,923

---

<!-- Page 3 -->

Ejemplo de método directo - Sistema de Ecuaciones Lineales

   1,0*x1 – 0,585*x2 + 0,528*x3 = 0,943
                                                                F2=F2/11,819
    0,0*x1 + 1,0*x2 – 0,959*x3 = -0,788
                                                              F3=F3 – F2*1,886
    0,0*x1 + 0,0*x2 + 5,746*x3 = 7,409
Operaciones:

F1=F1/5,3                                 F1=F1/A11
F2=F2 – F1*6,7                            F2=F2 – F1*A21
F3=F3 – F1*-3,1                           F3=F3 – F1*A31

F2=F2/11,819                              F2=F2/A22
F3=F3 – F2*1,886                          F3=F3 – F2*A32

F3=F3/5,746                               F3=F3/A33

Luego de aplicar el algoritmo se hace una sustitución regresiva:

  1,0*x1 – 0,585*x2 + 0,528*x3 = 0,943       x3=1,289
   0,0*x1 + 1,0*x2 – 0,959*x3 = -0,788       x2=-0,788+0,959*x3=0,448
    0,0*x1 + 0,0*x2 + 1,0*x3 = 1,289         x1=0,943+0,585*x2-0,525*x3=0,528

---

<!-- Page 4 -->

Ejemplo de método directo - Sistema de Ecuaciones Lineales

Verificamos:



        Sistema original                                 A*x
  5,3*x1 – 3,1*x2 + 2,8*x3 = 5       5,3*x1 – 3,1*x2 + 2,8*x3 = 5,019
  6,7*x1 + 7,9*x2 – 7,8*x3 = -3     6,7*x1 + 7,9*x2 – 7,8*x3 = −2,977
 – 3,1*x1 + 3,7*x2 + 2,3*x3 = 3     – 3,1*x1 + 3,7*x2 + 2,3*x3 = 2,985

                          5 – 5,019 = 0,019
                       – 3 – ( – 2,977) = – 0,023
                          3 – 2,985 = 0,015

---

<!-- Page 5 -->

Ejemplo de método directo - Sistema de Ecuaciones Lineales

Algoritmo:
n : cantidad de ecuaciones
A_amp : matriz ampliada con el vector b en la columna n+1

F1=F1/A11
F2=F2 – F1*A21            do i=1,n
F3=F3 – F1*A31             A_amp(i,:)=A_amp(i,:)/A_amp(i,i)
                           do j=i+1,n
F2=F2/A22                   A_amp(j,:)=A_amp(j,:)-A_amp(i,:)*A_amp(j,i)
F3=F3 – F2*A32             enddo
                          enddo
F3=F3/A33

Luego de aplicar el algoritmo se hace una sustitución regresiva:

                                         do i=n,1,-1
                                          suma=0.0
x3=1,289                                  do j=i+1,n
x2=-0,788+0,959*x3=0,448                    suma=suma-A_amp(i,j)*x(j)
x1=0,943+0,585*x2-0,525*x3=0,528          enddo
                                         x(i)=suma+A_amp(i,n+1)
                                         enddo

Module Metodos

  Implicit none
  Real(8), Parameter :: h=3.0 !Modificar valor de h
  Integer(8), Parameter :: n=3, m=4, cantnodos=n*m !Modificar cantidades n y m
  Real(8), Parameter :: pi=3.1415927
  Real(8), Parameter :: w=2.0/(1.0+sqrt(1.0-(cos(pi/(h-1.0)))**2)) !Modificar valor de w
  
  Contains
  
  Subroutine Contorno(Mat) !Modificar condiciones de contorno
    Real(8) Mat(0:n+1, 0:m+1)
    Mat(0, 0:m+1)=100
    Mat(n+1, 0:m+1)=20
    Mat(1:n, 0)=20
    Mat(1:n, m+1)=20
  End Subroutine
  
  Subroutine VaciarMat(A)
    Real(8) A(:, :)
    Integer(4) i, j
    Do i=1, cantnodos
      Do j=1, cantnodos
        A(i, j)=0.0
      End Do
    End Do
  End Subroutine
  
  Subroutine CargarSist(A, B, Mat)
    Real(8) A(1:cantnodos, 1:cantnodos), B(1:cantnodos), Mat(0:n+1, 0:m+1)
    Integer(8) i, j, k
    Call VaciarMat(A)
    Do i=1, n
      Do j=1, m
        k=(i-1)*m+j
        A(k, 1:cantnodos)=0.0
        A(k, k)=4.0
        B(k)=0.0
        If (i>1) then
          A(k, k-m)=-1.0
        Else
          B(k)=B(k)+Mat(0, j)
        End If
        If (i<n) then
          A(k, k+m)=-1.0
        Else
          B(k)=B(k)+Mat(n+1, j)
        End If
        If (j>1) then
          A(k, k-1)=-1.0
        Else
          B(k)=B(k)+Mat(i, 0)
        End If
        If (j<m) then
          A(k, k+1)=-1.0
        Else
          B(k)=B(k)+Mat(i, m+1)
        End If
      End Do
    End Do
  End Subroutine
  
  Function NormaM(Vec)
    Real(8) Vec(:), NormaM
    NormaM=Maxval(Abs(Vec))
  End Function
  
  Subroutine Grabar(u, i, x, e)
    Real(8) x(1:cantnodos), e
    Integer(4) u, i, j
    Write(u, '(I3)', Advance='no') i
    Do j=1, cantnodos
      Write(u, '(F10.5)', Advance='no') x(j)
    End Do
    Write(u, '(F10.5)') e
  End Subroutine
  
  Subroutine Jacobi(A, B, x, iter)
    Real(8) A(1:cantnodos, 1:cantnodos), B(1:cantnodos), x(1:cantnodos), xant(1:cantnodos), r(1:cantnodos)
    Integer(4) iter, i, j, k
    x(1:cantnodos)=1.0
    r=MatMul(A, x)-B
    Open(Unit=1, File="iteraciones.dat", Access='sequential', Action='write', Status='replace')
    Call Grabar(1, 0, x, NormaM(r))
    Do k=1, iter
      xant=x
      Do i=1, cantnodos
        x(i)=B(i)/A(i, i)
        Do j=1, i-1
          x(i)=x(i)-A(i, j)*xant(j)/A(i, i)
        End Do
        Do j=i+1, cantnodos
          x(i)=x(i)-A(i, j)*xant(j)/A(i, i)
        End Do
      End Do
      r=MatMul(A, x)-B
      Call Grabar(1, k, x, NormaM(r))
    End Do
    Close(1)
  End Subroutine
  
  Subroutine GaussSeidel(A, B, x, iter)
    Real(8) A(1:cantnodos, 1:cantnodos), B(1:cantnodos), x(1:cantnodos), r(1:cantnodos)
    Integer(4) iter, i, j, k
    x(1:cantnodos)=1.0
    r=MatMul(A, x)-B
    Open(Unit=1, File="iteraciones.dat", Access='sequential', Action='write', Status='replace')
    Call Grabar(1, 0, x, NormaM(r))
    Do k=1, iter
      Do i=1, cantnodos
        x(i)=B(i)/A(i, i)
        Do j=1, i-1
          x(i)=x(i)-A(i, j)*x(j)/A(i, i)
        End Do
        Do j=i+1, cantnodos
          x(i)=x(i)-A(i, j)*x(j)/A(i, i)
        End Do
      End Do
      r=MatMul(A, x)-B
      Call Grabar(1, k, x, NormaM(r))
    End Do
    Close(1)
  End Subroutine
  
  Subroutine Sobrerelajacion(A, B, x, iter)
    Real(8) A(1:cantnodos, 1:cantnodos), B(1:cantnodos), x(1:cantnodos), r(1:cantnodos)
    Integer(4) iter, i
    x(1:cantnodos)=1.0
    r=MatMul(A, x)-B
    Open(Unit=1, File="iteraciones.dat", Access='sequential', Action='write', Status='replace')
    Call Grabar(1, 0, x, NormaM(r))
    Do i=1, iter
      r=MatMul(A, x)-B
      x=x+w*r/(-4.0)
      Call Grabar(1, i, x, NormaM(r))
    End Do
    Close(1)
  End Subroutine
  
  Subroutine CargarMat(Mat, x)
    Real(8) Mat(0:n+1, 0:m+1), x(1:cantnodos)
    Integer(4) i, j
    Do i=1, n
      Do j=1, m
        Mat(i, j)=x((i-1)*m+j)
      End Do
    End Do
  End Subroutine
  
  Subroutine GrabarVal(Mat)
    Real(8) Mat(0:n+1, 0:m+1), x, y
    Integer i, j
    Open(Unit=1, File="valores.dat", Access='sequential', Action='write', Status='replace')
    y=0
    Do i=n+1, 0, -1
      x=0
      Do j=0, m+1
        Write(1, '(3F15.10)') x, y, Mat(i, j)
        x=x+h
      End Do
      Write(1, *)
      y=y+h
    End Do
    Close(1)
  End Subroutine
  
  Subroutine GrabarMat(Mat)
    Real(8) Mat(0:n+1, 0:m+1)
    Integer i, j
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='write', Status='replace')
    Write(1, '(A9)', Advance='no') ""
    Do j=0, m+1
      Write(1, '(F14.2, A1)', Advance='no') j*h, "-"
    End Do
    Write(1, *)
    Write(1, *)
    Do i=0, n+1
      Write(1, '(F7.2, A2)', Advance='no') i*h, "- "
      Do j=0, m+1
        Write(1, '(F15.10)', Advance='no') Mat(i, j)
      End Do
      Write(1, *)
      Write(1, *)
    End Do
    Close(1)
  End Subroutine
  
End Module

Program ElipticasRectangulares

  Use Metodos
  Implicit none
  Real(8) A(1:cantnodos, 1:cantnodos), B(1:cantnodos), x(1:cantnodos), Mat(0:n+1, 0:m+1)
  Integer(4) iter
  Character op
  Call Contorno(Mat)
  Call CargarSist(A, B, Mat)
  op='a'
  Do While (op/='0')
    Call System("clear")
    Write(*, '(A09)') "1- Jacobi"
    Write(*, '(A15)') "2- Gauss-Seidel"
    Write(*, '(A18)') "3- Sobrerelajacion"
    Write(*, '(A21)') "0- Salir del programa"
    Write(*, '(A21)', Advance='no') "Opcion seleccionada: "
    Read(*, *) op
    Call System("clear")
    Select Case(op)
      Case('1')
        Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
        Read(*, *) iter
        Call Jacobi(A, B, x, iter)
        Call CargarMat(Mat, x)
        Call GrabarVal(Mat)
        Call GrabarMat(Mat)
        Call System("gnuplot -persist 'matriz.p'")
      Case('2')
        Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
        Read(*, *) iter
        Call GaussSeidel(A, B, x, iter)
        Call CargarMat(Mat, x)
        Call GrabarVal(Mat)
        Call GrabarMat(Mat)
        Call System("gnuplot -persist 'matriz.p'")
      Case('3')
        Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
        Read(*, *) iter
        Call Sobrerelajacion(A, B, x, iter)
        Call CargarMat(Mat, x)
        Call GrabarVal(Mat)
        Call GrabarMat(Mat)
        Call System("gnuplot -persist 'matriz.p'")
      Case('0')
        Write(*, *) "Fin del programa"
      Case Default
        Write(*, *) "Opcion no valida"
        Read(*, *)
    End Select
  End Do
  
End Program

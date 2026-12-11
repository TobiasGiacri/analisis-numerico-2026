Module MetodosNumericos

  Implicit none
  
  Contains
  
  Subroutine AcomodarFilas(Mat)
    Real(8) Mat(:, :)
    Real(8), Allocatable :: V(:)
    Integer(4) n, m, i, j
    n=Size(Mat, Dim=1)
    m=Size(Mat, Dim=2)
    Allocate(V(m))
    i=1
    j=2
    Do While (i<=n)
      If (Mat(i, i)==0.0) then
        V(1:m)=Mat(i, 1:m)
        If (j>n) then
          j=1
        End If
        Mat(i, 1:m)=Mat(j, 1:m)
        Mat(j, 1:m)=V(1:m)
        If (j<i) then
          i=j
        End If
        j=j+1
      Else
        i=i+1
        j=i+1
      End If
    End Do
    Deallocate(V)
  End Subroutine
  
  Subroutine Gauss(Mat, ok)
    Real(8) Mat(:, :)
    Integer(4) n, m, i, j
    Logical ok
    i=1
    ok=.true.
    n=Size(Mat, Dim=1)
    m=Size(Mat, Dim=2)
    Do While ((i<=n).and.ok)
      If (Mat(i, i)/=0) then
        Mat(i, i+1:m)=Mat(i, i+1:m)/Mat(i, i)
        Mat(i, i)=1.0
        Do j=i+1, n
          Mat(j, i+1:m)=Mat(j, i+1:m)-Mat(i, i+1:m)*Mat(j, i)
          Mat(j, i)=0.0
        End Do
        i=i+1
      Else
        ok=.false.
      End If
    End Do
  End Subroutine
  
  Function xGauss(A, B)
    Real(8) A(:, :), B(:), xGauss(Size(B))
    Real(8), Allocatable :: Mat(:, :), Vec(:)
    Integer(4) n, i, j
    Logical ok
    n=Size(B)
    Allocate(Mat(n, n+1))
    Allocate(Vec(n))
    Do i=1, n
      Mat(i, 1:n)=A(i, 1:n)
    End Do
    Mat(1:n, n+1)=B(1:n)
    Call Gauss(Mat, ok)
    If (ok) then
      Do i=n, 1, -1
        Vec(i)=Mat(i, n+1)
        Do j=i+1, n
          Vec(i)=Vec(i)-Vec(j)*Mat(i, j)
        End Do
      End Do
    Else
      Vec(1:n)=0.0
    End If
    xGauss=Vec
    Deallocate(Vec)
    Deallocate(Mat)
  End Function
  
  Function xRefGauss(A, B, x, cota)
    Real(8) A(:, :), B(:), x(:), cota, xRefGauss(Size(x))
    Real(8), Allocatable :: r(:), deltax(:), xRef(:)
    Integer(4) n
    n=Size(x)
    Allocate(r(n))
    Allocate(deltax(n))
    Allocate(xRef(n))
    r=MatMul(A, x)-B
    xRef=x
    Do While (NormaMVec(r)>cota)
      deltax=xGauss(A, r)
      xRef=x-deltax
      r=MatMul(A, xRef)-B
    End Do
    Deallocate(deltax)
    Deallocate(r)
    xRefGauss=xRef
    Deallocate(xRef)
  End Function
  
  Subroutine GaussJordan(Mat, ok)
    Real(8) Mat(:, :)
    Integer(4) n, m, i, j
    Logical ok
    i=1
    ok=.true.
    n=Size(Mat, Dim=1)
    m=Size(Mat, Dim=2)
    Do While ((i<=n).and.ok)
      If (Mat(i, i)/=0) then
        Mat(i, i+1:m)=Mat(i, i+1:m)/Mat(i, i)
        Mat(i, i)=1.0
        Do j=1, i-1
          Mat(j, i+1:m)=Mat(j, i+1:m)-Mat(i, i+1:m)*Mat(j, i)
          Mat(j, i)=0.0
        End Do
        Do j=i+1, n
          Mat(j, i+1:m)=Mat(j, i+1:m)-Mat(i, i+1:m)*Mat(j, i)
          Mat(j, i)=0.0
        End Do
        i=i+1
      Else
        ok=.false.
      End If
    End Do
  End Subroutine
  
  Function xGaussJordan(A, B)
    Real(8) A(:, :), B(:), xGaussJordan(Size(B))
    Real(8), Allocatable :: Mat(:, :), Vec(:)
    Integer(4) n, i
    Logical ok
    n=Size(B)
    Allocate(Mat(n, n+1))
    Allocate(Vec(n))
    Do i=1, n
      Mat(i, 1:n)=A(i, 1:n)
    End Do
    Mat(1:n, n+1)=B(1:n)
    Call GaussJordan(Mat, ok)
    If (ok) then
      Vec(1:n)=Mat(1:n, n+1)
    Else
      Vec(1:n)=0.0
    End If
    xGaussJordan=Vec
    Deallocate(Vec)
    Deallocate(Mat)
  End Function
  
  Function xRefGaussJordan(A, B, x, cota)
    Real(8) A(:, :), B(:), x(:), cota, xRefGaussJordan(Size(x))
    Real(8), Allocatable :: r(:), deltax(:), xRef(:)
    Integer(4) n
    n=Size(x)
    Allocate(r(n))
    Allocate(deltax(n))
    Allocate(xRef(n))
    r=MatMul(A, x)-B
    xRef=x
    Do While (NormaMVec(r)>cota)
      deltax=xGaussJordan(A, r)
      xRef=x-deltax
      r=MatMul(A, xRef)-B
    End Do
    Deallocate(deltax)
    Deallocate(r)
    xRefGaussJordan=xRef
    Deallocate(xRef)
  End Function
  
  Function Invertida(Mat)
    Real(8) Mat(:, :), Invertida(Size(Mat, Dim=1), Size(Mat, Dim=1))
    Real(8), Allocatable :: MatAmp(:, :)
    Integer(4) n, i
    Logical ok
    n=Size(Mat, Dim=1)
    Allocate(MatAmp(n, 2*n))
    Do i=1, n
      MatAmp(i, 1:n)=Mat(i, 1:n)
      MatAmp(i, n+1:2*n)=0.0
      MatAmp(i, n+i)=1.0
    End Do
    Call GaussJordan(MatAmp, ok)
    If (ok) then
      Do i=1, n
        Invertida(i, 1:n)=MatAmp(i, n+1:2*n)
      End Do
    Else
      Do i=1, n
        Invertida(i, 1:n)=0.0
      End Do
    End If
  End Function
  
  Function xJacobi(A, B, cota)
    Real(8) A(:, :), B(:), cota, xJacobi(Size(B))
    Real(8), Allocatable :: r(:), x(:), xant(:)
    Integer(4) n, i, j, iter
    n=Size(B)
    Allocate(x(n))
    x(1:n)=1.0
    Allocate(r(n))
    r=MatMul(A, x)-B
    iter=0
    Allocate(xant(n))
    xant(1:n)=1.0
    Open(Unit=1, File="residuo.dat", Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File="iteraciones.dat", Access='sequential', Action='write', Status='replace')
    Write(1, '(I3, F15.10)') iter, NormaMVec(r)
    Write(2, '(I3)', Advance='no') iter
    Do i=1, n
      Write(2, '(F15.10)', Advance='no') x(i)
    End Do
    Write(2, *)
    r=MatMul(A, x)-B
    Do While (NormaMVec(r)>cota)
      xant=x
      Do i=1, n
        x(i)=B(i)/A(i, i)
        Do j=1, i-1
          x(i)=x(i)-A(i, j)*xant(j)/A(i, i)
        End Do
        Do j=i+1, n
          x(i)=x(i)-A(i, j)*xant(j)/A(i, i)
        End Do
      End Do
      r=MatMul(A, x)-B
      iter=iter+1
      Write(1, '(I3, F15.10)') iter, NormaMVec(r)
      Write(2, '(I3)', Advance='no') iter
      Do i=1, n
        Write(2, '(F15.10)', Advance='no') x(i)
      End Do
      Write(2, *)
    End Do
    Close(1)
    Close(2)
    Deallocate(xant)
    Deallocate(r)
    xJacobi=x
    Deallocate(x)
  End Function
  
  Function xGaussSeidel(A, B, cota)
    Real(8) A(:, :), B(:), cota, xGaussSeidel(Size(B))
    Real(8), Allocatable :: r(:), x(:)
    Integer(4) n, i, j, iter
    n=Size(B)
    Allocate(x(n))
    x(1:n)=1.0
    Allocate(r(n))
    r=MatMul(A, x)-B
    iter=0
    Open(Unit=1, File="residuo.dat", Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File="iteraciones.dat", Access='sequential', Action='write', Status='replace')
    Write(1, '(I3, F15.10)') iter, NormaMVec(r)
    Write(2, '(I3)', Advance='no') iter
    Do i=1, n
      Write(2, '(F15.10)', Advance='no') x(i)
    End Do
    Write(2, *)
    Do While (NormaMVec(r)>cota)
      Do i=1, n
        x(i)=B(i)/A(i, i)
        Do j=1, i-1
          x(i)=x(i)-A(i, j)*x(j)/A(i, i)
        End Do
        Do j=i+1, n
          x(i)=x(i)-A(i, j)*x(j)/A(i, i)
        End Do
      End Do
      r=MatMul(A, x)-B
      iter=iter+1
      Write(1, '(I3, F15.10)') iter, NormaMVec(r)
      Write(2, '(I3)', Advance='no') iter
      Do i=1, n
        Write(2, '(F15.10)', Advance='no') x(i)
      End Do
      Write(2, *)
    End Do
    Close(1)
    Deallocate(r)
    xGaussSeidel=x
    Deallocate(x)
  End Function
  
  Function DiagDom(Mat, n)
    Real(8) Mat(:, :), Suma
    Integer(4) n, i, j
    Logical DiagDom, Aux
    i=0
    Aux=.true.
    Do While ((Aux).and.(i<n))
      i=i+1
      Suma=0
      Do j=1, i-1
        Suma=Suma+Abs(Mat(i, j))
      End Do
      Do j=i+1, n
        Suma=Suma+Abs(Mat(i, j))
      End Do
      If (Suma>=Abs(Mat(i, i))) then
        Aux=.false.
      End If
    End Do
    DiagDom=Aux
  End Function
  
  Function NormaMVec(Vec)
    Real(8) Vec(:), NormaMVec
    NormaMVec=Maxval(Abs(Vec))
  End Function
  
  Function NormaEVec(Vec)
    Real(8) Vec(:), NormaEVec
    NormaEVec=(Sum(Vec**2))**(1.0/2)
  End Function
  
  Function NormaMMat(Mat)
    Real(8) Mat(:, :), NormaMMat
    NormaMMat=Maxval(Sum(Abs(Mat), 2))
  End Function
  
  Function NormaLMat(Mat)
    Real(8) Mat(:, :), NormaLMat
    NormaLMat=Maxval(Sum(Abs(Mat), 1))
  End Function
  
  Function NormaFMat(Mat)
    Real(8) Mat(:, :), NormaFMat
    NormaFMat=(Sum(Mat**2))**(1.0/2)
  End Function
  
  Function Condicion(Mat)
    Real(8) Mat(:, :), Condicion
    Condicion=NormaMMat(Mat)*NormaMMat(Invertida(Mat))
  End Function

End Module

Program SistemasdeEcuacionesLineales

  Use MetodosNumericos
  Implicit none
  Integer(4) opcion
  opcion=-1
  Do While (opcion/=0)
    Write(*, '(A08)') "1- Gauss"
    Write(*, '(A15)') "2- Gauss-Jordan"
    Write(*, '(A11)') "3- Invertir"
    Write(*, '(A09)') "4- Jacobi"
    Write(*, '(A15)') "5- Gauss-Seidel"
    Write(*, '(A40)') "6- Estrictamente Diagonalmente Dominante"
    Write(*, '(A30)') "7- Norma infinito (M) (Vector)"
    Write(*, '(A28)') "8- Norma Euclidiana (Vector)"
    Write(*, '(A30)') "9- Norma infinito (M) (Matriz)"
    Write(*, '(A20)') "10- Norma L (Matriz)"
    Write(*, '(A31)') "11- Norma de Frobenius (Matriz)"
    Write(*, '(A23)') "12- Numero de Condicion"
    Write(*, '(A21)') "0- Salir del programa"
    Write(*, '(A21)', Advance='no') "Opcion seleccionada: "
    Read(*, *) opcion
    Select Case(opcion)
      Case(1)
        Call opGauss()
      Case(2)
        Call opGaussJordan()
      Case(3)
        Call opInvertir()
      Case(4)
        Call opJacobi()
      Case(5)
        Call opGaussSeidel()
      Case(6)
        Call opDiagDom()
      Case(7)
        Call opNormaMVec()
      Case(8)
        Call opNormaEVec()
      Case(9)
        Call opNormaMMat()
      Case(10)
        Call opNormaLMat()
      Case(11)
        Call opNormaFMat()
      Case(12)
        Call opCondicion()
      Case(0)
        Write(*, '(A16)') "Fin del programa"
      Case Default
        Write(*, '(A16)') "Opcion no valida"
        Read(*, *)
    End Select
  End Do
  
  Contains
  
  Subroutine GrabarMat()
    Real(8) elem
    Integer(4) n, i, j
    Character resp
    !Call System("clear")
    Do While ((resp/="S").and.(resp/="s").and.(resp/="N").and.(resp/="n"))
      Write(*, '(A37)', Advance='no') "Desea grabar una nueva matriz? (S/N) "
      Read(*, *) resp
      !Call System("clear")
    End Do
    If ((resp=="S").or.(resp=="s")) then
      Write(*, '(A32)', Advance='no') "Ingrese dimension de la matriz: "
      Read(*, *) n
      Call System("clear")
      Open(Unit=1, File="matriz.dat", Access='sequential', Action='write', Status='replace')
      Write(1, '(I3)') n
      Do i=1, n
        Do j=1, n
          Write(*, '(A21, I3, A1, I3, A3)', Advance='no') "Ingrese el elemento (", i, ",", j, "): "
          Read(*, *) elem
          Write(1, '(F15.10)', Advance='no') elem
        End Do
        Write(1, *)
      End Do
      Close(1)
     ! Call System("clear")
    End If 
  End Subroutine
  
  Subroutine GrabarVec()
    Real(8) elem
    Integer(4) n, i
    Character resp
    Do While ((resp/="S").and.(resp/="s").and.(resp/="N").and.(resp/="n"))
      Write(*, '(A37)', Advance='no') "Desea grabar un nuevo vector? (S/N) "
      Read(*, *) resp
      Call System("clear")
    End Do
    If ((resp=="S").or.(resp=="s")) then
     ! Call System("clear")
      Write(*, '(A30)', Advance='no') "Ingrese dimension del vector: "
      Read(*, *) n
     ! Call System("clear")
      Open(Unit=1, File="vector.dat", Access='sequential', Action='write', Status='replace')
      Write(1, '(I3)') n
      Do i=1, n
        Write(*, '(A21, I3, A3)', Advance='no') "Ingrese el elemento (", i, "): "
        Read(*, *) elem
        Write(1, '(F15.10)') elem
      End Do
      Close(1)
      !Call System("clear")
    End If
  End Subroutine
  
  Subroutine IngresarVec(Vec)
    Real(8) Vec(:)
    Integer(4) n, i
    n=Size(Vec)
    Do i=1, n
      Read(1, '(F15.10)') Vec(i)
    End Do
  End Subroutine
  
  Subroutine ImprimirMat(Mat)
    Real(8) Mat(:, :)
    Integer(4) n, i, j
    n=Size(Mat, Dim=1)
    !Call System("clear")
    Do i=1, n
      Do j=1, n
        Write(*, '(F10.5)', Advance='no') Mat(i, j)
      End Do
      Write(*, *)
    End Do
    Read(*, *)
    !Call System("clear")
  End Subroutine
  
  Subroutine ImprimirVec(Vec)
    Real(8) Vec(:)
    Integer(4) n, i
    n=Size(Vec)
    !Call System("clear")
    Do i=1, n
      Write(*, '(F10.5)') Vec(i)
    End Do
    Read(*, *)
    !Call System("clear")
  End Subroutine
  
  Subroutine GuardarVec(Vec)
    Real(8) Vec(:)
    Integer(4) n, i
    n=Size(Vec)
    Open(Unit=1, File="solucion.dat", Access='sequential', Action='write', Status='replace')
    Do i=1, n
      Write(1, '(F15.10)') Vec(i)
    End Do
    Close(1)
  End Subroutine
  
  Subroutine GuardarMat(Mat)
    Real(8) Mat(:, :)
    Integer(4) n, i, j
    n=Size(Mat, Dim=1)
    Open(Unit=1, File="invertida.dat", Access='sequential', Action='write', Status='replace')
    Do i=1, n
      Do j=1, n
        Write(1, '(F15.10)', Advance='no') Mat(i, j)
      End Do
      Write(1, *)
    End Do
    Close(1)
  End Subroutine
  
  Subroutine opGauss()
    Real(8), Allocatable ::A(:, :), B(:), x(:)
    Real(8) cota
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(A(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') A(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    Call ImprimirMat(A)
    Call GrabarVec()
    Open(Unit=1, File="vector.dat", Access='sequential', Action='read')
    Read(1, '(I3)')
    Allocate(B(n))
    Do i=1, n
      Read(1, '(F15.10)') B(i)
    End Do
    Close(1)
    Call ImprimirVec(B)
    Allocate(x(n))
    x=xGauss(A, B)
    Write(*, '(A23)', Advance='no') "Ingrese cota de error: "
    Read(*, *) cota
    x=xRefGauss(A, B, x, cota)
    Deallocate(A)
    Deallocate(B)
    Call ImprimirVec(x)
    Call GuardarVec(x)
    Deallocate(x)
  End Subroutine
  
  Subroutine opGaussJordan()
    Real(8), Allocatable :: A(:, :), B(:), x(:)
    Real(8) cota
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(A(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') A(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    Call ImprimirMat(A)
    Call GrabarVec()
    Open(Unit=1, File="vector.dat", Access='sequential', Action='read')
    Read(1, '(I3)')
    Allocate(B(n))
    Do i=1, n
      Read(1, '(F15.10)') B(i)
    End Do
    Close(1)
    Call ImprimirVec(B)
    Allocate(x(n))
    x=xGaussJordan(A, B)
    Write(*, '(A23)', Advance='no') "Ingrese cota de error: "
    Read(*, *) cota
    x=xRefGaussJordan(A, B, x, cota)
    Deallocate(A)
    Deallocate(B)
    Call ImprimirVec(x)
    Call GuardarVec(x)
    Deallocate(x)
  End Subroutine
  
  Subroutine opInvertir()
    Real(8), Allocatable :: Mat(:, :), Inv(:, :)
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(Mat(n, n))
    Allocate(Inv(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') Mat(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    Call ImprimirMat(Mat)
    Inv=Invertida(Mat)
    Call ImprimirMat(Inv)
    Call GuardarMat(Inv)
    Deallocate(Mat)
  End Subroutine
  
  Subroutine opJacobi()
    Real(8), Allocatable :: A(:, :), B(:), x(:)
    Real(8) cota
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(A(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') A(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    Call ImprimirMat(A)
    Call GrabarVec()
    Open(Unit=1, File="vector.dat", Access='sequential', Action='read')
    Read(1, '(I3)')
    Allocate(B(n))
    Do i=1, n
      Read(1, '(F15.10)') B(i)
    End Do
    Close(1)
    Call ImprimirVec(B)
    Allocate(x(n))
    Write(*, '(A23)', Advance='no') "Ingrese cota de error: "
    Read(*, *) cota
    x=xJacobi(A, B, cota)
    Deallocate(A)
    Deallocate(B)
    Call ImprimirVec(x)
    Call GuardarVec(x)
    Deallocate(x)
    !Call System("gnuplot -persist 'Residuo.p'")
  End Subroutine
  
  Subroutine opGaussSeidel()
    Real(8), Allocatable :: A(:, :), B(:), x(:)
    Real(8) cota
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(A(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') A(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    Call ImprimirMat(A)
    Call GrabarVec()
    Open(Unit=1, File="vector.dat", Access='sequential', Action='read')
    Read(1, '(I3)')
    Allocate(B(n))
    Do i=1, n
      Read(1, '(F15.10)') B(i)
    End Do
    Close(1)
    Call ImprimirVec(B)
    Allocate(x(n))
    Write(*, '(A23)', Advance='no') "Ingrese cota de error: "
    Read(*, *) cota
    x=xGaussSeidel(A, B, cota)
    Deallocate(A)
    Deallocate(B)
    Call ImprimirVec(x)
    Call GuardarVec(x)
    Deallocate(x)
     !Call System("gnuplot -persist 'Residuo.p'")
  End Subroutine
  
  Subroutine opDiagDom()
    Real(8), Allocatable :: Mat(:, :)
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(Mat(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') Mat(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    If (DiagDom(Mat, n)) then
      Write(*,'(A60)') "La matriz ingresada es estrictamente diagonalmente dominante"
    Else
      Write(*,'(A63)') "La matriz ingresada NO es estrictamente diagonalmente dominante"
    End If
    Read(*, *)
  End Subroutine
  
  Subroutine opNormaMVec()
    Real(8), Allocatable :: Vec(:)
    Integer(4) n, i
    Call GrabarVec()
    Open(Unit=1, File="vector.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(Vec(n))
    Do i=1, n
      Read(1, '(F15.10)') Vec(i)
    End Do
    Close(1)
    Call ImprimirVec(Vec)
    Write(*, '(A21, F15.10)') "Norma infinito (M): ", NormaMVec(Vec)
    Deallocate(Vec)
  End Subroutine
  
  Subroutine opNormaEVec()
    Real(8), Allocatable :: Vec(:)
    Integer(4) n, i
    Call GrabarVec()
    Open(Unit=1, File="vector.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(Vec(n))
    Do i=1, n
      Read(1, '(F15.10)') Vec(i)
    End Do
    Close(1)
    Call ImprimirVec(Vec)
    Write(*, '(A21, F15.10)') "Norma Euclidiana: ", NormaEVec(Vec)
    Deallocate(Vec)
  End Subroutine
  
  Subroutine opNormaMMat()
    Real(8), Allocatable :: Mat(:, :)
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(Mat(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') Mat(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    Call ImprimirMat(Mat)
    Write(*, '(A21, F15.10)') "Norma infinito (M): ", NormaMMat(Mat)
    Deallocate(Mat)
  End Subroutine
  
  Subroutine opNormaLMat()
    Real(8), Allocatable :: Mat(:, :)
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(Mat(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') Mat(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    Call ImprimirMat(Mat)
    Write(*, '(A21, F15.10)') "Norma L: ", NormaLMat(Mat)
    Deallocate(Mat)
  End Subroutine
  
  Subroutine opNormaFMat()
    Real(8), Allocatable :: Mat(:, :)
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(Mat(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') Mat(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    Call ImprimirMat(Mat)
    Write(*, '(A21, F15.10)') "Norma de Frobenius: ", NormaFMat(Mat)
    Deallocate(Mat)
  End Subroutine
  
  Subroutine opCondicion()
    Real(8), Allocatable :: Mat(:, :)
    Integer(4) n, i, j
    Call GrabarMat()
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(Mat(n, n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F15.10)', Advance='no') Mat(i, j)
      End Do
      Read(1, *)
    End Do
    Close(1)
    Call ImprimirMat(Mat)
    Write(*, '(A21, F15.10)') "Numero de Condicion: ", Condicion(Mat)
    Deallocate(Mat)
  End Subroutine
  
End Program

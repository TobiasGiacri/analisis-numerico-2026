Module Metodos

  Implicit none
  
  Contains
  
  Subroutine VaciarMat(A, n)
    Real(8) A(:, :)
    Integer(4) n, i, j
    Do i=1, n
      Do j=1, n
        A(i, j)=0.0
      End Do
    End Do
  End Subroutine
  
  Subroutine CargarSist(A, B, n)
    Real(8), Allocatable :: A(:, :), B(:)
    Real(8) c
    Integer(4) n, i, j, k
    Call VaciarMat(A, n)
    Write(*, '(A27)', Advance='no') "Ingrese cantidad de nodos: "
    Read(*, *) n
    Allocate(A(1:n, 1:n))
    Allocate(B(1:n))
    Do i=1, n
      A(i, i)=4.0
      Call System("clear")
      k=1
      Write(*, '(A29, I3, A22)', Advance='no') "Ingrese nodo relacionado con ", i," (0 = fin de datos): "
      Read(*, *) j
      Do While (j/=0 .and. k<=4 .and. j<=n)
        A(i, j)=-1.0
        k=k+1
        Write(*, '(A29, I3, A22)', Advance='no') "Ingrese nodo relacionado con ", i," (0 = fin de datos): "
        Read(*, *) j
      End Do
      B(i)=0.0
      Do k=k, 4
        Write(*, '(A31)', Advance='no') "Ingrese condicion de contorno: "
        Read(*, *) c
        B(i)=B(i)+c
      End Do
    End Do
  End Subroutine
  
  Subroutine MostrarSist(A, B, n)
    Real(8) A(:, :), B(:)
    Integer(4) n, i, j
    Call System("clear")
    Write(*, '(A5)', Advance='no') "  0- "
    Do j=1, n
      Write(*, '(I6, A1)', Advance='no') j, "-"
    End Do
    Write(*, *)
    Write(*, *)
    Do i=1, n
      Write(*, '(I3, A2)', Advance='no') i, "- "
      Do j=1, n
        Write(*, '(F7.2)', Advance='no') A(i, j)
      End Do
      Write(*, '(A3, F7.2)') " | ", B(i)
      Write(*, *)
    End Do
    Read(*, *)
    Call System("clear")
  End Subroutine
  
  Subroutine GrabarSist(A, B, n)
    Real(8) A(:, :), B(:)
    Integer(4) n, i, j
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='write', Status='replace')
    Write(1, '(I3)') n
    Do i=1, n
      Do j=1, n
        Write(1, '(F10.5)', Advance='no') A(i, j)
      End Do
      Write(1, '(F10.5)') B(i)
    End Do
    Close(1)
  End Subroutine
  
  Subroutine LeerSist(A, B, n)
    Real(8), Allocatable :: A(:, :), B(:)
    Integer(4) n, i, j
    Open(Unit=1, File="matriz.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(A(1:n, 1:n))
    Allocate(B(1:n))
    Do i=1, n
      Do j=1, n
        Read(1, '(F10.5)', Advance='no') A(i, j)
      End Do
      Read(1, '(F10.5)') B(i)
    End Do
    Close(1)
  End Subroutine
  
  Subroutine Sistema(A, B, n)
    Real(8), Allocatable :: A(:, :), B(:)
    Integer(4) n
    Character op
    op='a'
    Do While (op/='S' .and. op/='s' .and. op/='N' .and. op/='n')
      Call System("clear")
      Write(*, '(A54)', Advance='no') "Desea ingresar un nuevo sistema de ecuaciones? (S/N): "
      Read(*, *) op
    End Do
    If (op=='S' .or. op=='s') then
      Call CargarSist(A, B, n)
      Call GrabarSist(A, B, n)
    Else
      Call LeerSist(A, B, n)
    End If
    Call MostrarSist(A, B, n)
  End Subroutine
  
  Function NormaM(Vec)
    Real(8) Vec(:), NormaM
    NormaM=Maxval(Abs(Vec))
  End Function
  
  Subroutine Grabar(u, i, x, n, e)
    Real(8) x(:), e
    Integer(4) u, i, n, j
    Write(u, '(I3)', Advance='no') i
    Do j=1, n
      Write(u, '(F10.5)', Advance='no') x(j)
    End Do
    Write(u, '(F10.5)') e
  End Subroutine
  
  Subroutine Jacobi(A, B, x, n)
    Real(8) A(:, :), B(:), x(:), xant(1:n), r(1:n)
    Integer(4) n, iter, i, j, k
    Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
    Read(*, *) iter
    x(1:n)=1.0
    r=MatMul(A, x)-B
    Open(Unit=1, File="iteraciones.dat", Access='sequential', Action='write', Status='replace')
    Call Grabar(1, 0, x, n, NormaM(r))
    Do k=1, iter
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
      Call Grabar(1, k, x, n, NormaM(r))
    End Do
    Close(1)
  End Subroutine
  
  Subroutine GaussSeidel(A, B, x, n)
    Real(8) A(:, :), B(:), x(:), r(1:n)
    Integer(4) n, iter, i, j, k
    Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
    Read(*, *) iter
    x(1:n)=1.0
    r=MatMul(A, x)-B
    Open(Unit=1, File="iteraciones.dat", Access='sequential', Action='write', Status='replace')
    Call Grabar(1, 0, x, n, NormaM(r))
    Do k=1, iter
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
      Call Grabar(1, k, x, n, NormaM(r))
    End Do
    Close(1)
  End Subroutine
  
  Subroutine Sobrerelajacion(A, B, x, n)
    Real(8) A(:, :), B(:), x(:), r(1:n), w
    Integer(4) n, iter, i
    Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
    Read(*, *) iter
    x(1:n)=1.0
    r=MatMul(A, x)-B
    Open(Unit=1, File="iteraciones.dat", Access='sequential', Action='write', Status='replace')
    Call Grabar(1, 0, x, n, NormaM(r))
    Write(*, '(A11)', Advance='no') "Ingrese w: "
    Read(*, *) w
    Do i=1, iter
      r=MatMul(A, x)-B
      x=x+w*r/(-4.0)
      Call Grabar(1, i, x, n, NormaM(r))
    End Do
    Close(1)
  End Subroutine
  
End Module

Program ElipticasGenerales

  Use Metodos
  Implicit none
  Real(8), Allocatable :: A(:, :), B(:), x(:)
  Integer(4) n
  Character op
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
        Call Sistema(A, B, n)
        Allocate(x(1:n))
        Call Jacobi(A, B, x, n)
        Deallocate(A, B, x)
      Case('2')
        Call Sistema(A, B, n)
        Allocate(x(1:n))
        Call GaussSeidel(A, B, x, n)
        Deallocate(A, B, x)
      Case('3')
        Call Sistema(A, B, n)
        Allocate(x(1:n))
        Call Sobrerelajacion(A, B, x, n)
        Deallocate(A, B, x)
      Case('0')
        Write(*, *) "Fin del programa"
      Case Default
        Write(*, *) "Opcion no valida"
        Read(*, *)
    End Select
  End Do
End Program

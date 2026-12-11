Module Metodos
  
  Implicit none
  Real(8), Parameter :: e=0.0001, inc=0.005 !Modificar valores
  
  Contains
  
  Subroutine CargarArch(x, y, n)
    Real(8), Allocatable :: x(:), y(:)
    Integer(4) n, i
    Write(*, '(A27)', Advance='no') "Ingrese cantidad de datos: "
    Read(*, *) n
    Open(Unit=1, File="info.dat", Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File="datos.dat", Access='sequential', Action='write', Status='replace')
    Write(1, '(I3)') n
    Allocate(x(1:n), y(1:n))
    Do i=1, n
      Write(*, '(A14, I3, A9)', Advance='no') "Ingrese punto ", i, " (x, y): "
      Read(*, *) x(i), y(i)
      Write(1, '(2F15.10)') x(i), y(i)
      Write(2, '(2F15.10)') x(i), y(i)
    End Do
    Close(1)
    Close(2)
  End Subroutine
  
  Subroutine LeerArch(x, y, n)
    Real(8), Allocatable :: x(:), y(:)
    Integer(4) n, i
    Open(Unit=1, File="info.dat", Access='sequential', Action='read')
    Read(1, '(I3)') n
    Allocate(x(1:n), y(1:n))
    Do i=1, n
      Read(1, '(2F15.10)') x(i), y(i)
    End Do
    Close(1)
  End Subroutine
  
  Subroutine CargarDatos(x, y, n)
    Real(8), Allocatable :: x(:), y(:)
    Integer(4) n
    Character op
    Do While (op/='s' .and. op/='n' .and. op/='S' .and. op/='N')
      Write(*, '(A36)', Advance='no') "Desea ingresar nuevos datos? (S/N): "
      Read(*, *) op
    End Do
    If (op=='S' .or. op=='s') then
      Call CargarArch(x, y, n)
    Else
      Call LeerArch(x, y, n)
    End If
  End Subroutine
  
  Function NormaM(Vec)
    Real(8) Vec(:), NormaM
    NormaM=Maxval(Abs(Vec))
  End Function
  
  Subroutine GrabarIter(u, i, x, o, n, r)
    Real(8) x(o:n), r
    Integer(4) u, i, o, n, j
    Write(u, '(I3)', Advance='no') i
    Do j=o, n
      Write(u, '(F10.5)', Advance='no') x(j)
    End Do
    Write(u, '(F10.5)') r
  End Subroutine
  
  Subroutine GaussSeidel(A, B, x, o, n)
    Real(8) A(o:n, o:n), B(o:n), x(o:n), r(o:n)
    Integer(4) o, n, i, j, k
    x(o:n)=1.0
    r=MatMul(A, x)-B
    Open(Unit=1, File="iteraciones.dat", Access='sequential', Action='write', Status='replace')
    Call GrabarIter(1, 0, x, o, n, NormaM(r))
    k=0
    Do While (NormaM(r)>e)
      k=k+1
      Do i=o, n
        x(i)=B(i)/A(i, i)
        Do j=o, i-1
          x(i)=x(i)-A(i, j)*x(j)/A(i, i)
        End Do
        Do j=i+1, n
          x(i)=x(i)-A(i, j)*x(j)/A(i, i)
        End Do
      End Do
      r=MatMul(A, x)-B
      Call GrabarIter(1, k, x, o, n, NormaM(r))
    End Do
    Close(1)
  End Subroutine
  
  Subroutine Diagonalizar(Mat, o, n, m)
    Real(8) Mat(o:n, o:m)
    Integer(4) o, n, m, i, j
    Do i=o, n
      Mat(i, i+1:m)=Mat(i, i+1:m)/Mat(i, i)
      Mat(i, i)=1.0
      Do j=o, i-1
        Mat(j, i+1:m)=Mat(j, i+1:m)-Mat(i, i+1:m)*Mat(j, i)
        Mat(j, i)=0.0
      End Do
      Do j=i+1, n
        Mat(j, i+1:m)=Mat(j, i+1:m)-Mat(i, i+1:m)*Mat(j, i)
        Mat(j, i)=0.0
      End Do
    End Do
  End Subroutine
  
  Subroutine GaussJordan(A, B, x, o, n)
    Real(8) A(o:n, o:n), B(o:n), x(o:n), Mat(o:n, o:n+1)
    Integer(4) o, n, i
    Do i=0, n
      Mat(i, o:n)=A(i, o:n)
    End Do
    Mat(o:n, n+1)=B(o:n)
    Call Diagonalizar(Mat, o, n, n+1)
    x(o:n)=Mat(o:n, n+1)
  End Subroutine
  
  Subroutine MostrarVec(Vec, o, n)
    Real(8) Vec(o:n)
    Integer(4) o, n, i
    Do i=o, n
      Write(*, '(F10.5)') Vec(i)
    End Do
    Read(*, *)
  End Subroutine
  
  Subroutine MostrarMat(Mat, o, n)
    Real(8) Mat(0:n, 0:n)
    Integer(4) o, n, i, j
    Do i=o, n
      Do j=o, n
        Write(*, '(F10.5)', Advance='no') Mat(i, j)
      End Do
      Write(*, *)
    End Do
    Read(*, *)
  End Subroutine
  
  Function P(x, a, m)
    Real(8) P, x, a(0:m), PAux
    Integer(4) m, i
    PAux=a(0)
    Do i=1, m
      PAux=PAux+a(i)*x**i
    End Do
    P=PAux
  End Function
  
  Subroutine GrabarVal(x, a, n, m)
    Real(8) x(1:n), a(0:m), xi
    Integer(4) n, m
    Open(Unit=1, File="valores.dat", Access='sequential', Action='write', Status='replace')
    xi=x(1)
    Do While (xi<=x(n))
      Write(1, '(2F15.10)') xi, P(xi, a, m)
      xi=xi+inc
    End Do
    Close(1)
  End Subroutine
  
  Subroutine GrabarResInt(a, m)
    Real(8) a(0:m)
    Integer(4) m, i
    Open(Unit=1, File="resultados.dat", Access='sequential', Action='write', Status='replace')
    Do i=0, m
      Write(1, '(A1, I2, A2, F15.10)') "a", i, "= ", a(i)
    End Do
    Close(1)
  End Subroutine
  
  Subroutine Interpolacion(x, y, n)
    Real(8) x(1:n), y(1:n)
    Real(8), Allocatable :: Mat(:, :), Vec(:), a(:)
    Integer(4) n, m, i, j
    m=n-1
    Allocate(Mat(0:m, 0:m), Vec(0:m), a(0:m))
    Do i=0, m
      Do j=0, m
        Mat(i, j)=x(i+1)**j
      End Do
      Vec(i)=y(i+1)
    End Do
    Call GaussJordan(Mat, Vec, a, 0, m)
    Call GrabarResInt(a, m)
    Call GrabarVal(x, a, n, m)
    Call System("gnuplot -persist 'grafico.p'")
    Deallocate(Mat, Vec, a)
  End Subroutine
  
  Subroutine GrabarResN(D, n)
    Real(8) D(1:n)
    Integer(4) n, i
    Open(Unit=1, File="resultados.dat", Access='sequential', Action='write', Status='replace')
    Do i=1, n
      Write(1, '(A1, I2, A2, F15.10)') "D", i, "= ", D(i)
    End Do
    Close(1)
  End Subroutine
  
  Function PNA(s, D, n)
    Real(8) PNA, s, D(1:n), PAux, Fac, Prod
    Integer(4) n, i
    Fac=1.0
    Prod=1.0
    PAux=D(1)
    Do i=1, n-1
      Fac=Fac*i
      Prod=Prod*(s-i+1)
      PAux=PAux+D(i+1)*Prod/Fac
    End Do
    PNA=PAux
  End Function
  
  Subroutine GrabarValNA(x, D, n)
    Real(8) x(1:n), D(1:n), xi, h
    Integer(4) n
    Open(Unit=1, File="valores.dat", Access='sequential', Action='write', Status='replace')
    h=x(2)-x(1)
    xi=x(1)
    Do While (xi<=x(n))
      Write(1, '(2F15.10)') xi, PNA((xi-x(1))/h, D, n)
      xi=xi+inc
    End Do
    Close(1)
  End Subroutine
  
  Subroutine NewtonAscendente(x, y, n)
    Real(8) x(1:n), y(1:n), D(1:n)
    Integer(4) n, i, j
    D(1:n)=y(1:n)
    Do i=2, n
      Do j=n, i, -1
        D(j)=D(j)-D(j-1)
      End Do
    End Do
    Call GrabarResN(D, n)
    Call GrabarValNA(x, D, n)
    Call System("gnuplot -persist 'grafico.p'")
  End Subroutine
  
  Function PND(s, D, n)
    Real(8) PND, s, D(1:n), PAux, Fac, Prod
    Integer(4) n, i
    Fac=1.0
    Prod=1.0
    PAux=D(1)
    Do i=1, n-1
      Fac=Fac*i
      Prod=Prod*(s+i-1)
      PAux=PAux+D(i+1)*Prod/Fac
    End Do
    PND=PAux
  End Function
  
  Subroutine GrabarValND(x, D, n)
    Real(8) x(1:n), D(1:n), xi, h
    Integer(4) n
    Open(Unit=1, File="valores.dat", Access='sequential', Action='write', Status='replace')
    h=x(2)-x(1)
    xi=x(1)
    Do While (xi<=x(n))
      Write(1, '(2F15.10)') xi, PND((xi-x(n))/h, D, n)
      xi=xi+inc
    End Do
    Close(1)
  End Subroutine
  
  Subroutine NewtonDescendente(x, y, n)
    Real(8) x(1:n), y(1:n), D(1:n)
    Integer(4) n, i, j
    D(1:n)=y(n:1:-1)
    Do i=2, n
      Do j=n, i, -1
        D(j)=D(j-1)-D(j)
      End Do
    End Do
    Call GrabarResN(D, n)
    Call GrabarValND(x, D, n)
    Call System("gnuplot -persist 'grafico.p'")
  End Subroutine
  
  Function PNF(xi, x, D, n)
    Real(8) PNF, xi, x(1:n), D(1:n), PAux, Prod
    Integer(4) n, i
    Prod=1.0
    PAux=D(1)
    Do i=1, n-1
      Prod=Prod*(xi-x(i))
      PAux=PAux+D(i+1)*Prod
    End Do
    PNF=PAux
  End Function
  
  Subroutine GrabarValNF(x, D, n)
    Real(8) x(1:n), D(1:n), xi
    Integer(4) n
    Open(Unit=1, File="valores.dat", Access='sequential', Action='write', Status='replace')
    xi=x(1)
    Do While (xi<=x(n))
      Write(1, '(2F15.10)') xi, PNF(xi, x, D, n)
      xi=xi+inc
    End Do
    Close(1)
  End Subroutine
  
  Subroutine NewtonDivididas(x, y, n)
    Real(8) x(1:n), y(1:n), D(1:n)
    Integer(4) n, i, j
    D(1:n)=y(1:n)
    Do i=2, n
      Do j=n, i, -1
        D(j)=(D(j)-D(j-1))/(x(j)-x(j-i+1))
      End Do
    End Do
    Call GrabarResN(D, n)
    Call GrabarValNF(x, D, n)
    Call System("gnuplot -persist 'grafico.p'")
  End Subroutine
  
  Subroutine GrabarResSC(a, b, c, d, n)
    Real(8) a(1:n), b(1:n), c(1:n), d(1:n)
    Integer(4) n, i
    Open(Unit=1, File="resultados.dat", Access='sequential', Action='write', Status='replace')
    Write(1, '(A3, 4A15)') "i", "a", "b", "c", "d"
    Do i=1, n-1
      Write(1, *)
      Write(1, '(I3, 4F15.10)') i, a(i), b(i), c(i), d(i)
    End Do
    Close(1)
  End Subroutine
  
  Subroutine GrabarValSC(b, c, d, x, y, n)
    Real(8) b(1:n), c(1:n), d(1:n), x(1:n), y(1:n), xi
    Integer(4) n, i
    Open(Unit=1, File="valores.dat", Access='sequential', Action='write', Status='replace')
    Do i=1, n-1
      Write(1, '(2F15.10)') x(i), y(i)
      xi=x(i)+inc
      Do While (xi<x(i+1))
        Write(1, '(2F15.10)') xi, y(i)+b(i)*(xi-x(i))+c(i)*(xi-x(i))**2+d(i)*(xi-x(i))**3
        xi=xi+inc
      End Do
    End Do
    Write(1, '(2F15.10)') x(n), y(n)
    Close(1)
  End Subroutine
  
  Subroutine SplinesCubicos(x, y, n)
    Real(8) x(1:n), y(1:n)
    Real(8) b(1:n), c(1:n), d(1:n), h(1:n)
    Real(8) Mat(1:n, 1:n), Vec(1:n)
    Integer(4) n, i, j
    Do i=1, n-1
      h(i)=x(i+1)-x(i)
    End Do
    Mat(1, 1)=1.0
    Do j=2, n
      Mat(1, j)=0.0
    End Do
    Vec(1)=0.0
    Do i=2, n-1
      Do j=1, i-2
        Mat(i, j)=0.0
      End Do
      Mat(i, i-1)=h(i-1)
      Mat(i, i)=2.0*(h(i-1)+h(i))
      Mat(i, i+1)=h(i)
      Do j=i+2, n
        Mat(i, j)=0.0
      End Do
      Vec(i)=3.0*(y(i+1)-y(i))/h(i)-3.0*(y(i)-y(i-1))/h(i-1)
    End Do
    Do j=1, n-1
      Mat(n, j)=0.0
    End Do
    Mat(n, n)=1.0
    Vec(n)=0.0
    Call GaussSeidel(Mat, Vec, c, 1, n)
    Do i=1, n-1
      b(i)=(y(i+1)-y(i))/h(i)-(2.0*c(i)+c(i+1))*h(i)/3.0
      d(i)=(c(i+1)-c(i))/(3.0*h(i))
    End Do
    Call GrabarResSC(y, b, c, d, n)
    Call GrabarValSC(b, c, d, x, y, n)
    Call System("gnuplot -persist 'grafico.p'")
  End Subroutine
  
  Function SumatoriaX(x, m, n)
    Real(8) SumatoriaX, x(1:n), SAux
    Integer(4) m, n, i
    SAux=0.0
    Do i=1, n
      SAux=SAux+x(i)**m
    End Do
    SumatoriaX=SAux
  End Function
  
  Function SumatoriaYX(x, y, m, n)
    Real(8) SumatoriaYX, x(1:n), y(1:n), SAux
    Integer(4) m, n, i
    SAux=0.0
    Do i=1, n
      SAux=SAux+y(i)*x(i)**m
    End Do
    SumatoriaYX=SAux
  End Function
  
  Subroutine GenerarSistMC(Mat, Vec, x, y, n, m)
    Real(8) Mat(0:m, 0:m), Vec(0:m), x(1:n), y(1:n)
    Integer(4) n, m, i, j
    Mat(0, 0)=n
    Do j=1, m
      Mat(0, j)=SumatoriaX(x, j, n)
    End Do
    Vec(0)=SumatoriaYX(x, y, 0, n)
    Do i=1, m
      Do j=0, m-1
        Mat(i, j)=Mat(i-1, j+1)
      End Do
      Mat(i, m)=SumatoriaX(x, m+i, n)
      Vec(i)=SumatoriaYX(x, y, i, n)
    End Do
  End Subroutine
  
  Function SumatoriaE(x, y, a, n, m)
    Real(8) SumatoriaE, x(1:n), y(1:n), a(0:m), SAux
    Integer(4) n, m, i
    SAux=0.0
    Do i=1, n
      SAux=SAux+(y(i)-P(x(i), a, m))**2
    End Do
    SumatoriaE=SAux
  End Function
  
  Function Var(x, y, a, n, m)
    Real(8) Var, x(1:n), y(1:n), a(0:m)
    Integer(4) n, m
    Var=SumatoriaE(x, y, a, n, m)/(n-m-1)
  End Function
  
  Function RMS(x, y, a, n, m)
    Real(8) RMS, x(1:n), y(1:n), a(0:m)
    Integer(4) n, m
    RMS=sqrt(SumatoriaE(x, y, a, n, m)/n)
  End Function
  
  Subroutine MostrarResMC(a, m, VMC, V)
    Real(8) a(0:m), VMC, V
    Integer(4) m, i
    Call System("clear")
    Do i=0, m
      Write(*, '(A1, I2, A1, F15.10)') "a", i, "=", a(i)
    End Do
    Write(*, *)
    Write(*, '(A3, I3)') "m= ", m
    Write(*, '(A5, F15.10)') "RMS= ", VMC
    Write(*, '(A10, F15.10)') "Varianza= ", V
    Read(*, *)
  End Subroutine
  
  Subroutine VaciarRes()
    Open(Unit=1, File="resultados.dat", Access='sequential', Action='write', Status='replace')
    Close(1)
  End Subroutine
  
  Subroutine GrabarResMC(a, m, VMC, V)
    Real(8) a(0:m), VMC, V
    Integer(4) m, i
    Open(Unit=1, File="resultados.dat", Access='append', Action='write')
    Do i=0, m
      Write(1, '(A1, I2, A2, F15.10)') "a", i, "= ", a(i)
    End Do
    Write(1, *)
    Write(1, '(A3, I3)') "m= ", m
    Write(1, '(A5, F15.10)') "RMS= ", VMC
    Write(1, '(A10, F15.10)') "Varianza= ", V
    Write(1, *)
    Write(1, *)
    Close(1)
  End Subroutine
  
  Subroutine MinimosCuadrados(x, y, n)
    Real(8) x(1:n), y(1:n), VMC, V
    Real(8), Allocatable :: Mat(:, :), Vec(:), a(:)
    Integer(4) n, m
    Character op
    op='a'
    m=1
    Call VaciarRes()
    Do While (op/='n' .and. op/='N')
      Allocate(Mat(0:m, 0:m), Vec(0:m), a(0:m))
      Call GenerarSistMC(Mat, Vec, x, y, n, m)
      Call GaussJordan(Mat, Vec, a, 0, m)
      VMC=RMS(x, y, a, n, m)
      V=Var(x, y, a, n, m)
      Call MostrarResMC(a, m, VMC, V)
      Call GrabarResMC(a, m, VMC, V)
      Call GrabarVal(x, a, n, m)
      Call System("gnuplot -persist 'grafico.p'")
      Deallocate(Mat, Vec, a)
      m=m+1
      op='a'
      Do While (op/='s' .and. op/='n' .and. op/='S' .and. op/='N')
        Write(*, '(A18)', Advance='no') "Continuar? (S/N): "
        Read(*, *) op
      End Do
    End Do
    Call System("clear")
    Write(*, '(A10)', Advance='no') "Ingrese m="
    Read(*, *) m
    Allocate(Mat(0:m, 0:m), Vec(0:m), a(0:m))
    Call GenerarSistMC(Mat, Vec, x, y, n, m)
    Call GaussJordan(Mat, Vec, a, 0, m)
    Call GrabarVal(x, a, n, m)
    Call System("gnuplot -persist 'grafico.p'")
    Deallocate(Mat, Vec, a)
  End Subroutine
    
End Module

Program AproxFunc

  Use Metodos
  Implicit none
  Real(8), Allocatable :: x(:), y(:)
  Integer(4) n
  Character op
  op='a'
  Do While (op/='0')
    Call System("clear")
    Write(*, '(A16)') "1- Interpolacion"
    Write(*, '(A20)') "2- Newton Ascendente"
    Write(*, '(A21)') "3- Newton Descendente"
    Write(*, '(A19)') "4- Newton Divididas"
    Write(*, '(A18)') "5- Splines Cubicos"
    Write(*, '(A20)') "6- Minimos Cuadrados"
    Write(*, '(A21)') "0- Salir del programa"
    Write(*, '(A21)', Advance='no') "Opcion seleccionada: "
    Read(*, *) op
    Call System("clear")
    Select Case(op)
      Case('1')
        Call CargarDatos(x, y, n)
        Call Interpolacion(x, y, n)
        Deallocate(x, y)
      Case('2')
        Call CargarDatos(x, y, n)
        Call NewtonAscendente(x, y, n)
        Deallocate(x, y)
      Case('3')
        Call CargarDatos(x, y, n)
        Call NewtonDescendente(x, y, n)
        Deallocate(x, y)
      Case('4')
        Call CargarDatos(x, y, n)
        Call NewtonDivididas(x, y, n)
        Deallocate(x, y)
      Case('5')
        Call CargarDatos(x, y, n)
        Call SplinesCubicos(x, y, n)
        Deallocate(x, y)
      Case('6')
        Call CargarDatos(x, y, n)
        Call MinimosCuadrados(x, y, n)
        Deallocate(x, y)
      Case('0')
        Write(*, '(A16)') "Fin del programa"
      Case Default
        Write(*, '(A15)') "Opcion invalida"
    End Select
  End Do
  
End Program

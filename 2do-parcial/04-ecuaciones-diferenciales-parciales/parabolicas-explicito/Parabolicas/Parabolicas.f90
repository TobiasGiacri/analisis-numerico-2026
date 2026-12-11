Module Metodos

  Implicit none
  Real(8), Parameter :: x0=0.0, xf=20.0, t0=0.0, tf=600.0 !Modificar intervalos
  Real(8), Parameter :: u0=0.0, uf=10.0 !Modificar condiciones de contorno
  Real(8), Parameter :: k=0.119, cp=1.0, dx=4.0, r=1.0 !Modificar valores
  Real(8), Parameter :: e=0.000001 !Modificar error de Gauss-Seidel
  Real(8), Parameter :: dt=r*cp*(dx**2)/k
  Real(8), Parameter :: pi=3.1415927
  Integer(4), Parameter :: n=nint((xf-x0)/dx)+1
  
  Contains
  
  Function CondIn(x) !Modificar condiciones iniciales
    Real(8) CondIn, x
    CondIn=2.0+0.0*x
  End Function
  
  Subroutine Iniciarv(v)
    Real(8) v(0:n)
    Integer(4) i
    v(0)=t0
    v(1)=u0
    Do i=2, n-1
      v(i)=CondIn(x0+(i-1)*dx)
    End Do
    v(n)=uf
  End Subroutine
  
  Subroutine VaciarMat(A)
    Real(8) A(2:n-1, 2:n-1)
    Integer(4) i, j
    Do i=2, n-1
      Do j=2, n-1
        A(i, j)=0.0
      End Do
    End Do
  End Subroutine
  
  Subroutine CargarSist(A, B, v)
    Real(8) A(2:n-1, 2:n-1), B(2:n-1), v(0:n)
    Integer(4) i
    Call VaciarMat(A)
    A(2, 2)=2+2*r
    A(2, 3)=-r
    B(2)=2*r*v(1)+(2-2*r)*v(2)+r*v(3)
    Do i=3, n-2
      A(i, i)=2+2*r
      A(i, i-1)=-r
      A(i, i+1)=-r
      B(i)=r*v(i-1)+(2-2*r)*v(i)+r*v(i+1)
    End Do
    A(n-1, n-1)=2+2*r
    A(n-1, n-2)=-r
    B(n-1)=r*v(n-2)+(2-2*r)*v(n-1)+2*r*v(n)
  End Subroutine
  
  Function NormaM(Vec)
    Real(8) Vec(:), NormaM
    NormaM=Maxval(Abs(Vec))
  End Function
  
  Subroutine GaussSeidel(A, B, x)
    Real(8) A(2:n-1, 2:n-1), B(2:n-1), x(2:n-1), r(2:n-1)
    Integer(4) i, j
    x(2:n-1)=1.0
    r=MatMul(A, x)-B
    Do While (NormaM(r)>e)
      Do i=2, n-1
        x(i)=B(i)/A(i, i)
        Do j=2, i-1
          x(i)=x(i)-A(i, j)*x(j)/A(i, i)
        End Do
        Do j=i+1, n-1
          x(i)=x(i)-A(i, j)*x(j)/A(i, i)
        End Do
      End Do
      r=MatMul(A, x)-B
    End Do
  End Subroutine
  
  Function vExpl(v)
    Real(8) vExpl(0:n), v(0:n)
    Integer(4) i
    vExpl(0)=v(0)+dt
    vExpl(1)=v(1)
    Do i=2, n-1
      vExpl(i)=r*(v(i-1)+v(i+1))+(1-2*r)*v(i)
    End Do
    vExpl(n)=v(n)
  End Function
  
  Function vCrNi(v)
    Real(8) vCrNi(0:n), v(0:n), A(2:n-1, 2:n-1), B(2:n-1), x(2:n-1)
    Integer(4) i
    Call CargarSist(A, B, v)
    Call GaussSeidel(A, B, x)
    vCrNi(0)=v(0)+dt
    vCrNi(1)=v(1)
    Do i=2, n-1
      vCrNi(i)=x(i)
    End Do
    vCrNi(n)=v(n)
  End Function
  
  Subroutine Grabar(u, v)
    Real(8) v(0:n)
    Integer(4) u, i
    Do i=0, n
      Write(u, '(F10.5)', Advance='no') v(i)
    End Do
    Write(u, *)
  End Subroutine
  
  Subroutine Explicito()
    Real(8) v(0:n)
    Call Iniciarv(v)
    Open(Unit=1, File="valores.dat", Access='sequential', Action='write', Status='replace')
    Call Grabar(1, v)
    Do While (v(0)<tf)
      v=vExpl(v)
      Call Grabar(1, v)
    End Do
    Close(1)
  End Subroutine
  
  Subroutine CrankNicolson()
    Real(8) v(0:n)
    Call Iniciarv(v)
    Open(Unit=1, File="valores.dat", Access='sequential', Action='write', Status='replace')
    Call Grabar(1, v)
    Do While (v(0)<tf)
      v=vCrNi(v)
      Call Grabar(1, v)
    End Do
    Close(1)
  End Subroutine
  
  Subroutine BuscarT()
    Real(8) t1, t
    Integer(4) i
    Write(*, '(A20)', Advance='no') "Ingrese valor de t: "
    Read(*, *) t1
    Read(1, '(F10.5)', Advance='no') t
    i=1
    Do While (t<t1)
      Read(1, *)
      Read(1, '(F10.5)', Advance='no') t
      i=i+1
    End Do
    Write(*, '(A2, F10.5)') "t=", t
    Write(*, '(A5, I3)') "Fila ", i
  End Subroutine
  
  Subroutine GrabarT()
    Real(8) x, u
    Integer(4) i
    x=x0
    Open(Unit=2, File="grafico.dat", Access='sequential', Action='write', Status='replace')
    Do i=2, n+1
      Read(1, '(F10.5)', Advance='no') u
      Write(2, '(2F10.5)') x, u
      x=x+dx
    End Do
    Close(2)
  End Subroutine
  
  Subroutine GraficarT()
    Open(Unit=1, File="valores.dat", Access='sequential', Action='read')
    Call BuscarT()
    Call GrabarT()
    Close(1)
    Call System("gnuplot -persist 'grafico.p'")
    Read(*, *)
  End Subroutine
  
  Subroutine GraficarX()
    Real(8) x1, x, t, u
    Integer(4) i
    Write(*, '(A20)', Advance='no') "Ingrese valor de x: "
    Read(*, *) x1
    Open(Unit=1, File="valores.dat", Access='sequential', Action='read')
    Open(Unit=2, File="grafico.dat", Access='sequential', Action='write', Status='replace')
    Read(1, '(F10.5)', Advance='no') t
    x=x0
    i=2
    Read(1, '(F10.5)', Advance='no') u
    Do While (x<x1)
      x=x+dx
      i=i+1
      Read(1, '(F10.5)', Advance='no') u
    End Do
    Read(1, *)
    Write(2, '(2F10.5)') t, u
    Write(*, '(A2, F10.5)') "x=", x
    Write(*, '(A8, I3)') "Columna ", i
    Do While (t<tf)
      Read(1, '(F10.5)', Advance='no') t
      x=x0
      Read(1, '(F10.5)', Advance='no') u
      Do While (x<x1)
        x=x+dx
        Read(1, '(F10.5)', Advance='no') u
      End Do
      Read(1, *)
      Write(2, '(2F10.5)') t, u
    End Do
    Close(1)
    Close(2)
    Call System("gnuplot -persist 'grafico.p'")
    Read(*, *)
  End Subroutine

End Module

Program Parabolicas

  Use Metodos
  Implicit none
  Character op
  op='a'
  Do While (op/='0')
    Call System("clear")
    Write(*, '(A19)') "1- Metodo explicito"
    Write(*, '(A17)') "2- Crank-Nicolson"
    Write(*, '(A13)') "3- Graficar t"
    Write(*, '(A13)') "4- Graficar x"
    Write(*, '(A21)') "0- Salir del programa"
    Write(*, '(A21)', Advance='no') "Opcion seleccionada: "
    Read(*, *) op
    Call System("clear")
    Select Case (op)
      Case('1')
        Call Explicito()
      Case('2')
        Call CrankNicolson()
      Case('3')
        Call GraficarT()
      Case('4')
        Call GraficarX()
      Case('0')
        Write(*, '(A16)') "Fin del programa"
      Case Default
        Write(*, '(A15)') "Opcion invalida"
        Read(*, *)
    End Select
  End Do

End Program

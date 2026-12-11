Module Metodos
  
  Implicit none
  Real(8), Parameter :: x0=0.0, xf=1.0, t0=0.0, tf=500.0 !Modificar intervalos
  Real(8), Parameter :: u0=0.0, uf=0.0 !Modificar condiciones de contorno
  Real(8), Parameter :: Tgw=0.0025, dx=0.05 !Modificar valores
  Real(8), Parameter :: dt=dx/sqrt(Tgw)
  Real(8), Parameter :: pi=3.1415927
  Integer(4), Parameter :: n=nint((xf-x0)/dx)+1
  
  Contains
  
  Function CondIn(x) !Modificar condiciones iniciales
    Real(8) CondIn, x
    If (x<=0.4) then
      CondIn=150.0*x
    Else
      CondIn=100.0*(1.0-x)
    End If
  End Function
  
  Function v(x) !Modificar velocidades iniciales
    Real(8) v, x
    v=0.0*x
  End Function
  
  Subroutine IniciarVec(Vec)
    Real(8) Vec(0:n)
    Integer(4) i
    Vec(0)=t0
    Vec(1)=u0
    Do i=2, n-1
      Vec(i)=CondIn(x0+(i-1)*dx)
    End Do
    Vec(n)=uf
  End Subroutine
  
  Function PrimerVec(Vec)
    Real(8) PrimerVec(0:n), Vec(0:n)
    Integer(4) i
    PrimerVec(0)=Vec(0)+dt
    PrimerVec(1)=Vec(1)
    Do i=2, n-1
      PrimerVec(i)=(Vec(i+1)+Vec(i-1))/2+v(x0+(i-1)*dx)*dt
    End Do
    PrimerVec(n)=Vec(n)
  End Function
  
  Subroutine NuevoVec(Vec, VecAnt)
    Real(8) Vec(0:n), VecAnt(0:n), VecSig(0:n)
    Integer(4) i
    VecSig(0)=Vec(0)+dt
    VecSig(1)=Vec(1)
    Do i=2, n-1
      VecSig(i)=Vec(i-1)+Vec(i+1)-VecAnt(i)
    End Do
    VecSig(n)=Vec(n)
    VecAnt=Vec
    Vec=VecSig
  End Subroutine
  
  Subroutine Grabar(u, Vec)
    Real(8) Vec(0:n)
    Integer(4) u, i
    Do i=0, n
      Write(u, '(F10.5)', Advance='no') Vec(i)
    End Do
    Write(u, *)
  End Subroutine
  
  Subroutine Calcular()
    Real(8) Vec(0:n), VecAnt(0:n)
    Call IniciarVec(VecAnt)
    Open(Unit=1, File="valores.dat", Access='sequential', Action='write', Status='replace')
    Call Grabar(1, VecAnt)
    Vec=PrimerVec(VecAnt)
    Do While (Vec(0)<=tf)
      Call Grabar(1, Vec)
      Call NuevoVec(Vec, VecAnt)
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
    Do While (t<tf-dt)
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

Program Hiperbolicas

  Use Metodos
  Implicit none
  Character op
  op='a'
  Do While (op/='0')
    Call System("clear")
    Write(*, '(A11)') "1- Calcular"
    Write(*, '(A13)') "2- Graficar t"
    Write(*, '(A13)') "3- Graficar x"
    Write(*, '(A21)') "0- Salir del programa"
    Write(*, '(A21)', Advance='no') "Opcion seleccionada: "
    Read(*, *) op
    Call System("clear")
    Select Case (op)
      Case('1')
        Call Calcular()
      Case('2')
        Call GraficarT()
      Case('3')
        Call GraficarX()
      Case('0')
        Write(*, '(A16)') "Fin del programa"
      Case Default
        Write(*, '(A15)') "Opcion invalida"
        Read(*, *)
    End Select
  End Do
  
End Program

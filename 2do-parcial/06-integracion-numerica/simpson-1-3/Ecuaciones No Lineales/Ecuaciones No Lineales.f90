Module Metodos

  Implicit none
  
  Contains
  
  Function f(x) !Modificar funcion
    Real(8) f, x, aux1, aux2
    aux1=(20.11-1.5358*(x-63.45)+0.03*(x-63.45)**2+0.0098*(x-63.45)**3-17.34)
    aux2=(-1.5358+0.06*(x-63.45)+0.0294*(x-63.45)**2)
    f=2.0*(x-66.53)+2.0*aux1*aux2
  End Function
  
  Function fp(x) !Modificar derivada
    Real(8) fp, x
    fp=-2.0/(x-1.0)**2.0-3.0*cos(3.0*x)
  End Function
  
  Function g(x) !Modificar funcion g
    Real(8) g, x
    g=asin((x+1.0)/(x-1.0))/3.0
  End Function
  
  Subroutine Grabar(u, i, x, e)
    Real(8) x, e
    Integer(4) u, i
    Write(u, '(I4, 2F20.10)') i, x, e
  End Subroutine
  
  Function fpmax(a, b)
    Real(8) a, b, inc, i, fpmax, fpact
    inc=(b-a)/100.0
    fpmax=fp(a)
    i=a+inc
    Do While (i<=b)
      fpact=fp(i)
      If (abs(fpact)>abs(fpmax)) then
        fpmax=fpact
      End If
      i=i+inc
    End Do
  End Function
  
  Subroutine Biseccion(a, b, iter)
    Real(8) a, b, c
    Integer(4) iter, i
    c=(a+b)/2.0
    i=1
    Open(Unit=1, File='valores.dat', Access='sequential', Action='write', Status='replace')
    Do While (i<iter .and. f(c)/=0.0)
      Call Grabar(1, i, c, (b-a)/2)
      If (f(a)*f(c)<0.0) then
        b=c
      Else
        a=c
      End If
    c=(a+b)/2.0
    i=i+1
    End Do
    Call Grabar(1, i, c, (b-a)/2)
    Close(1)
  End Subroutine
  
  Subroutine PuntoFijo(a, b, iter)
    Real(8) a, b
    Integer(4) i, iter
    a=(a+b)/2.0
    Open(Unit=1, File='valores.dat', Access='sequential', Action='write', Status='replace')
    Call Grabar(1, 0, a, f(a))
    Do i=1, iter
      a=g(a)
      Call Grabar(1, i, a, f(a))
    End Do
    Close(1)
  End Subroutine
  
  Subroutine PuntoFijoSist(a, b, iter)
    Real(8) a, b, lambda
    Integer(4) i, iter
    lambda=fpmax(a, b)
    Write(*, '(A17, F20.10)') "Derivada maxima: ", lambda
    lambda=1/lambda
    Write(*, '(A8, F20.10)') "Lambda: ", lambda
    Read(*, *)
    a=(a+b)/2.0
    Open(Unit=1, File='valores.dat', Access='sequential', Action='write', Status='replace')
    Call Grabar(1, 0, a, f(a))
    Do i=1, iter
      a=a-lambda*f(a)
      Call Grabar(1, i, a, f(a))
    End Do
    Close(1)
  End Subroutine
  
  Subroutine Newton(a, b, iter)
    Real(8) a, b
    Integer(4) i, iter
    a=(a+b)/2.0
    Open(Unit=1, File='valores.dat', Access='sequential', Action='write', Status='replace')
    Call Grabar(1, 0, a, f(a))
    Do i=1, iter
      a=a-f(a)/fp(a)
      Call Grabar(1, i, a, f(a))
    End Do
    Close(1)
  End Subroutine

End Module

Program EqNoLineales

  Use Metodos
  Implicit none
  
  Real(8) a, b
  Integer(4) iter
  Character op
  op="A"
  Do While (op/="0")
    Call System("clear")
    Write(*, '(A19)') "1- Graficar funcion"
    Write(*, '(A12)') "2- Biseccion"
    Write(*, '(A13)') "3- Punto fijo"
    Write(*, '(A25)') "4- Punto fijo sistematico"
    Write(*, '(A09)') "5- Newton"
    Write(*, '(A21)') "0- Salir del programa"
    Write(*, '(A21)', Advance='no') "Opcion seleccionada: "
    Read(*, *) op
    Call System("clear")
    If (op>="2" .and. op<="4") then
      Write(*, '(A29)', Advance='no') "Ingrese el intervalo [a, b]: "
      Read(*, *) a, b
      Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
      Read(*, *) iter
    End If
    Select Case(op)
      Case("1")
        Call System("gnuplot -persist 'Funcion.p'")
      Case("2")
        Call Biseccion(a, b, iter)
      Case("3")
        Call PuntoFijo(a, b, iter)
      Case("4")
        Call PuntoFijoSist(a, b, iter)
      Case("5")
        Call Newton(a, b, iter)
      Case("0")
        Write(*, '(A16)') "Fin del programa"
      Case Default
        Write(*, '(A17)') "Opcion incorrecta"
    End Select
  End Do
  
End Program

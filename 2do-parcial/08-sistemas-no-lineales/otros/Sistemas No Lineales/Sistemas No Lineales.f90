Module Metodos

  Implicit none
  Integer(4), Parameter :: canteq=3, doble=2*canteq !Modificar cantidad de ecuaciones
  Real(8), Parameter :: pi=3.1415927
  
  Contains
  
  Function F(V) !Modificar sistema de ecuaciones
    Real(8) F(1:canteq), V(1:canteq)
     F(1) = 3*v(1)-cos(v(2)*v(3))-0.5 !VAS AGREGANDO LAS FUNCIONES QUE TE DE LA CONSIGNA V(1) ES X, V(2) ES Y
     F(2) = v(1)**2.-81*((v(2)+0.1)**2.)+sin(v(3))+1.06
     F(3) = exp(-v(1)*v(2))+20.*v(3)+((10*pi-3.)/3.)                      
  End Function
  
  Function J(V) !Modificar matriz Jacobiana
    Real(8) J(1:canteq, 1:canteq), V(1:canteq)
   J(1,1) = 3.
   J(1,2) =  -sin(v(2)*v(3))*v(3)
   J(1,3) =  -sin(v(2)*v(3))*v(2)
   J(2,1) = 2.*v(1)
   J(2,2) = 162.
   J(2,3) = cos(v(2))
   J(3,1) = -v(2)*exp(-v(1)*v(2))
   J(3,2) = -v(1)*exp(-v(1)*v(2))
   J(3,3) =  20.
  End Function
  
  Subroutine CargarV(V) !Modificar valores iniciales
    Real(8) V(1:canteq)
    V(1)=0.1
    V(2)=0.1
    V(3)=-0.1
  End Subroutine
  
  Function Fp(V)
    Real(8) Fp(1:canteq), V(1:canteq), Jaux(1:canteq, 1:canteq)
    Integer(4) i
    Jaux=J(V)
    Do i=1, canteq
      Fp(i)=Jaux(i, i)
    End Do
  End Function
  
  Subroutine GaussJordan(M)
    Real(8) M(1:canteq, 1:doble)
    Integer(4) i, j
    Do i=1, canteq
      M(i, i+1:doble)=M(i, i+1:doble)/M(i, i)
      M(i, i)=1.0
      Do j=1, i-1
        M(j, i+1:doble)=M(j, i+1:doble)-M(i, i+1:doble)*M(j, i)
        M(j, i)=0.0
      End Do
      Do j=i+1, canteq
        M(j, i+1:doble)=M(j, i+1:doble)-M(i, i+1:doble)*M(j, i)
        M(j, i)=0.0
      End Do
    End Do
  End Subroutine

  Function Invertida(M)
    Real(8) Invertida(1:canteq, 1:canteq), M(1:canteq, 1:canteq), MAmp(1:canteq, 1:doble)
    Integer(4) i, j
    Do i=1, canteq
      MAmp(i, 1:canteq)=M(i, 1:canteq)
      Do j=canteq+1, canteq+i-1
        MAmp(i, j)=0.0
      End Do
      MAmp(i, canteq+i)=1.0
      Do j=canteq+i+1, doble
        MAmp(i, j)=0.0
      End Do
    End Do
    Call GaussJordan(MAmp)
    Do i=1, canteq
      Invertida(i, 1:canteq)=MAmp(i, canteq+1:doble)
    End Do
  End Function
  
  Function NormaM(V)
    Real(8) V(1:canteq), NormaM
    NormaM=MaxVal(Abs(V))
  End Function
  
  Subroutine Grabar(u, i, V, dV)
    Real(8) V(1:canteq), dV
    Integer(4) u, i, j
    Write(u, '(I4)', Advance='no') i
    Do j=1, canteq
      Write(u, '(F20.10)', Advance='no') V(j)
    End Do
    Write(u, '(2F20.10)') NormaM(F(V)), dV
  End Subroutine
  
  Subroutine PuntoFijo(V, iter)
    Real(8) V(1:canteq), lambda(1:canteq, 1:canteq), dV(1:canteq)
    Integer(4) iter, i
    Call CargarV(V)
    lambda=Invertida(J(V))
    Open(Unit=1, File='valores.dat', Access='sequential', Action='write', Status='replace')
    dV=MatMul(lambda, F(V))
    Call Grabar(1, 0, V, NormaM(dV))
    Do i=1, iter
      V=V-dV
      Call Grabar(1, i, V, NormaM(dV))
      dV=MatMul(lambda, F(V))
    End Do
    Close(1)
  End Subroutine
  
  Subroutine Newton(V, iter)
    Real(8) V(1:canteq), dV(1:canteq)
    Integer(4) iter, i
    Call CargarV(V)
    Open(Unit=1, File='valores.dat', Access='sequential', Action='write', Status='replace')
    dV=MatMul(Invertida(J(V)), F(V))
    Call Grabar(1, 0, V, NormaM(dV))
    Do i=1, iter
      V=V-dV
      Call Grabar(1, i, V, NormaM(dV))
      dV=MatMul(Invertida(J(V)), F(V))
    End Do
  End Subroutine
  
  Subroutine NewtonModificado(V, iter)
    Real(8) V(1:canteq), dV(1:canteq)
    Integer(4) iter, i
    Call CargarV(V)
    Open(Unit=1, File='valores.dat', Access='sequential', Action='write', Status='replace')
    dV=F(V)/Fp(V)
    Call Grabar(1, 0, V, NormaM(dV))
    Do i=1, iter
      V=V-dV
      Call Grabar(1, i, V, NormaM(dV))
      dV=F(V)/Fp(V)
    End Do
  EndSubroutine

End Module

Program SistNoLineales

  Use Metodos
  Implicit none
  Character op
  op="9"
  Do While (op/="0")
    Write(*, '(A13)') "1- Punto Fijo"
    Write(*, '(A09)') "2- Newton"
    Write(*, '(A20)') "3- Newton Modificado"
    Write(*, '(A21)') "0- Salir del programa"
    Write(*, '(A21)', Advance='no') "Opcion seleccionada: "
    Read(*, *) op
    Select Case(op)
      Case("1")
        Call opPuntoFijo()
      Case("2")
        Call opNewton()
      Case("3")
        Call opNewtonModificado()
      Case("0")
        Write(*, '(A16)') "Fin del programa"
      Case Default
        Write(*, '(A15)', Advance='no') "Opcion invalida"
        Read(*, *)
    End Select
  End Do
  
  Contains
  
  Subroutine opPuntoFijo()
    Real(8) V(1:canteq)
    Integer(4) iter
    Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
    Read(*, *) iter
    Call PuntoFijo(V, iter)
  End Subroutine
  
  Subroutine opNewton()
    Real(8) V(1:canteq)
    Integer(4) iter
    Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
    Read(*, *) iter
    Call Newton(V, iter)
  End Subroutine
  
  Subroutine opNewtonModificado()
    Real(8) V(1:canteq)
    Integer(4) iter
    Write(*, '(A33)', Advance='no') "Ingrese cantidad de iteraciones: "
    Read(*, *) iter
    Call NewtonModificado(V, iter)
  End Subroutine


End Program

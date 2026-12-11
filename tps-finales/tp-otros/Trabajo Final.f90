Module EqDiferencial
  
  Implicit none
  Real(8), Parameter :: pi=3.1415927
  Real(8), Parameter :: y0=0.5, x0=0.0 !Modificar valores iniciales
  Real(8), Parameter :: xf=10.0 !Modificar valor final
  Real(8), Parameter :: h=0.025 !Modificar paso h
  
  Contains
  
  Function fp(x, y) !Modificar ecuacion diferencial
    Real(8) fp, x, y
    fp=(x*y)**3-x*y
  End Function
  
  Function f(x) !Modificar solucion analitica
    Real(8) f, x
    f=sqrt(1.0/(x**2+1.0+3.0*exp(x**2)))
  End Function
  
  Subroutine Solucion(u)
    Integer(4) u
    Real(8) x
    x=x0
    Write(u, '(2F30.10)') x0, y0
    Do While (x<xf)
      x=x+h
      Write(u, '(2F30.10)') x, f(x)
    End Do
  End Subroutine
  
End Module

Module MetodosUnipaso

  Use EqDiferencial
  Implicit none
  
  Contains

  Function ES(x, y)
    Real(8) ES, x, y
    ES=y+h*fp(x, y)
  End Function

  Subroutine EulerSimple
    Real(8) x, y, e, emax
    Open(Unit=1, File='Graficador/ES/valores.dat', Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File='Graficador/ES/errores.dat', Access='sequential', Action='write', Status='replace')
    Write(1, '(2F30.10)') x0, y0
    Write(2, '(2F30.10)') x0, 0.0
    x=x0
    y=y0
    emax=0.0
    Do While (x<xf)
      y=ES(x, y)
      x=x+h
      e=abs(f(x)-y)
      Write(1, '(2F30.10)') x, y
      Write(2, '(2F30.10)') x, e
      If (e>emax) then
        emax=e
      End If
    End Do
    Close(1)
    Close(2)
    Open(Unit=1, File='Graficador/ES/solucion.dat', Access='sequential', Action='write', Status='replace')
    Call Solucion(1)
    Close(1)
    Call System("gnuplot -persist 'Graficador/ES/grafico.p'")
    Call System("gnuplot -persist 'Graficador/ES/errores.p'")
    Write(*, '(A14, F20.10)') "Error maximo: ", emax
    Read(*, *)
  End Subroutine
  
  Function EMod(x, y)
    Real(8) EMod, x, y
    EMod=y+h*(fp(x, y)+fp(x+h, ES(x, y)))/2.0
  End Function

  Subroutine EulerModificado
    Real(8) x, y, e, emax
    Open(Unit=1, File='Graficador/EMod/valores.dat', Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File='Graficador/EMod/errores.dat', Access='sequential', Action='write', Status='replace')
    Write(1, '(2F30.10)') x0, y0
    Write(2, '(2F30.10)') x0, 0.0
    x=x0
    y=y0
    emax=0.0
    Do While (x<xf)
      y=EMod(x, y)
      x=x+h
      e=abs(f(x)-y)
      Write(1, '(2F30.10)') x, y
      Write(2, '(2F30.10)') x, e
      If (e>emax) then
        emax=e
      End If
    End Do
    Close(1)
    Close(2)
    Open(Unit=1, File='Graficador/EMod/solucion.dat', Access='sequential', Action='write', Status='replace')
    Call Solucion(1)
    Close(1)
    Call System("gnuplot -persist 'Graficador/EMod/grafico.p'")
    Call System("gnuplot -persist 'Graficador/EMod/errores.p'")
    Write(*, '(A14, F20.10)') "Error maximo: ", emax
    Read(*, *)
  End Subroutine
  
  Function EMej(x, y)
    Real(8) EMej, x, y
    EMej=y+h*fp(x+h/2.0, y+h*fp(x, y)/2.0)
  End Function

  Subroutine EulerMejorado
    Real(8) x, y, e, emax
    Open(Unit=1, File='Graficador/EMej/valores.dat', Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File='Graficador/EMej/errores.dat', Access='sequential', Action='write', Status='replace')
    Write(1, '(2F30.10)') x0, y0
    Write(2, '(2F30.10)') x0, 0.0
    x=x0
    y=y0
    emax=0.0
    Do While (x<xf)
      y=EMej(x, y)
      x=x+h
      e=abs(f(x)-y)
      Write(1, '(2F30.10)') x, y
      Write(2, '(2F30.10)') x, e
      If (e>emax) then
        emax=e
      End If
    End Do
    Close(1)
    Close(2)
    Open(Unit=1, File='Graficador/EMej/solucion.dat', Access='sequential', Action='write', Status='replace')
    Call Solucion(1)
    Close(1)
    Call System("gnuplot -persist 'Graficador/EMej/grafico.p'")
    Call System("gnuplot -persist 'Graficador/EMej/errores.p'")
    Write(*, '(A14, F20.10)') "Error maximo: ", emax
    Read(*, *)
  End Subroutine
  
  Function RK4(x, y)
    Real(8) RK4, x, y, k(1:4)
    k(1)=h*fp(x, y)
    k(2)=h*fp(x+h/2.0, y+k(1)/2.0)
    k(3)=h*fp(x+h/2.0, y+k(2)/2.0)
    k(4)=h*fp(x+h, y+k(3))
    RK4=y+(k(1)+2*k(2)+2*k(3)+k(4))/6.0
  End Function

  Subroutine RungeKutta4
    Real(8) x, y, e, emax
    Open(Unit=1, File='Graficador/RK4/valores.dat', Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File='Graficador/RK4/errores.dat', Access='sequential', Action='write', Status='replace')
    Write(1, '(2F30.10)') x0, y0
    Write(2, '(2F30.10)') x0, 0.0
    x=x0
    y=y0
    emax=0.0
    Do While (x<xf)
      y=RK4(x, y)
      x=x+h
      e=abs(f(x)-y)
      Write(1, '(2F30.10)') x, y
      Write(2, '(2F30.10)') x, e
      If (e>emax) then
        emax=e
      End If
    End Do
    Close(1)
    Close(2)
    Open(Unit=1, File='Graficador/RK4/solucion.dat', Access='sequential', Action='write', Status='replace')
    Call Solucion(1)
    Close(1)
    Call System("gnuplot -persist 'Graficador/RK4/grafico.p'")
    Call System("gnuplot -persist 'Graficador/RK4/errores.p'")
    Write(*, '(A14, F20.10)') "Error maximo: ", emax
    Read(*, *)
  End Subroutine
  
  Function RKF(x, y)
    Real(8) RKF, x, y, k(1:5)
    k(1)=h*fp(x, y)
    k(2)=h*fp(x+h/4.0, y+k(1)/4.0)
    k(3)=h*fp(x+3.0*h/8.0, y+3.0*k(1)/32.0+9.0*k(2)/32.0)
    k(4)=h*fp(x+12.0*h/13.0, y+1932.0*k(1)/2197.0-7200.0*k(2)/2197.0+7296.0*k(3)/2197.0)
    k(5)=h*fp(x+h, y+439*k(1)/216.0-8.0*k(2)+3680.0*k(3)/513.0-845.0*k(4)/4104.0)
    RKF=y+25.0*k(1)/216.0+1408.0*k(3)/2565.0+2197.0*k(4)/4104.0-k(5)/5.0
  End Function

  Subroutine RungeKuttaFehlberg
    Real(8) x, y, e, emax
    Open(Unit=1, File='Graficador/RKF/valores.dat', Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File='Graficador/RKF/errores.dat', Access='sequential', Action='write', Status='replace')
    Write(1, '(2F30.10)') x0, y0
    Write(2, '(2F30.10)') x0, 0.0
    x=x0
    y=y0
    emax=0.0
    Do While (x<xf)
      y=RKF(x, y)
      x=x+h
      e=abs(f(x)-y)
      Write(1, '(2F30.10)') x, y
      Write(2, '(2F30.10)') x, e
      If (e>emax) then
        emax=e
      End If
    End Do
    Close(1)
    Close(2)
    Open(Unit=1, File='Graficador/RKF/solucion.dat', Access='sequential', Action='write', Status='replace')
    Call Solucion(1)
    Close(1)
    Call System("gnuplot -persist 'Graficador/RKF/grafico.p'")
    Call System("gnuplot -persist 'Graficador/RKF/errores.p'")
    Write(*, '(A14, F20.10)') "Error maximo: ", emax
    Read(*, *)
  End Subroutine
  
End Module

Module MetodosMultipaso

  Use EqDiferencial
  Use MetodosUnipaso
  Implicit none
  
  Contains

  Subroutine ValoresInicialesAB(x, y)
    Real(8) x(0:4), y(0:4)
    Integer(4) i
    x(0)=x0
    y(0)=y0
    Do i=1, 4
      x(i)=x(i-1)+h
    End Do
    y(1)=ES(x(0), y(0))
    y(2)=y(1)+h*(3.0*fp(x(1), y(1))-fp(x(0), y(0)))/2.0
    y(3)=y(2)+h*(23.0*fp(x(2), y(2))-16.0*fp(x(1), y(1))+5.0*fp(x(0), y(0)))/12.0
    y(4)=y(3)+h*(55.0*fp(x(3), y(3))-59.0*fp(x(2), y(2))+37.0*fp(x(1), y(1))-9.0*fp(x(0), y(0)))/24.0
  End Subroutine
  
  Subroutine SiguienteValorAB(x, y)
    Real(8) x(0:4), y(0:4), y5
    Integer(4) i
    y5=y(4)+h*(1901.0*fp(x(4), y(4))-2774.0*fp(x(3), y(3))+2616.0*fp(x(2), y(2))-1274.0*fp(x(1), y(1))+251.0*fp(x(0), y(0)))/720.0
    Do i=0, 3
      x(i)=x(i+1)
      y(i)=y(i+1)
    End Do
    x(4)=x(3)+h
    y(4)=y5
  End Subroutine
  
  Subroutine AdamsBashforth
    Real(8) x(0:4), y(0:4), e, emax
    Integer(4) i
    Call ValoresInicialesAB(x, y)
    Open(Unit=1, File='Graficador/AB/valores.dat', Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File='Graficador/AB/errores.dat', Access='sequential', Action='write', Status='replace')
    emax=0.0
    Do i=0, 4
      e=abs(y(i)-f(x(i)))
      Write(1, '(2F30.10)') x(i), y(i)
      Write(2, '(2F30.10)') x(i), e
      If (e>emax) then
        emax=e
      End If
    End Do
    Do While (x(4)<xf)
      Call SiguienteValorAB(x, y)
      e=abs(y(4)-f(x(4)))
      Write(1, '(2F30.10)') x(4), y(4)
      Write(2, '(2F30.10)') x(4), e
      If (e>emax) then
        emax=e
      End If
    End Do
    Close(1)
    Close(2)
    Open(Unit=1, File='Graficador/AB/solucion.dat', Access='sequential', Action='write', Status='replace')
    Call Solucion(1)
    Close(1)
    Call System("gnuplot -persist 'Graficador/AB/grafico.p'")
    Call System("gnuplot -persist 'Graficador/AB/errores.p'")
    Write(*, '(A14, F20.10)') "Error maximo: ", emax
    Read(*, *)
  End Subroutine
  
  Subroutine ValoresInicialesAM(x, y)
    Real(8) x(0:3), y(0:3)
    Integer(4) i
    x(0)=x0
    y(0)=y0
    Do i=1, 3
      x(i)=x(i-1)+h
    End Do
    y(1)=y(0)+h*(fp(x(1), ES(x(0), y(0)))+fp(x(0), y(0)))/2.0
    y(2)=y(1)+h*(5.0*fp(x(2), ES(x(1), y(1)))+8.0*fp(x(1), y(1))-1.0*fp(x(0), y(0)))/12.0
    y(3)=y(2)+h*(9.0*fp(x(3), ES(x(2), y(2)))+19.0*fp(x(2), y(2))-5.0*fp(x(1), y(1))+fp(x(0), y(0)))/24.0
  End Subroutine
  
  Subroutine SiguienteValorAM(x, y)
    Real(8) x(0:3), y(0:3), y4
    Integer(4) i
    y4=(251.0*fp(x(3)+h, ES(x(3), y(3)))+646.0*fp(x(3), y(3))-264.0*fp(x(2), y(2))+106.0*fp(x(1), y(1))-19.0*fp(x(0), y(0)))
    y4=y(3)+h*y4/720.0
    Do i=0, 2
      x(i)=x(i+1)
      y(i)=y(i+1)
    End Do
    x(3)=x(2)+h
    y(3)=y4
  End Subroutine
  
  Subroutine AdamsMoulton
    Real(8) x(0:3), y(0:3), e, emax
    Integer(4) i
    Call ValoresInicialesAM(x, y)
    Open(Unit=1, File='Graficador/AM/valores.dat', Access='sequential', Action='write', Status='replace')
    Open(Unit=2, File='Graficador/AM/errores.dat', Access='sequential', Action='write', Status='replace')
    emax=0.0
    Do i=0, 3
      e=abs(y(i)-f(x(i)))
      Write(1, '(2F30.10)') x(i), y(i)
      Write(2, '(2F30.10)') x(i), e
      If (e>emax) then
        emax=e
      End If
    End Do
    Do While (x(3)<xf)
      Call SiguienteValorAM(x, y)
      e=abs(y(3)-f(x(3)))
      Write(1, '(2F30.10)') x(3), y(3)
      Write(2, '(2F30.10)') x(3), e
      If (e>emax) then
        emax=e
      End If
    End Do
    Close(1)
    Close(2)
    Open(Unit=1, File='Graficador/AM/solucion.dat', Access='sequential', Action='write', Status='replace')
    Call Solucion(1)
    Close(1)
    Call System("gnuplot -persist 'Graficador/AM/grafico.p'")
    Call System("gnuplot -persist 'Graficador/AM/errores.p'")
    Write(*, '(A14, F20.10)') "Error maximo: ", emax
    Read(*, *)
  End Subroutine

End Module

Program TrabajoFinal

  Use MetodosUnipaso
  Use MetodosMultipaso
  Implicit none
  Character op
  op='a'
  Do While (op/='0')
    Call System("clear")
    Write(*, '(A15)') "1- Euler Simple"
    Write(*, '(A19)') "2- Euler Modificado"
    Write(*, '(A17)') "3- Euler Mejorado"
    Write(*, '(A24)') "4- Runge-Kutta 4° orden"
    Write(*, '(A23)') "5- Runge-Kutta-Fehlberg"
    Write(*, '(A18)') "6- Adams-Bashforth"
    Write(*, '(A16)') "7- Adams-Moulton"
    Write(*, '(A21)') "0- Salir del programa"
    Write(*, '(A21)', Advance='no') "Opcion seleccionada: "
    Read(*, *) op
    Call System("clear")
    Select Case (op)
      Case('1')
        Call EulerSimple
      Case('2')
        Call EulerModificado
      Case('3')
        Call EulerMejorado
      Case('4')
        Call RungeKutta4
      Case('5')
        Call RungeKuttaFehlberg
      Case('6')
        Call AdamsBashforth
      Case('7')
        Call AdamsMoulton
      Case('0')
        Write(*, '(A16)') "Fin del programa"
      Case Default
        Write(*, '(A15)') "Opcion invalida"
        Read(*, *)
    End Select
  End Do
  
End Program

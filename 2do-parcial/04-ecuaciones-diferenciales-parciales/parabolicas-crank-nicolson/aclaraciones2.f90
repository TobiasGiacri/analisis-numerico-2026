!EDDP.
     !ELIPTICAS:
              !.con cond: me tienen que dar el w
              !.elipticas solo: no necesito el w
              !.geometria rara: sumo t de cada extremo -4.t nodo
              
              !d2u/dx2 + d2u/dy2 =0
     
     !PARABOLICAS:
              !.en funcion de t: uso el explicito, r=0.5
              !.en funcion de x: uso el implicito, r=1
              !.sin funcion: andan bien los dos
              
              !. k.d2u/dx2 = c.p.d2u/dt 

!DISCRETIZACIONES: 
              ! eliptica: 1/h2 .( u(i+1,j) + u(i-1,j) + u(i,j+1) + u(i,j-1) - 4.u(i,j) ) 
              
              ! parabolica: u(i,j+1) = r.( u(i+1.j) + u(i-1,j) ) + 2.r.u(i,j)

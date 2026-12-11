PROGRAM EJ15
   use trabajos
   implicit none
 
  
  real(8),allocatable::Matriz(:,:),Vec(:)
  integer rta
     rta=99
     do while (rta/=0)
        write (*,*)'FUNCIONES PARA VECTORES Y MATRICES'
        write (*,*)
        write (*,*)'1_ingresar matriz nxn'
        write (*,*)'2_imprimir en pantalla matriz nxn'
        write (*,*)'3_grabar en archivo matriz nxn'
        write (*,*)'4_ingresar vector de n componentes'
        write (*,*)'5_imprimir en pantalla vector de n componentes'
        write (*,*)'6_grabar en archivo vector de n componentes'
        write (*,*)'0_finalizar'
        write (*,*)
        
        write (*,*)'ingrese funcion a realizar'
        read*,rta
        
        select case (rta)
          case (1)
            call ingresaMat(Matriz)
          case (2)
            call  imprimeMat(Matriz)
          case (3)
            call grabarMat(Matriz)
          case (4)
            call ingresaVec(Vec)
          case (5)
            call imprimeVec(Vec)
          case (6)
            call grabarVec(Vec)
          
        end select     
     end do   

END PROGRAM EJ15

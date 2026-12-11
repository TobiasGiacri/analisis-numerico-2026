program ej1
   use trabajos
   implicit none 
  real,allocatable::Matriz(:,:),Vec(:),mat_amp(:,:)
         
        write (*,*)'1_ingresar matriz nxn'
            call ingresaMat(Matriz)
        write(*,*)    
        write (*,*)'2_ingresar vector de soluciones componentes'
            call ingresaVec(Vec)
        write(*,*)
        write(*,*)'resolucion por Gauss Jordan'
        call GaussJordan(Matriz,Vec,mat_amp)
        
    contains
    
    subroutine GaussJordan(Matriz,Vec,mat_amp)
      Real,dimension(:,:)::Matriz
      real,dimension(:)::Vec
      real,allocatable,dimension(:,:)::mat_amp
      integer t,fila,orden
      
      orden=size(Matriz,DIM=1)
      
      call creaMatrizAmpliada(Matriz,Vec,mat_amp)
      DO t=1,orden
        Do fila=1,t-1
          mat_amp(fila,t+1:)=mat_amp(t,t+1:)-mat_amp(fila,t)/mat_amp(t,t)
          mat_amp(fila,t)=0.0
        End do
        
        Do fila=t+1,orden
          mat_amp(fila,t+1:)=mat_amp(fila,t+1:)-mat_amp(t,t+1:)*mat_amp(fila,t)/mat_amp(t,t)
          mat_amp(fila,t)=0.0
        End do  
      END DO  
      
      call  imprimeMat(mat_amp)
      
      DEALLOCATE(mat_amp)
    end subroutine    
     
    
    subroutine creaMatrizAmpliada(Matriz,Vec,mat_amp)
      real,dimension(:,:),intent(in)::Matriz
      real,dimension(:),intent(in)::Vec
      real,allocatable::mat_amp(:,:)
      integer i,j,orden
      
      orden=size(Matriz,DIM=1)  
       
        ALLOCATE(mat_amp(orden,orden+1))
        DO i=1,orden
           DO j=1,orden+1
               If (j>orden) then
                 mat_amp(i,j)=Vec(i)
               else
                 mat_amp(i,j)=Matriz(i,j)  
               end if
           END DO       
        END DO       

    end subroutine 
    
end program

module trabajos
  implicit none 
  contains
     
     subroutine ingresaMat(Matriz)
        real,allocatable::Matriz(:,:)
        integer i,j,n
        write (*,*)'ingrese el orden de la matriz'
        read*,n
        
        if (ALLOCATED (Matriz)) then
          DEALLOCATE(Matriz)
        end if
       
        ALLOCATE(Matriz(n,n))
        DO i=1,n
           DO j=1,n
              write(*,*)'ingrese el elemento M(',i,',',j,')'
              read*,Matriz(i,j)
           END DO       
        END DO       
     end subroutine  
       
     subroutine ingresaVec(Vec)
       real,allocatable::Vec(:)
          integer i,n
          write (*,*)'ingrese el orden de la matriz'
          read*,n
         
          if (ALLOCATED (Vec)) then
            DEALLOCATE(Vec)
          end if
       
          ALLOCATE(Vec(n))
          DO i=1,n
                write(*,*)'ingrese el elemento V(',i,')'
                read*,Vec(i)   
          END DO  
     end subroutine

     subroutine imprimeMat(Matriz)
          real, allocatable:: Matriz(:,:)
          integer i,j,n,m
          n=SIZE(Matriz,DIM=1)
          m=SIZE(Matriz,DIM=2)
          do i=1,n
            do j=1,m
              write(*,'(F10.4$)')Matriz(i,j)
            end do 
            write(*,*)         
          end do
     end subroutine

     subroutine imprimeVec(Vec)
          real, allocatable:: Vec(:)
          integer i,n
          n=SIZE(Vec,DIM=1)
          do i=1,n
              write(*,*)Vec(i)
          end do
     end subroutine  

     subroutine grabarMat(Matriz)
          real, allocatable:: Matriz(:,:)
          integer i,j,n
          n=SIZE(Matriz,DIM=1)
         open (unit=1,file='mat.dat',status='replace')
            do i=1,n
              do j=1,n
                 write(1,'(F5.2)')Matriz(i,j)
              end do
            end do     
         close (1,status='keep')
     end subroutine
        
     subroutine grabarVec(Vec)
          real, allocatable:: Vec(:)
          integer i,n
          n=SIZE(Vec,DIM=1)
         open (unit=2,file='vec.dat',status='replace')
            do i=1,n
                 write(2,'(F5.2)')Vec(i)
            end do     
         close (2,status='keep')
     end subroutine     
  
end module



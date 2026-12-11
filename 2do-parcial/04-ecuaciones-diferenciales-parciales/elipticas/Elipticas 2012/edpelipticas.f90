!primero dibujo la placa, DX=DY, con el largo y alto dividido DX o DY -1
!Se cuantas lineas divisorias hay.
!El programa calcula los sistemas de ecuaciones que quedan ingresando
!las fronteras.
!grafica el vector B o terminos independientes que quedan de usar puntos
!frontera en cada ecuacion.
!La ecuacion de la que hablo es la de discretizacion de eddelipticas
! Uij=0.25*((Ui+1,j)+(Ui-1,j)+(Ui,j+1)+(Ui,j-1))
!luego grafica la matriz A, que es la matriz de banda pero hecha con filas
!vectores que son las bandas de la matriz que al ser simetrica, utilizo 
!solo la triangular inferior. Esta matriz es de dimension (divisiones en x)x(n)

!El programa devuelve u1 u2 desde abajo izquierda hasta arriba derecha
!U7 U8 U9 ...
!U4 U5 U6 ...
!U1 U2 U3 ...

!hay que ingresar las fronteras verticales de abajo hacia arriba

PROGRAM edpe

  IMPLICIT NONE

integer divx, divy,n,i,j,cont,info,ans,k1, opc, opci
real(8), allocatable:: fder(:), fizq(:), fsup(:), finf(:),v (:),a(:,:)
real(8) esqis, esqds, esqii, esqdi,h,k,l,b, valor, temp, rango

! SECCION EJECUTABLE
 print*, 'Ingrese 1 si tiene la cantidad de divisiones en X e Y'
 print*, 'Ingrese otra tecla si tiene H y K'
 read *, ans
 call system ("clear")
if (ans==1) then
 print*, 'Ingrese cantidad de lineas divisorias en x (sin contar bordes)'
 read*, divx
 print*, 'Ingrese cantidad de lineas divisorias en y (sin contar bordes)'
 read*, divy

else
 print*, 'Ingrese largo'
 read*,l
 print*, 'ingrese alto'
 read*, b
 print*, 'Ingrese h(paso horizontal)'
 read*, h
 print*, 'Ingrese k(paso vertical)'
 read*, k
 divx= nint((l/h)-1)
 divy= nint((b/k)-1)
 
 
end if

n=divx*divy
call system ("clear")
allocate(fder(divy), fizq(divy), fsup(divx), finf(divx), v(n)) !vectores frontera y termino independiente
allocate(a((divx+1),n))
print*, 'Cantidad de divisiones verticales:'
print*, divx
print*, 'Cantidad de divisiones horizontales:'
print*, divy


print*, 'Ingrese esquina superior izquierda (Promedio entre las mas cercanas)'
read*, esqis
print*, 'Ingrese esquina superior derecha'
read*, esqds
print*, 'ingrese esquina inferior izquierda'
read*, esqii
print*, 'Ingrese esquina inferior derecha'
read*, esqdi

call system ("clear")
print*, 'ingrese frontera izquierda (sin contar esquinas)de abajo hacia arriba'
print*, '1- si son todas las condiciones de frontera iguales? Sino presione otro'
read (*,*), opc
if (opc ==1) then
  print*, 'Ingrese el valor'
  read (*,*), valor
  fizq= valor
else
  call ingresarvector(fizq,divy)
end if
print*, 'ingrese frontera derecha (sin contar esquinas) de abajo hacia arriba'
print*, '1- si son todas las condiciones de frontera iguales? Sino presione otro'
read (*,*) opc
if (opc ==1) then
  print*, 'Ingrese el valor'
  read (*,*) valor
  fder= valor
else
  call ingresarvector(fder,divy)
end if

print*, 'ingrese frontera inferior (sin contar esquinas) de izquierda a derecha'
print*, '1- si son todas las condiciones de frontera iguales? Sino presione otro'
read (*,*) opc
if (opc ==1) then
  print*, 'Ingrese el valor'
  read (*,*) valor
  finf= valor
else
  call ingresarvector(finf,divx)
end if

print*, 'ingrese frontera superior (sin contar esquinas) de izquierda a derecha'
print*, '1- si son todas las condiciones de frontera iguales? Sino presione otro'
read (*,*) opc
if (opc ==1) then
  print*, 'Ingrese el valor'
  read (*,*) valor
  fsup= valor
else
  call ingresarvector(fsup,divx)
end if

call system ("clear")

print*, 'Presione 1 si desde graficar una  curva isoterma'
read (*,*) opci
if (opci ==1) then
   print*, 'Ingrese la temperatura'
   read(*,*) temp
   print*, 'Ingrese el valor del rango'
   read (*,*) rango
end if
cont=0

!SI ES ELIPTICA PERO NO ES LAPLACE, LOS TERMINOS INDEPTES DEBERIAN CAMBIAR PARA TODOS v(i)=CONSTANTE+LO QUE ESTA HECHO

!Formacion de Vector de terminos independientes (Cond de Frontera)!!!!!!
do i=1,divy
 do j=1,divx
      
      cont=cont+ 1
      
      if (j==1) then
        if (i==1) then
          v(cont)= finf(j) + fizq(i)
        else 
            if (i==divy) then
                 v(cont)= fsup(j) + fizq(i)
            else 
                 v(cont)= fizq(i)
            end if
        end if  
      else 
       
        if (j== divx) then  
        
           if (i==1) then
              v(cont)= (finf(j)) + (fder(i))
           else 
              
              if (i==divy) then
                  v(cont)= fsup(j) + fder(i)
              else 
                  v(cont)= fder(i)
              end if
           end if
        else      
           if (i==1) then
                 v(cont)= finf(j)
           else 
                 if (i==divy) then
                      v(cont)= fsup(j) 
                 end if  
           end if
             
       end if
    
    end if   
 
 enddo
 enddo 
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

!Formacion de Matriz de banda!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 a=0
 a(1,:)=4
 cont=0
do while (cont<n)
 do k1=1,divx-1
   cont=cont+1
   a(2,cont)=-1
 end do
   cont=cont+1
end do
 
 a(divx+1,1:n-divx)= -1
 
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 
write (*, *) "El vector de terminos independientes del sistema es: " 
  call imprimirvector(v,n)
write (*,*)
read (*,*)

write (*, *) "La matriz reducida del sistema es: " 
  call imprimirmatriz(a,divx+1,n)
 read(*,*)
 
 
 call dpbsv('L', n,divx,1,a,divx+1,v,n,info)

!Construccion de Archivos para graficas!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

 open (unit=2 , file='edpe.dat' , status='replace')
 open (unit=3 , file='isoterma.dat' , status='replace')
 
 cont=0
 do i=0,divy+1
       if(i==0) then
         write (2,'(I6)', advance='no') 0
         write (2,'(i6)', advance='no') i
         write (2, '(f15.7)') esqii
       else if (i==divy+1) then
         write (2,'(i6)', advance='no') 0
         write (2,'(I6)', advance='no') i
         write (2, '(f15.7)') esqis
     else
       write (2,'(i6)', advance='no') 0
       write (2,'(I6)', advance='no') i
       write (2, '(f15.7)') fizq(i)
     end if
  do j=1,divx
    if (i==0) then
      write (2,'(2I6)', advance='no') j,i
      write (2, '(f15.7)') finf(j)
    else
    if (i==divy+1) then
    write (2,'(2I6)', advance='no') j,i
    write (2, '(2f15.7)') fsup(j)
    else
    
    cont=cont+1
    
    write (2,'(2I6)', advance='no') j,i
    write (2, '(2f15.7)') v(cont)
    
    IF (opci == 1 ) then
     IF (abs(V(cont)-temp) <=  rango) then
      write (3,'(2I6)', advance='no') j,i
      write(3, *)
     End IF
    end if
    end if
   end if
 enddo
   if ((i==0).or.(i==divy+1)) then 
     if (i==0) then  
       write (2,'(i6)', advance='no') divx+1
       write (2,'(I6)', advance='no') i
       write (2, '(F15.7)') esqdi
     else if (i==divy+1) then
       write (2,'(i6)', advance='no')divx+1
       write (2,'(I6)', advance='no')i
       write (2, '(F15.7)') esqds
     end if
   else
       write (2,'(i6)', advance='no')divx+1
       write (2,'(I6)', advance='no')i
       write (2, '(f15.7)') fder(i)
   end if
write(2, '(f10.4)') 

enddo

 close(2,status='keep')
 close(3, status='keep')

!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

write (*, *) "La malla solucion es: " 

 call imprimirvector(v,n)  

 call system ("gnuplot -persist 'temp.p'") 

IF (opci==1) then
 write (*, *) "La curva isoterma en un rango de ", temp, " +/- ", rango , " es: " 
 call system ("gnuplot -persist 'isoterma.p'") 
end if


CONTAINS

! SUBRUTINAS Y FUNCIONES INTERNAS
subroutine ingresarvector (v,n)

integer n,i
real(8) v(n)

do i=1,n
  write (*, *) "La componente ",i,"de la frontera es: " 
  read(*,*) v(i)
end do

end subroutine

subroutine imprimirvector(v,n)
integer n,i,j,t
real(8) v(n)

t =0
do j = 1, divy
 do i=1,divx
  t=t+1
  write (*,'(f10.4)', advance = 'no') v(t)
 end do
 write (*,*)
end do
end subroutine

subroutine imprimirmatriz(m,n,o)
integer n,i,j,o
real(8) m(n,o)
do i=1,n
  do j=1,o
    if (j<o) then
       write (*,'(f10.4)',advance='no') m(i,j)
    else
       write (*,'(f10.4)') m(i,j)
    end if
  end do
end do

end subroutine 

END PROGRAM


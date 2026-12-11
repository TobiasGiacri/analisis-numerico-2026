Program Fibonazi
integer n,i,a1,a2,a3
  open(unit=2,file='fibo.txt',status='replace')
  write(*,*)'Ingrese n'
  read(*,*) n
  a1=0
  a2=1
  if (n==1) then
      write(2,'(i3,i8)')1,a1
  else
    write(2,'(i3,i8)')1,a1
    write(2,'(i3,i8)')2,a2
    do i=3,n
       a3=a1+a2
       a1=a2
       a2=a3
       write(2,'(i3,i8)')i,a3
    end do
  end if
  close(2)
  open(unit=2,file='ejercicio16.p',status='replace')
  write(2,'(A)')'plot [0:20][0:20] "fibo.txt" using 1:2 with lines lt 3,"segfun.txt" using 1:2 with lines lt 7'
  call system("gnuplot -persist 'ejercicio16.p'") 
end program  
  
! guarda un archivo .p para despues llamar a gnuplot con el archivo .p

! The `plot` command in your Fortran code is part of a string that likely represents a Gnuplot command. Gnuplot is a popular tool for plotting data. Let me break it down step by step:

! ### Explanation:

! 1. **`plot`**:
!    This is the Gnuplot command to create a 2D plot.

! 2. **`[0:20][0:20]`**:
!    These are the ranges for the x-axis and y-axis, respectively:
!    - `[0:20]` for the x-axis: The x-axis values will range from 0 to 20.
!    - `[0:20]` for the y-axis: The y-axis values will range from 0 to 20.

! 3. **`"fibo.txt"`**:
!    This specifies the first data file to be plotted. The file `fibo.txt` is expected to contain tabular data.

! 4. **`using 1:2`**:
!    This tells Gnuplot which columns of the data file to use:
!    - `1`: The first column is used for the x-axis values.
!    - `2`: The second column is used for the y-axis values.

! 5. **`with lines lt 3`**:
!    - `with lines`: This specifies that the data should be plotted as a line graph.
!    - `lt 3`: This sets the line type (style) to type 3. Line types control the appearance of the line (e.g., color, dashes).

! 6. **`"segfun.txt"`**:
!    This specifies the second data file to be plotted, similar to `fibo.txt`.

! 7. **`using 1:2 with lines lt 7`**:
!    - `using 1:2`: Again, the first column is for the x-axis, and the second column is for the y-axis.
!    - `with lines lt 7`: This plots the data as a line graph with line type 7.

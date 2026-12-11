program diezseis
implicit none
integer n,a,b,res,i
write(*,*) 'Ingrese limite'
read(*,*) n
open (2,file='datos.dat')
a=0
b=1
i=3
res=0
write(2,*) res
res=1
write(2,*) res
do while (i<=n)
res=a+b
write(2,*) res
a=b
b=res
i=i+1
end do
close (2,status='keep')
call system(" gnuplot -persist 'plot.p' ")
End


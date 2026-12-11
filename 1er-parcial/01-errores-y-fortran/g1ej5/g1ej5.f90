PROGRAM fibonacci
	
INTEGER n,S,v,a,b

WRITE (*,*) 'ingrese_un_numero'
READ *, n

DO v=1,n,1
IF (v==1) THEN
a=0
S=a
else if (v==2) then
b=1
S=b
else
S=a+b
a=b
b=S	
END IF	
write (*,*)S
END DO		
END PROGRAM	fibonacci
